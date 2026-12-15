import 'dart:async';
import 'dart:math';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:snake_classic/design/lb_tokens.dart';
import 'package:snake_classic/presentation/bloc/premium/premium_cubit.dart';
import 'package:snake_classic/services/ads/ad_config.dart';
import 'package:snake_classic/services/ads/ad_service.dart';
import 'package:snake_classic/services/analytics/analytics_facade.dart';

/// A self-contained anchored banner (full-width anchored adaptive).
///
/// For non-Pro mobile users it **reserves the banner height from the very
/// first frame** — before the SDK is ready and before any ad has filled — so the
/// page never shifts when the ad pops in a moment later. The reserved box is
/// a quiet placeholder ([_EmptyBannerStrip]: hairline + faint wash) until an
/// ad loads, then the ad fills it in place.
///
/// For Pro users and non-mobile platforms it takes **zero space, from the first
/// render** — and it reacts to premium status (via [BlocBuilder]) so a
/// mid-session upgrade collapses the space immediately.
///
/// Loading is resilient, not one-shot:
/// - **It takes a pre-loaded banner from [AdService] when one is warm**, so the
///   strip is filled on this widget's first frame instead of a second or two
///   later. Only the very first banner of a session pays the load wait; every
///   screen after it inherits one that was loaded while the user was busy
///   elsewhere.
/// - If the widget mounts before [AdService] finishes initializing (the
///   cold-start home screen always does — UMP consent takes seconds), it
///   listens on [AdService.adsEnabledListenable] and loads the moment ads
///   come online, instead of staying blank for the screen's whole life.
/// - A failed load (routine no-fill) retries with capped backoff. AdMob's
///   auto-refresh only starts after a first successful fill, so without this
///   one no-fill meant a permanently empty reserved box.
/// - When the backoff is exhausted it does not stay dead: [AdService] bumps
///   [AdService.rearmListenable] when the device regains internet (or consent
///   changes), and this widget starts over.
const bool _profileNoBanner = bool.fromEnvironment('LB_PROFILE_NO_BANNER');

/// Profiling only: request the "large anchored adaptive" banner (up to
/// ~100 dp tall) instead of the classic anchored adaptive one.
const bool _profileLargeBanner = bool.fromEnvironment('LB_LARGE_BANNER');

class SnakeBannerAd extends StatefulWidget {
  const SnakeBannerAd({super.key, this.topGap = 0, this.atTop = false});

  /// Clear space (with a hairline) between the banner and the screen's
  /// content: above a bottom banner, below a top one ([atTop]). Use it where
  /// the banner would otherwise touch a button or a game control. Google's
  /// placement policy forbids ads laid out so that taps meant for the app
  /// land on them. Part of the reserved footprint, so a Pro user, who gets no
  /// banner, gets no gap either.
  final double topGap;

  /// Pinned to the top of the screen: the banner takes the top safe-area
  /// inset instead of the bottom one, and the gap goes underneath it.
  final bool atTop;

  /// Resolve the adaptive banner height for [width] ahead of the first
  /// banner (called from the loading screen). Otherwise the first banner of
  /// a session reserves the 50 dp fallback and grows a few dp when the size
  /// call returns: a small layout shift on Home for every free player.
  static Future<void> prewarmSize(int width) =>
      _SnakeBannerAdState._ensureAdaptiveSize(width);

  @override
  State<SnakeBannerAd> createState() => _SnakeBannerAdState();
}

class _SnakeBannerAdState extends State<SnakeBannerAd> {
  // Retry backoff for failed loads (no-fill / network). Capped: after the last
  // entry the widget gives up for its lifetime — a fresh screen tries again.
  static const List<Duration> _retryDelays = [
    Duration(seconds: 2),
    Duration(seconds: 8),
    Duration(seconds: 30),
  ];

  // The anchored adaptive size depends only on the window width (the app is
  // portrait-locked), so resolve it once per width and share it: every later
  // banner reserves the exact final height from its very first frame.
  //
  // Keyed by width, not once per session: the window can change width under
  // a running app (a foldable folding, split screen, DeX), and a size cached
  // from the wider window then made every request fail with "Ad size will
  // not fit on screen. a_w=800 … s_w=360" (Nov 2026).
  static AnchoredAdaptiveBannerAdSize? _adaptiveSize;
  static int? _adaptiveSizeWidth;
  static Future<void>? _adaptiveSizeResolving;
  static int? _adaptiveSizeResolvingWidth;

  BannerAd? _ad;
  bool _loaded = false;
  bool _loading = false;
  int _failedAttempts = 0;
  Timer? _retryTimer;

  /// The window width the current ad (or the one loading) was sized for.
  /// Null until the first size request.
  int? _requestedWidth;

  AdService? get _ads =>
      GetIt.I.isRegistered<AdService>() ? GetIt.I<AdService>() : null;

  @override
  void initState() {
    super.initState();
    // Late-init recovery: if the SDK isn't ready yet, load as soon as it is.
    _ads?.adsEnabledListenable.addListener(_onAdsEnabledChanged);
    // Recovery after our own backoff is spent — see the class doc.
    _ads?.rearmListenable.addListener(_onRearm);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final width = MediaQuery.sizeOf(context).width.truncate();
    if (_requestedWidth == width) return;
    // The window changed width under a live banner: a tablet rotated (they
    // ignore the portrait lock on Android 16) or a foldable unfolded. The
    // ad on screen was sized for the old width, and a landscape 728 dp
    // banner hung off the side of the portrait screen (tablet review
    // 2026-12-13). Drop it and load one for the new width. Phones never
    // change width, so they never take this path.
    if (_requestedWidth != null) _dropAdForResize();
    _requestedWidth = width;
    unawaited(
      _ensureAdaptiveSize(width).then((_) {
        if (!mounted || _requestedWidth != width) return;
        setState(() {}); // reserve the exact height once known
        // Tell the service what size to keep warm. On the first banner of the
        // session this is what starts the warm-up; on every later one the ad is
        // already sitting there.
        _ads?.setBannerSize(_adaptiveSize ?? AdSize.banner);
        _maybeLoad();
      }),
    );
  }

  void _dropAdForResize() {
    _retryTimer?.cancel();
    final ad = _ad;
    if (ad != null) {
      _ads?.releaseBanner(ad);
      ad.dispose();
    }
    _ad = null;
    _loaded = false;
    _failedAttempts = 0;
  }

  void _onRearm() {
    if (!mounted || _ad != null) return;
    _failedAttempts = 0;
    _retryTimer?.cancel();
    _maybeLoad();
  }

  /// Resolve the anchored adaptive size once per session (deduped across all
  /// banner instances). Falls back to the fixed 320×50 [AdSize.banner] when
  /// the platform can't provide one.
  static Future<void> _ensureAdaptiveSize(int width) {
    if (_adaptiveSizeWidth == width) return Future.value();
    final inFlight = _adaptiveSizeResolving;
    if (inFlight != null && _adaptiveSizeResolvingWidth == width) {
      return inFlight;
    }
    _adaptiveSizeResolvingWidth = width;
    return _adaptiveSizeResolving = () async {
      AnchoredAdaptiveBannerAdSize? size;
      try {
        // The non-deprecated replacement is the "Large" anchored adaptive
        // variant. It shipped briefly (8.0.0–8.0.2, never released) and was
        // dropped on 2026-11-22: real demand filled the large slot with
        // 320×50 creatives almost every time, letterboxed between black
        // bands, and the inline-adaptive workaround needed fragile size
        // polling (0×0 before render, pixels instead of dp from some
        // mediated creatives). The classic anchored adaptive size is the
        // right fit; the deprecation is accepted knowingly. Revisit with an
        // A/B test if large creatives ever win a real share.
        size = _profileLargeBanner
            ? await AdSize.getLargeAnchoredAdaptiveBannerAdSizeWithOrientation(
                Orientation.portrait,
                width,
              )
            : await AdSize
              // ignore: deprecated_member_use
              .getCurrentOrientationAnchoredAdaptiveBannerAdSize(width);
      } catch (_) {
        size = null; // fall back to AdSize.banner
      }
      // A newer width may have started resolving meanwhile; it wins.
      if (_adaptiveSizeResolvingWidth != width) return;
      _adaptiveSize = size;
      _adaptiveSizeWidth = width;
      _adaptiveSizeResolving = null;
    }();
  }

  void _onAdsEnabledChanged() {
    if (_ads?.adsEnabledListenable.value ?? false) _maybeLoad();
  }

  void _maybeLoad() {
    if (!mounted || _loading || _ad != null) return;
    final ads = _ads;
    if (ads == null || !ads.forcedAdsEnabled) return;

    // Warm hand-off first: if the service already has a loaded banner at this
    // size, take ownership and show it now. This is the whole point of the
    // warm-up — no load wait at all on any screen after the first.
    final warm = ads.takeWarmBanner(
      _adaptiveSize ?? AdSize.banner,
      onRefreshed: _onOwnedBannerRefreshed,
    );
    if (warm != null) {
      _trackImpression();
      setState(() {
        _ad = warm;
        _loaded = true;
        _failedAttempts = 0;
      });
      return;
    }

    // The spare is on its way: take it when it lands instead of sending a
    // second request beside it.
    if (ads.warmBannerInFlight) {
      _wakeIn(const Duration(seconds: 1));
      return;
    }
    // Every banner in the app shares one backoff after a failure, so a
    // screen opened during a no-fill spell doesn't ask again at once.
    final wait = ads.bannerRetryIn;
    if (wait > Duration.zero) {
      _wakeIn(wait);
      return;
    }

    _loading = true;
    final requestWidth = _requestedWidth;
    final ad = BannerAd(
      adUnitId: AdConfig.bannerUnitId,
      size: _adaptiveSize ?? AdSize.banner,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (ad) {
          if (identical(ad, _ad)) {
            _ads?.loadStats.refreshed();
          } else {
            _ads?.loadStats.filled('banner');
          }
          _ads?.noteBannerResult(filled: true);
          if (!mounted) {
            ad.dispose();
            return;
          }
          // Sized for a width the window no longer has (it changed while
          // this was loading): ask again at the new size.
          if (requestWidth != _requestedWidth) {
            ad.dispose();
            _loading = false;
            _maybeLoad();
            return;
          }
          _trackImpression();
          setState(() {
            _ad = ad as BannerAd;
            _loaded = true;
            _loading = false;
            _failedAttempts = 0;
          });
        },
        onAdFailedToLoad: (ad, error) {
          // A failed AUTO-REFRESH of the banner already on screen arrives
          // here too, with that same ad. The SDK keeps showing the previous
          // creative and refreshes again on its own; disposing it left the
          // strip blank for the rest of the screen's life, because _ad still
          // pointed at the dead ad and _maybeLoad bails while it is set.
          if (identical(ad, _ad)) {
            _ads?.loadStats.refreshFailed(error.code, error.message);
            return;
          }
          _ads?.loadStats.failed('banner', error.code, error.message);
          _ads?.noteBannerResult(filled: false);
          ad.dispose();
          _loading = false;
          _scheduleRetry();
        },
        onPaidEvent: (ad, valueMicros, precision, currencyCode) {
          if (GetIt.I.isRegistered<AnalyticsFacade>()) {
            GetIt.I<AnalyticsFacade>().trackAdRevenue(
              format: 'banner',
              valueMicros: valueMicros,
              currencyCode: currencyCode,
              precision: precision.name,
            );
          }
        },
      ),
    );
    ads.loadStats.requested('banner');
    ad.load();
  }

  /// AdMob refreshed a banner we took from the warm slot.
  ///
  /// A warm-served ad carries [AdService]'s listener, not ours — the listener
  /// is fixed when the BannerAd is constructed — so refreshes arrive through
  /// this hook instead of our own `onAdLoaded`. Without it a warm-served
  /// banner would stop counting impressions after its first render while a
  /// self-loaded one kept counting them.
  void _onOwnedBannerRefreshed() {
    if (!mounted) return;
    _trackImpression();
  }

  /// An impression is the ad being DISPLAYED, which for a warm hand-off is
  /// here rather than at load time — the service loaded it long before, and
  /// possibly for a screen the user never reached.
  void _trackImpression() {
    if (GetIt.I.isRegistered<AnalyticsFacade>()) {
      GetIt.I<AnalyticsFacade>().trackAdImpression(format: 'banner');
    }
  }

  void _scheduleRetry() {
    if (!mounted || _failedAttempts >= _retryDelays.length) return;
    final delay = _retryDelays[_failedAttempts];
    _failedAttempts++;
    // _maybeLoad defers again if the shared backoff is longer than this.
    _wakeIn(delay);
  }

  /// Try [_maybeLoad] again after [delay], plus up to a second of jitter so
  /// banners on stacked screens waiting out the same backoff don't all
  /// request on the same tick.
  void _wakeIn(Duration delay) {
    _retryTimer?.cancel();
    final jitter = Duration(milliseconds: _jitter.nextInt(1000));
    _retryTimer = Timer(delay + jitter, () {
      if (mounted) _maybeLoad();
    });
  }

  static final Random _jitter = Random();

  @override
  void dispose() {
    _ads?.adsEnabledListenable.removeListener(_onAdsEnabledChanged);
    _ads?.rearmListenable.removeListener(_onRearm);
    _retryTimer?.cancel();
    final ad = _ad;
    if (ad != null) {
      // Hand ownership back BEFORE disposing, so a refresh callback can never
      // reach a dead ad — and so the service knows this one is gone.
      _ads?.releaseBanner(ad);
      ad.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Rebuild when premium status changes so Pro users never reserve space
    // (even on the first frame) and a mid-session upgrade collapses it at once.
    final ads = _ads;
    if (ads == null) return const SizedBox.shrink();
    // Also rebuild when the forced-ads tuning switch flips mid-session, so a
    // platform switched off collapses its banner row at once.
    return ValueListenableBuilder<int>(
      valueListenable: ads.forcedAdsSettingListenable,
      builder: (context, _, _) => _buildForPremium(context),
    );
  }

  Widget _buildForPremium(BuildContext context) {
    return BlocBuilder<PremiumCubit, PremiumState>(
      builder: (context, _) {
        // Waits for the saved Pro / Remove Ads state (see
        // shouldReserveBannerSpace): reserving before it made a Pro player's
        // screen claim the banner height, then give it back (owner,
        // 2026-12-13). Drift answers in milliseconds, inside the loading
        // screen.
        final reserve = _ads?.shouldReserveBannerSpace ?? false;

        // Pro / non-mobile → zero footprint from the first render.
        if (!reserve) return const SizedBox.shrink();

        // Non-Pro mobile → reserve the banner height NOW, regardless of
        // SDK/ad load state, so the layout never shifts. Empty until filled.
        // The adaptive height resolves in a platform call lasting milliseconds
        // — long before any ad could fill — so the 320×50 fallback height is
        // only ever visible when no adaptive size exists at all.
        final ad = _ad;
        final reservedHeight = (_adaptiveSize?.height ?? AdSize.banner.height)
            .toDouble();
        // A banner pinned to the top of a screen owns the top inset; one at
        // the bottom owns the bottom inset.
        final banner = SafeArea(
          top: widget.atTop,
          bottom: !widget.atTop,
          child: SizedBox(
            width: double.infinity,
            height: reservedHeight,
            // Profiling A/B only: --dart-define=LB_PROFILE_NO_BANNER=true
            // keeps the reserved space but never mounts the native ad view.
            child: (_loaded && ad != null && !_profileNoBanner)
                ? Center(
                    child: SizedBox(
                      width: ad.size.width.toDouble(),
                      height: ad.size.height.toDouble(),
                      child: AdWidget(ad: ad),
                    ),
                  )
                : _EmptyBannerStrip(
                    // A policy gap already draws a hairline against the
                    // banner; don't double it.
                    divider: widget.topGap <= 0,
                    atTop: widget.atTop,
                  ),
          ),
        );
        if (widget.topGap <= 0) return banner;
        // The gap (and its hairline) always sits between the banner and the
        // screen's content: above a bottom banner, below a top one.
        final gap = Container(
          height: widget.topGap,
          alignment: widget.atTop
              ? Alignment.topCenter
              : Alignment.bottomCenter,
          child: Container(
            height: 1,
            color: Colors.white.withValues(alpha: 0.08),
          ),
        );
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: widget.atTop ? [banner, gap] : [gap, banner],
        );
      },
    );
  }
}

/// What the reserved banner box shows before (or without) an ad: a hairline
/// on the edge facing the screen's content and a barely-there wash, so the
/// strip reads as a deliberate footer instead of a dead band. Nothing that
/// could pass for an ad or a button: no text, no boxed border, no tap
/// target. Same footprint as the ad, so the layout never shifts when one
/// arrives.
class _EmptyBannerStrip extends StatelessWidget {
  const _EmptyBannerStrip({required this.divider, required this.atTop});

  final bool divider;
  final bool atTop;

  @override
  Widget build(BuildContext context) {
    final p = context.lb;
    // Half-strength blockStroke: the line colour every Living Board block
    // uses, quiet enough to sit under the content.
    final line = BorderSide(
      color: p.blockStroke.withValues(alpha: p.blockStroke.a * .5),
    );
    return ExcludeSemantics(
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: p.lime.withValues(alpha: .03),
          border: divider
              ? Border(
                  top: atTop ? BorderSide.none : line,
                  bottom: atTop ? line : BorderSide.none,
                )
              : null,
        ),
        child: const SizedBox.expand(),
      ),
    );
  }
}
