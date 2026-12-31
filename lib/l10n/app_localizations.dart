import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_cs.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fa.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_hu.dart';
import 'app_localizations_id.dart';
import 'app_localizations_it.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ro.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_uk.dart';
import 'app_localizations_uz.dart';
import 'app_localizations_vi.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('cs'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fa'),
    Locale('fr'),
    Locale('hi'),
    Locale('hu'),
    Locale('id'),
    Locale('it'),
    Locale('nl'),
    Locale('pl'),
    Locale('pt'),
    Locale('ro'),
    Locale('ru'),
    Locale('tr'),
    Locale('uk'),
    Locale('uz'),
    Locale('vi'),
  ];

  /// Settings section header for the app language picker. Uppercase like the other section headers.
  ///
  /// In en, this message translates to:
  /// **'LANGUAGE'**
  String get settingsSectionLanguage;

  /// Language picker option that follows the device language.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get languageSystemDefault;

  /// Subtitle under the system-default language option.
  ///
  /// In en, this message translates to:
  /// **'Follow your device language'**
  String get languageSystemDefaultSubtitle;

  /// Generic cancel action in dialogs.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get commonCancel;

  /// No description provided for @mpOpponent.
  ///
  /// In en, this message translates to:
  /// **'Opponent'**
  String get mpOpponent;

  /// No description provided for @mpTimeUpDraw.
  ///
  /// In en, this message translates to:
  /// **'Time\'s up — dead even!'**
  String get mpTimeUpDraw;

  /// No description provided for @mpTimeUpYouWon.
  ///
  /// In en, this message translates to:
  /// **'Time\'s up — you had the higher score.'**
  String get mpTimeUpYouWon;

  /// No description provided for @mpTimeUpYouLost.
  ///
  /// In en, this message translates to:
  /// **'Time\'s up — your opponent had the higher score.'**
  String get mpTimeUpYouLost;

  /// No description provided for @mpMutualCrashDraw.
  ///
  /// In en, this message translates to:
  /// **'Both snakes crashed — it\'s a tie!'**
  String get mpMutualCrashDraw;

  /// No description provided for @mpMutualCrashYouWon.
  ///
  /// In en, this message translates to:
  /// **'Both snakes crashed — your score decided it.'**
  String get mpMutualCrashYouWon;

  /// No description provided for @mpMutualCrashYouLost.
  ///
  /// In en, this message translates to:
  /// **'Both snakes crashed — their score decided it.'**
  String get mpMutualCrashYouLost;

  /// No description provided for @mpMatchCancelled.
  ///
  /// In en, this message translates to:
  /// **'The match was cancelled.'**
  String get mpMatchCancelled;

  /// No description provided for @mpLastSnakeStanding.
  ///
  /// In en, this message translates to:
  /// **'Your opponent crashed. Last snake standing!'**
  String get mpLastSnakeStanding;

  /// No description provided for @mpDeathWall.
  ///
  /// In en, this message translates to:
  /// **'You crashed into the wall.'**
  String get mpDeathWall;

  /// No description provided for @mpDeathSelf.
  ///
  /// In en, this message translates to:
  /// **'You crashed into yourself.'**
  String get mpDeathSelf;

  /// No description provided for @mpDeathOpponent.
  ///
  /// In en, this message translates to:
  /// **'You crashed into your opponent.'**
  String get mpDeathOpponent;

  /// No description provided for @mpDeathHeadOn.
  ///
  /// In en, this message translates to:
  /// **'Head-on collision!'**
  String get mpDeathHeadOn;

  /// No description provided for @mpDeathForfeit.
  ///
  /// In en, this message translates to:
  /// **'Disconnected too long — match forfeited.'**
  String get mpDeathForfeit;

  /// No description provided for @mpBetterLuck.
  ///
  /// In en, this message translates to:
  /// **'Better luck next time!'**
  String get mpBetterLuck;

  /// No description provided for @mpRewardProcessing.
  ///
  /// In en, this message translates to:
  /// **'Rewards processing…'**
  String get mpRewardProcessing;

  /// Coin reward chip on the victory dialog.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{+{count} coin} other{+{count} coins}}'**
  String mpCoinReward(int count);

  /// No description provided for @mpLeaveGameTitle.
  ///
  /// In en, this message translates to:
  /// **'Leave Game?'**
  String get mpLeaveGameTitle;

  /// No description provided for @mpLeaveGameBody.
  ///
  /// In en, this message translates to:
  /// **'The match keeps running on the server — leaving forfeits it.'**
  String get mpLeaveGameBody;

  /// No description provided for @mpLeave.
  ///
  /// In en, this message translates to:
  /// **'Leave'**
  String get mpLeave;

  /// No description provided for @mpReconnecting.
  ///
  /// In en, this message translates to:
  /// **'RECONNECTING…'**
  String get mpReconnecting;

  /// No description provided for @mpReconnectingBody.
  ///
  /// In en, this message translates to:
  /// **'The match is still running on the server.'**
  String get mpReconnectingBody;

  /// No description provided for @mpGetReady.
  ///
  /// In en, this message translates to:
  /// **'GET READY'**
  String get mpGetReady;

  /// No description provided for @mpDroppingIntoArena.
  ///
  /// In en, this message translates to:
  /// **'Dropping you into the arena…'**
  String get mpDroppingIntoArena;

  /// Placeholder name in the versus header before the opponent is known. Keep short — the slot fits ~9 characters.
  ///
  /// In en, this message translates to:
  /// **'Waiting…'**
  String get mpWaitingPlayer;

  /// Tag on a player whose snake is dead. Very short.
  ///
  /// In en, this message translates to:
  /// **'OUT'**
  String get mpOut;

  /// Stat pill label for the snake's body length. Uppercase, short.
  ///
  /// In en, this message translates to:
  /// **'LENGTH'**
  String get mpLength;

  /// Small inline status under an opponent who lost connection. Lowercase.
  ///
  /// In en, this message translates to:
  /// **'reconnecting…'**
  String get mpReconnectingInline;

  /// No description provided for @puSpeedBoost.
  ///
  /// In en, this message translates to:
  /// **'Speed Boost'**
  String get puSpeedBoost;

  /// No description provided for @puInvincibility.
  ///
  /// In en, this message translates to:
  /// **'Invincibility'**
  String get puInvincibility;

  /// No description provided for @puScoreMultiplier.
  ///
  /// In en, this message translates to:
  /// **'Score Multiplier'**
  String get puScoreMultiplier;

  /// No description provided for @puSlowMotion.
  ///
  /// In en, this message translates to:
  /// **'Slow Motion'**
  String get puSlowMotion;

  /// No description provided for @homeNoAdReady.
  ///
  /// In en, this message translates to:
  /// **'No ad ready just yet — try again in a few seconds.'**
  String get homeNoAdReady;

  /// No description provided for @homeFreeSpeedBoostTitle.
  ///
  /// In en, this message translates to:
  /// **'Free Speed Boost'**
  String get homeFreeSpeedBoostTitle;

  /// No description provided for @homeFreeSpeedBoostBody.
  ///
  /// In en, this message translates to:
  /// **'Watch a short ad to add a free Speed Boost power-up to your loadout. It activates 5 seconds into your next game.'**
  String get homeFreeSpeedBoostBody;

  /// No description provided for @homeNotNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get homeNotNow;

  /// No description provided for @homeWatchAd.
  ///
  /// In en, this message translates to:
  /// **'Watch ad'**
  String get homeWatchAd;

  /// No description provided for @homeFreeSpeedBoostAdded.
  ///
  /// In en, this message translates to:
  /// **'Free Speed Boost added to your loadout!'**
  String get homeFreeSpeedBoostAdded;

  /// No description provided for @homeAdNotFinished.
  ///
  /// In en, this message translates to:
  /// **'Ad not finished — watch the full ad to earn your reward.'**
  String get homeAdNotFinished;

  /// No description provided for @homeStartPlaying.
  ///
  /// In en, this message translates to:
  /// **'START PLAYING'**
  String get homeStartPlaying;

  /// No description provided for @settingsSectionVisual.
  ///
  /// In en, this message translates to:
  /// **'VISUAL'**
  String get settingsSectionVisual;

  /// No description provided for @settingsSectionNotifications.
  ///
  /// In en, this message translates to:
  /// **'NOTIFICATIONS'**
  String get settingsSectionNotifications;

  /// No description provided for @settingsSectionUserProfile.
  ///
  /// In en, this message translates to:
  /// **'USER PROFILE'**
  String get settingsSectionUserProfile;

  /// No description provided for @settingsSectionHelp.
  ///
  /// In en, this message translates to:
  /// **'HELP & TUTORIAL'**
  String get settingsSectionHelp;

  /// No description provided for @settingsSectionLegal.
  ///
  /// In en, this message translates to:
  /// **'LEGAL'**
  String get settingsSectionLegal;

  /// No description provided for @settingsSectionPremium.
  ///
  /// In en, this message translates to:
  /// **'PREMIUM FEATURES'**
  String get settingsSectionPremium;

  /// No description provided for @settingsSnapMovement.
  ///
  /// In en, this message translates to:
  /// **'Snap Movement'**
  String get settingsSnapMovement;

  /// No description provided for @settingsSnapMovementSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Move cell by cell like the original. Turns land the instant you press.'**
  String get settingsSnapMovementSubtitle;

  /// No description provided for @gameTurnLeft.
  ///
  /// In en, this message translates to:
  /// **'Turn left'**
  String get gameTurnLeft;

  /// No description provided for @gameTurnRight.
  ///
  /// In en, this message translates to:
  /// **'Turn right'**
  String get gameTurnRight;

  /// No description provided for @gameTurnControls.
  ///
  /// In en, this message translates to:
  /// **'Turn buttons'**
  String get gameTurnControls;

  /// No description provided for @gameJoystick.
  ///
  /// In en, this message translates to:
  /// **'Joystick'**
  String get gameJoystick;

  /// No description provided for @gameJoystickHint.
  ///
  /// In en, this message translates to:
  /// **'Push to steer'**
  String get gameJoystickHint;

  /// No description provided for @wtControlOptionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Not a swiper?'**
  String get wtControlOptionsTitle;

  /// No description provided for @wtControlOptionsMsg.
  ///
  /// In en, this message translates to:
  /// **'Prefer buttons? Pause and pick a D-Pad, two big Turn buttons, or a floating Joystick. Turn on Snap Movement if you want every turn to land the instant you press. All of it lives in Settings → Controls too.'**
  String get wtControlOptionsMsg;

  /// No description provided for @insTurnButtons.
  ///
  /// In en, this message translates to:
  /// **'Turn Buttons'**
  String get insTurnButtons;

  /// No description provided for @insTurnButtonsDesc.
  ///
  /// In en, this message translates to:
  /// **'Two big buttons, one per corner: turn left, turn right. Never a reversal'**
  String get insTurnButtonsDesc;

  /// No description provided for @insJoystick.
  ///
  /// In en, this message translates to:
  /// **'Stick'**
  String get insJoystick;

  /// No description provided for @insJoystickDesc.
  ///
  /// In en, this message translates to:
  /// **'Touch anywhere in the control area and slide up, down, left or right'**
  String get insJoystickDesc;

  /// No description provided for @insSnap.
  ///
  /// In en, this message translates to:
  /// **'Snap Movement'**
  String get insSnap;

  /// No description provided for @insSnapDesc.
  ///
  /// In en, this message translates to:
  /// **'Move cell by cell like the original, so turns land the instant you press'**
  String get insSnapDesc;

  /// No description provided for @settingsOnScreenControls.
  ///
  /// In en, this message translates to:
  /// **'On-Screen Controls'**
  String get settingsOnScreenControls;

  /// No description provided for @settingsOnScreenControlsDesc.
  ///
  /// In en, this message translates to:
  /// **'D-Pad, Turn buttons or Joystick — pick under Button Layout'**
  String get settingsOnScreenControlsDesc;

  /// No description provided for @settingsDPadPosition.
  ///
  /// In en, this message translates to:
  /// **'D-Pad Position'**
  String get settingsDPadPosition;

  /// No description provided for @settingsDesktopControls.
  ///
  /// In en, this message translates to:
  /// **'Desktop/Web Controls'**
  String get settingsDesktopControls;

  /// No description provided for @settingsArrowKeys.
  ///
  /// In en, this message translates to:
  /// **'Arrow Keys'**
  String get settingsArrowKeys;

  /// No description provided for @settingsWasdKeys.
  ///
  /// In en, this message translates to:
  /// **'WASD Keys'**
  String get settingsWasdKeys;

  /// No description provided for @settingsSpacebar.
  ///
  /// In en, this message translates to:
  /// **'Spacebar'**
  String get settingsSpacebar;

  /// No description provided for @settingsMouseClick.
  ///
  /// In en, this message translates to:
  /// **'Mouse Click'**
  String get settingsMouseClick;

  /// No description provided for @settingsChangeDirection.
  ///
  /// In en, this message translates to:
  /// **'Change direction'**
  String get settingsChangeDirection;

  /// No description provided for @settingsPauseResume.
  ///
  /// In en, this message translates to:
  /// **'Pause/Resume game'**
  String get settingsPauseResume;

  /// No description provided for @settingsTouchControlsIfAvailable.
  ///
  /// In en, this message translates to:
  /// **'Touch Controls (if available)'**
  String get settingsTouchControlsIfAvailable;

  /// No description provided for @settingsTouchControls.
  ///
  /// In en, this message translates to:
  /// **'Touch Controls'**
  String get settingsTouchControls;

  /// No description provided for @settingsSwipeGestures.
  ///
  /// In en, this message translates to:
  /// **'Swipe Gestures'**
  String get settingsSwipeGestures;

  /// No description provided for @settingsTapScreen.
  ///
  /// In en, this message translates to:
  /// **'Tap Screen'**
  String get settingsTapScreen;

  /// No description provided for @settingsSwipeUp.
  ///
  /// In en, this message translates to:
  /// **'Swipe Up ↑'**
  String get settingsSwipeUp;

  /// No description provided for @settingsSwipeDown.
  ///
  /// In en, this message translates to:
  /// **'Swipe Down ↓'**
  String get settingsSwipeDown;

  /// No description provided for @settingsSwipeLeft.
  ///
  /// In en, this message translates to:
  /// **'Swipe Left ←'**
  String get settingsSwipeLeft;

  /// No description provided for @settingsSwipeRight.
  ///
  /// In en, this message translates to:
  /// **'Swipe Right →'**
  String get settingsSwipeRight;

  /// No description provided for @settingsMoveSnakeUp.
  ///
  /// In en, this message translates to:
  /// **'Move snake up'**
  String get settingsMoveSnakeUp;

  /// No description provided for @settingsMoveSnakeDown.
  ///
  /// In en, this message translates to:
  /// **'Move snake down'**
  String get settingsMoveSnakeDown;

  /// No description provided for @settingsMoveSnakeLeft.
  ///
  /// In en, this message translates to:
  /// **'Move snake left'**
  String get settingsMoveSnakeLeft;

  /// No description provided for @settingsMoveSnakeRight.
  ///
  /// In en, this message translates to:
  /// **'Move snake right'**
  String get settingsMoveSnakeRight;

  /// No description provided for @settingsGameModeLocked.
  ///
  /// In en, this message translates to:
  /// **'Complete current game to change game mode'**
  String get settingsGameModeLocked;

  /// No description provided for @settingsEasyNote.
  ///
  /// In en, this message translates to:
  /// **'Coins, XP and achievements still count on Easy — only high scores and leaderboards are paused.'**
  String get settingsEasyNote;

  /// No description provided for @settingsDifficultyLocked.
  ///
  /// In en, this message translates to:
  /// **'Finish your current game to change difficulty.'**
  String get settingsDifficultyLocked;

  /// No description provided for @settingsBoardSizeLocked.
  ///
  /// In en, this message translates to:
  /// **'Complete current game to change board size'**
  String get settingsBoardSizeLocked;

  /// No description provided for @settingsCrashFeedbackSubtitle.
  ///
  /// In en, this message translates to:
  /// **'How long to show crash explanation'**
  String get settingsCrashFeedbackSubtitle;

  /// No description provided for @settingsScreenShake.
  ///
  /// In en, this message translates to:
  /// **'Screen Shake'**
  String get settingsScreenShake;

  /// No description provided for @settingsScreenShakeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Shake the screen on collisions and game events'**
  String get settingsScreenShakeSubtitle;

  /// No description provided for @settingsBrowseThemes.
  ///
  /// In en, this message translates to:
  /// **'BROWSE THEMES'**
  String get settingsBrowseThemes;

  /// No description provided for @settingsSnakeTrail.
  ///
  /// In en, this message translates to:
  /// **'Snake Trail Effects'**
  String get settingsSnakeTrail;

  /// No description provided for @settingsSnakeTrailSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enable particle trails behind the snake'**
  String get settingsSnakeTrailSubtitle;

  /// No description provided for @settingsSectionDisplay.
  ///
  /// In en, this message translates to:
  /// **'DISPLAY'**
  String get settingsSectionDisplay;

  /// No description provided for @settingsDisplayHz.
  ///
  /// In en, this message translates to:
  /// **'Hz'**
  String get settingsDisplayHz;

  /// Ceiling shown next to the live refresh-rate readout in Display settings.
  ///
  /// In en, this message translates to:
  /// **'up to {rate} Hz'**
  String settingsDisplayUpTo(String rate);

  /// No description provided for @settingsDisplayReading.
  ///
  /// In en, this message translates to:
  /// **'Reading your display…'**
  String get settingsDisplayReading;

  /// No description provided for @settingsDisplayCurrentCaption.
  ///
  /// In en, this message translates to:
  /// **'What your screen is refreshing at right now.'**
  String get settingsDisplayCurrentCaption;

  /// Settings note when the 120 Hz switch is on but the phone's own refresh-rate setting keeps the app at a lower rate (e.g. realme/OPPO Auto mode)
  ///
  /// In en, this message translates to:
  /// **'Your phone is keeping Snake Classic at {rate} Hz. To allow more, set your phone\'s screen refresh rate to High in its display settings.'**
  String settingsDisplaySystemCapNote(String rate);

  /// No description provided for @settingsDisplayBatteryNote.
  ///
  /// In en, this message translates to:
  /// **'Battery saver is on, so your display may stay at its standard rate until you turn it off.'**
  String get settingsDisplayBatteryNote;

  /// No description provided for @settingsDisplayThermalNote.
  ///
  /// In en, this message translates to:
  /// **'Your device is warm. It may hold a lower rate for a while to cool down, which is normal.'**
  String get settingsDisplayThermalNote;

  /// No description provided for @settingsDisplaySingleRateNote.
  ///
  /// In en, this message translates to:
  /// **'This screen runs at a single refresh rate, so there is nothing to unlock here. The game is already as smooth as it gets on this device.'**
  String get settingsDisplaySingleRateNote;

  /// No description provided for @settingsDisplayFooter.
  ///
  /// In en, this message translates to:
  /// **'Snake Classic runs at 60 Hz unless you turn on the higher rate in Sound & Feel. Higher rates look smoother and use more battery, and your device\'s power saving always comes first.'**
  String get settingsDisplayFooter;

  /// No description provided for @settingsDisplaySupportedTitle.
  ///
  /// In en, this message translates to:
  /// **'THIS DISPLAY'**
  String get settingsDisplaySupportedTitle;

  /// No description provided for @settingsNotifDailyReminder.
  ///
  /// In en, this message translates to:
  /// **'Daily Reminder'**
  String get settingsNotifDailyReminder;

  /// No description provided for @settingsNotifTournament.
  ///
  /// In en, this message translates to:
  /// **'Tournament Alerts'**
  String get settingsNotifTournament;

  /// No description provided for @settingsNotifAchievement.
  ///
  /// In en, this message translates to:
  /// **'Achievement Unlocks'**
  String get settingsNotifAchievement;

  /// No description provided for @settingsNotifSocial.
  ///
  /// In en, this message translates to:
  /// **'Social Updates'**
  String get settingsNotifSocial;

  /// No description provided for @settingsNotifSpecialEvents.
  ///
  /// In en, this message translates to:
  /// **'Special Events'**
  String get settingsNotifSpecialEvents;

  /// No description provided for @settingsNotSet.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get settingsNotSet;

  /// No description provided for @settingsUsername.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get settingsUsername;

  /// No description provided for @settingsGuestAccount.
  ///
  /// In en, this message translates to:
  /// **'Guest Account'**
  String get settingsGuestAccount;

  /// No description provided for @accountSwitchTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to an existing account?'**
  String get accountSwitchTitle;

  /// No description provided for @accountSwitchBody.
  ///
  /// In en, this message translates to:
  /// **'If this account has already played Snake Classic, its progress is restored and becomes the one you keep. Coins, scores and stats from this device do not transfer.\n\nTo keep this device\'s progress instead, use an account you haven\'t played with before.'**
  String get accountSwitchBody;

  /// No description provided for @accountSwitchConfirm.
  ///
  /// In en, this message translates to:
  /// **'Sign in anyway'**
  String get accountSwitchConfirm;

  /// No description provided for @settingsAuthenticatedAccount.
  ///
  /// In en, this message translates to:
  /// **'Authenticated Account'**
  String get settingsAuthenticatedAccount;

  /// No description provided for @accountNotBackedUpTitle.
  ///
  /// In en, this message translates to:
  /// **'Not backed up'**
  String get accountNotBackedUpTitle;

  /// No description provided for @accountNotBackedUpBody.
  ///
  /// In en, this message translates to:
  /// **'This progress is tied to this install. Sign in so you can get it back after reinstalling or on a new phone.'**
  String get accountNotBackedUpBody;

  /// No description provided for @settingsChangeUsername.
  ///
  /// In en, this message translates to:
  /// **'CHANGE USERNAME'**
  String get settingsChangeUsername;

  /// No description provided for @settingsGuestSignInHint.
  ///
  /// In en, this message translates to:
  /// **'Sign in to keep your progress and play with friends'**
  String get settingsGuestSignInHint;

  /// No description provided for @settingsUsernameVisibleHint.
  ///
  /// In en, this message translates to:
  /// **'Your username is visible to friends and on leaderboards'**
  String get settingsUsernameVisibleHint;

  /// No description provided for @settingsReplayTutorial.
  ///
  /// In en, this message translates to:
  /// **'REPLAY TUTORIAL'**
  String get settingsReplayTutorial;

  /// No description provided for @settingsReplayTutorialSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Watch the home tour or game tutorial again'**
  String get settingsReplayTutorialSubtitle;

  /// No description provided for @settingsAboutCredits.
  ///
  /// In en, this message translates to:
  /// **'ABOUT & CREDITS'**
  String get settingsAboutCredits;

  /// No description provided for @settingsAboutCreditsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'App version, credits, and links'**
  String get settingsAboutCreditsSubtitle;

  /// No description provided for @settingsRateApp.
  ///
  /// In en, this message translates to:
  /// **'RATE SNAKE CLASSIC'**
  String get settingsRateApp;

  /// No description provided for @settingsRateAppSubtitleIos.
  ///
  /// In en, this message translates to:
  /// **'Enjoying the game? Leave a review on the App Store'**
  String get settingsRateAppSubtitleIos;

  /// No description provided for @settingsRateAppSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enjoying the game? Leave us a review!'**
  String get settingsRateAppSubtitle;

  /// No description provided for @settingsAdPrivacy.
  ///
  /// In en, this message translates to:
  /// **'PRIVACY & AD CHOICES'**
  String get settingsAdPrivacy;

  /// No description provided for @settingsAdPrivacySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage personalized ad consent'**
  String get settingsAdPrivacySubtitle;

  /// No description provided for @settingsAdPrivacyUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Ad privacy options aren\'t available right now.'**
  String get settingsAdPrivacyUnavailable;

  /// No description provided for @settingsReplayDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Replay Tutorial'**
  String get settingsReplayDialogTitle;

  /// No description provided for @settingsReplayDialogBody.
  ///
  /// In en, this message translates to:
  /// **'Which tutorial would you like to replay?'**
  String get settingsReplayDialogBody;

  /// No description provided for @settingsHomeTour.
  ///
  /// In en, this message translates to:
  /// **'Home Tour'**
  String get settingsHomeTour;

  /// No description provided for @settingsGameTutorial.
  ///
  /// In en, this message translates to:
  /// **'Game Tutorial'**
  String get settingsGameTutorial;

  /// No description provided for @settingsPrivacyPolicyTitle.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get settingsPrivacyPolicyTitle;

  /// No description provided for @settingsPrivacyPolicyButton.
  ///
  /// In en, this message translates to:
  /// **'PRIVACY POLICY'**
  String get settingsPrivacyPolicyButton;

  /// No description provided for @settingsTermsTitle.
  ///
  /// In en, this message translates to:
  /// **'Terms of Use'**
  String get settingsTermsTitle;

  /// No description provided for @settingsTermsButton.
  ///
  /// In en, this message translates to:
  /// **'TERMS OF USE'**
  String get settingsTermsButton;

  /// Auto-renewable subscription disclosure shown on the purchase surfaces when running on iOS/macOS. Required by Apple guideline 3.1.2(c). Keep the 24-hour cancellation window and the 'same price and duration' wording — they are the legally load-bearing parts. 'App Store' is a brand name: do not translate it. See the GooglePlay variant for the Android copy; the two must stay in sync apart from the store name and where the user manages the subscription.
  ///
  /// In en, this message translates to:
  /// **'Payment is charged to your App Store account at confirmation of purchase. The subscription automatically renews for the same price and duration unless it is cancelled at least 24 hours before the end of the current period. Manage or cancel anytime in your account settings after purchase.'**
  String get legalAutoRenewDisclosureAppStore;

  /// Android counterpart of legalAutoRenewDisclosureAppStore, shown when running on Android. Same legal content; differs only in the store name and the fact that subscriptions are managed in Google Play rather than the account settings. 'Google Play' is a brand name: do not translate it.
  ///
  /// In en, this message translates to:
  /// **'Payment is charged to your Google Play account at confirmation of purchase. The subscription automatically renews for the same price and duration unless it is cancelled at least 24 hours before the end of the current period. Manage or cancel anytime in your Google Play subscription settings after purchase.'**
  String get legalAutoRenewDisclosureGooglePlay;

  /// Label for the Terms of Use link in the subscription legal footer. Distinct from settingsTermsTitle because Apple expects the EULA to be identified as such on the purchase surface. Leave '(EULA)' untranslated.
  ///
  /// In en, this message translates to:
  /// **'Terms of Use (EULA)'**
  String get legalTermsEulaLink;

  /// No description provided for @settingsChangeUsernameTitle.
  ///
  /// In en, this message translates to:
  /// **'Change Username'**
  String get settingsChangeUsernameTitle;

  /// No description provided for @settingsCurrentLabel.
  ///
  /// In en, this message translates to:
  /// **'Current:'**
  String get settingsCurrentLabel;

  /// No description provided for @settingsUsernameDialogBody.
  ///
  /// In en, this message translates to:
  /// **'Choose a unique username that represents you in the game.'**
  String get settingsUsernameDialogBody;

  /// No description provided for @settingsEnterNewUsername.
  ///
  /// In en, this message translates to:
  /// **'Enter new username'**
  String get settingsEnterNewUsername;

  /// No description provided for @settingsUsernameRules.
  ///
  /// In en, this message translates to:
  /// **'• 3-20 characters\n• Must start with a letter\n• Letters, numbers, and underscores only'**
  String get settingsUsernameRules;

  /// No description provided for @settingsUsernameUpdateFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to update username'**
  String get settingsUsernameUpdateFailed;

  /// No description provided for @settingsUsernameUpdated.
  ///
  /// In en, this message translates to:
  /// **'Username updated to \"{name}\"'**
  String settingsUsernameUpdated(String name);

  /// No description provided for @settingsUpdate.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get settingsUpdate;

  /// No description provided for @settingsProTitle.
  ///
  /// In en, this message translates to:
  /// **'Snake Classic Pro'**
  String get settingsProTitle;

  /// No description provided for @settingsPremiumStatus.
  ///
  /// In en, this message translates to:
  /// **'Premium Status'**
  String get settingsPremiumStatus;

  /// No description provided for @settingsActiveSubscription.
  ///
  /// In en, this message translates to:
  /// **'Active subscription'**
  String get settingsActiveSubscription;

  /// No description provided for @settingsUnlockPremium.
  ///
  /// In en, this message translates to:
  /// **'Unlock premium features'**
  String get settingsUnlockPremium;

  /// No description provided for @settingsRenews.
  ///
  /// In en, this message translates to:
  /// **'Renews {date}'**
  String settingsRenews(String date);

  /// No description provided for @settingsProBadge.
  ///
  /// In en, this message translates to:
  /// **'PRO'**
  String get settingsProBadge;

  /// No description provided for @settingsUpgradeToPro.
  ///
  /// In en, this message translates to:
  /// **'Upgrade to Pro'**
  String get settingsUpgradeToPro;

  /// No description provided for @settingsRestorePurchases.
  ///
  /// In en, this message translates to:
  /// **'Restore Purchases'**
  String get settingsRestorePurchases;

  /// No description provided for @settingsPurchaseHistory.
  ///
  /// In en, this message translates to:
  /// **'Purchase History'**
  String get settingsPurchaseHistory;

  /// No description provided for @settingsSnakeCosmetics.
  ///
  /// In en, this message translates to:
  /// **'Snake Cosmetics'**
  String get settingsSnakeCosmetics;

  /// No description provided for @settingsBattlePass.
  ///
  /// In en, this message translates to:
  /// **'Battle Pass'**
  String get settingsBattlePass;

  /// No description provided for @settingsTier.
  ///
  /// In en, this message translates to:
  /// **'Tier {tier}'**
  String settingsTier(int tier);

  /// No description provided for @settingsRestoring.
  ///
  /// In en, this message translates to:
  /// **'Restoring purchases...'**
  String get settingsRestoring;

  /// No description provided for @settingsRestored.
  ///
  /// In en, this message translates to:
  /// **'Purchases restored successfully!'**
  String get settingsRestored;

  /// No description provided for @settingsRestoreFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to restore purchases. Please try again.'**
  String get settingsRestoreFailed;

  /// No description provided for @settingsNoPurchases.
  ///
  /// In en, this message translates to:
  /// **'No purchases found'**
  String get settingsNoPurchases;

  /// No description provided for @settingsUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get settingsUnknown;

  /// No description provided for @settingsStatusLine.
  ///
  /// In en, this message translates to:
  /// **'Status: {status}'**
  String settingsStatusLine(String status);

  /// No description provided for @settingsDateLine.
  ///
  /// In en, this message translates to:
  /// **'Date: {date}'**
  String settingsDateLine(String date);

  /// No description provided for @settingsPurchaseNumber.
  ///
  /// In en, this message translates to:
  /// **'Purchase #{number}'**
  String settingsPurchaseNumber(int number);

  /// No description provided for @settingsDataParseError.
  ///
  /// In en, this message translates to:
  /// **'Data parsing error'**
  String get settingsDataParseError;

  /// No description provided for @settingsClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get settingsClose;

  /// No description provided for @settingsHistoryLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load purchase history'**
  String get settingsHistoryLoadFailed;

  /// No description provided for @settingsUnknownDate.
  ///
  /// In en, this message translates to:
  /// **'Unknown date'**
  String get settingsUnknownDate;

  /// No description provided for @mpLobbyNoFriends.
  ///
  /// In en, this message translates to:
  /// **'No friends yet — add some from the Friends screen!'**
  String get mpLobbyNoFriends;

  /// No description provided for @mpLobbyInviteFriendTo.
  ///
  /// In en, this message translates to:
  /// **'Invite a friend to room {code}'**
  String mpLobbyInviteFriendTo(Object code);

  /// No description provided for @mpLobbyInviteSent.
  ///
  /// In en, this message translates to:
  /// **'🎮 Invite sent to {name}!'**
  String mpLobbyInviteSent(Object name);

  /// No description provided for @mpLobbyInviteFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not send the invite — try again'**
  String get mpLobbyInviteFailed;

  /// No description provided for @mpLobbyOffline.
  ///
  /// In en, this message translates to:
  /// **'You\'re offline. Multiplayer requires an internet connection.'**
  String get mpLobbyOffline;

  /// No description provided for @mpLobbyGo.
  ///
  /// In en, this message translates to:
  /// **'GO!'**
  String get mpLobbyGo;

  /// No description provided for @mpLobbyGetReady.
  ///
  /// In en, this message translates to:
  /// **'Get Ready!'**
  String get mpLobbyGetReady;

  /// No description provided for @mpLobbyRoomCodeCopied.
  ///
  /// In en, this message translates to:
  /// **'Room code copied!'**
  String get mpLobbyRoomCodeCopied;

  /// No description provided for @mpLobbyFinding.
  ///
  /// In en, this message translates to:
  /// **'FINDING...'**
  String get mpLobbyFinding;

  /// No description provided for @mpLobbySearching.
  ///
  /// In en, this message translates to:
  /// **'SEARCHING FOR PLAYERS...'**
  String get mpLobbySearching;

  /// No description provided for @mpLobbyModePlayers.
  ///
  /// In en, this message translates to:
  /// **'{mode} • {count, plural, one{{count} Player} other{{count} Players}}'**
  String mpLobbyModePlayers(num count, Object mode);

  /// No description provided for @mpLobbyQueuePosition.
  ///
  /// In en, this message translates to:
  /// **'Queue Position: {position}'**
  String mpLobbyQueuePosition(Object position);

  /// No description provided for @mpLobbyConnectionLostTitle.
  ///
  /// In en, this message translates to:
  /// **'CONNECTION LOST'**
  String get mpLobbyConnectionLostTitle;

  /// No description provided for @mpLobbyConnectionLostBody.
  ///
  /// In en, this message translates to:
  /// **'Your connection dropped while we were searching.\nCheck Wi-Fi or mobile data and try again.'**
  String get mpLobbyConnectionLostBody;

  /// No description provided for @mpLobbyTimedOutTitle.
  ///
  /// In en, this message translates to:
  /// **'NO MATCH YET'**
  String get mpLobbyTimedOutTitle;

  /// No description provided for @mpLobbyTimedOutBody.
  ///
  /// In en, this message translates to:
  /// **'This search ran longer than it should have.\nTry again — matches usually take under a minute.'**
  String get mpLobbyTimedOutBody;

  /// No description provided for @mpLobbyWaitingForConnection.
  ///
  /// In en, this message translates to:
  /// **'Connection lost — waiting to reconnect…'**
  String get mpLobbyWaitingForConnection;

  /// No description provided for @mpLobbyUnreachableTitle.
  ///
  /// In en, this message translates to:
  /// **'CAN\'T REACH MATCHMAKING'**
  String get mpLobbyUnreachableTitle;

  /// Shown when quick match cannot reach the backend at all. NOT shown merely because the queue is empty — the server always resolves a queued player, so an empty queue is not a failure.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t reach the server.\nCheck your connection and try again.'**
  String get mpLobbyUnreachableBody;

  /// No description provided for @mpLobbyGoBack.
  ///
  /// In en, this message translates to:
  /// **'GO BACK'**
  String get mpLobbyGoBack;

  /// No description provided for @mpLobbyTryAgain.
  ///
  /// In en, this message translates to:
  /// **'TRY AGAIN'**
  String get mpLobbyTryAgain;

  /// No description provided for @mpLobbyJoinRoom.
  ///
  /// In en, this message translates to:
  /// **'JOIN ROOM'**
  String get mpLobbyJoinRoom;

  /// No description provided for @mpLobbyEnterRoomCode.
  ///
  /// In en, this message translates to:
  /// **'Enter room code'**
  String get mpLobbyEnterRoomCode;

  /// No description provided for @mpLobbyWaitingForPlayer.
  ///
  /// In en, this message translates to:
  /// **'Waiting for player...'**
  String get mpLobbyWaitingForPlayer;

  /// No description provided for @mpLobbyStartGame.
  ///
  /// In en, this message translates to:
  /// **'START GAME'**
  String get mpLobbyStartGame;

  /// No description provided for @mpLobbyWaitingForHost.
  ///
  /// In en, this message translates to:
  /// **'Waiting for host to start...'**
  String get mpLobbyWaitingForHost;

  /// No description provided for @mpLobbyReadyDone.
  ///
  /// In en, this message translates to:
  /// **'READY!'**
  String get mpLobbyReadyDone;

  /// No description provided for @mpModeClassicDesc.
  ///
  /// In en, this message translates to:
  /// **'Traditional Snake battle'**
  String get mpModeClassicDesc;

  /// No description provided for @mpModeSpeedDesc.
  ///
  /// In en, this message translates to:
  /// **'Speed increases over time'**
  String get mpModeSpeedDesc;

  /// No description provided for @mpModeSurvivalDesc.
  ///
  /// In en, this message translates to:
  /// **'Last snake standing wins'**
  String get mpModeSurvivalDesc;

  /// No description provided for @mpModePowerUpDesc.
  ///
  /// In en, this message translates to:
  /// **'Power-ups everywhere!'**
  String get mpModePowerUpDesc;

  /// No description provided for @mpStatusWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting'**
  String get mpStatusWaiting;

  /// No description provided for @mpStatusReady.
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get mpStatusReady;

  /// No description provided for @mpStatusPlaying.
  ///
  /// In en, this message translates to:
  /// **'Playing'**
  String get mpStatusPlaying;

  /// No description provided for @mpStatusCrashed.
  ///
  /// In en, this message translates to:
  /// **'Crashed'**
  String get mpStatusCrashed;

  /// No description provided for @mpStatusDisconnected.
  ///
  /// In en, this message translates to:
  /// **'Disconnected'**
  String get mpStatusDisconnected;

  /// No description provided for @goNoAdAvailable.
  ///
  /// In en, this message translates to:
  /// **'No ad available right now, try again shortly'**
  String get goNoAdAvailable;

  /// No description provided for @goCoinsDoubled.
  ///
  /// In en, this message translates to:
  /// **'🎉 Coins doubled — +{count} bonus coins!'**
  String goCoinsDoubled(Object count);

  /// No description provided for @goAdBonusCoins.
  ///
  /// In en, this message translates to:
  /// **'🎉 +{count} bonus coins for watching!'**
  String goAdBonusCoins(Object count);

  /// No description provided for @goClaimedTotal.
  ///
  /// In en, this message translates to:
  /// **'Claimed {count} coins from daily challenges!'**
  String goClaimedTotal(Object count);

  /// No description provided for @goRibbonTournamentSubmitted.
  ///
  /// In en, this message translates to:
  /// **'TOURNAMENT SCORE SUBMITTED!'**
  String get goRibbonTournamentSubmitted;

  /// No description provided for @goRibbonTournamentFailed.
  ///
  /// In en, this message translates to:
  /// **'SCORE NOT SUBMITTED — CHECK CONNECTION'**
  String get goRibbonTournamentFailed;

  /// No description provided for @goRibbonTournamentSubmitting.
  ///
  /// In en, this message translates to:
  /// **'SUBMITTING TOURNAMENT SCORE…'**
  String get goRibbonTournamentSubmitting;

  /// No description provided for @goAdNoticeRewarded.
  ///
  /// In en, this message translates to:
  /// **'Short ad before your next game · +{count} coins'**
  String goAdNoticeRewarded(Object count);

  /// No description provided for @goAdNoticeInterstitial.
  ///
  /// In en, this message translates to:
  /// **'A short ad plays before your next game'**
  String get goAdNoticeInterstitial;

  /// No description provided for @adBreakStarting.
  ///
  /// In en, this message translates to:
  /// **'Ad starting…'**
  String get adBreakStarting;

  /// No description provided for @storeTabPro.
  ///
  /// In en, this message translates to:
  /// **'Pro'**
  String get storeTabPro;

  /// No description provided for @storeTabCoins.
  ///
  /// In en, this message translates to:
  /// **'Coins'**
  String get storeTabCoins;

  /// No description provided for @storeTabThemes.
  ///
  /// In en, this message translates to:
  /// **'Themes'**
  String get storeTabThemes;

  /// No description provided for @storeTabSkins.
  ///
  /// In en, this message translates to:
  /// **'Skins'**
  String get storeTabSkins;

  /// No description provided for @storeTabTrails.
  ///
  /// In en, this message translates to:
  /// **'Trails'**
  String get storeTabTrails;

  /// No description provided for @storeTabPowerUps.
  ///
  /// In en, this message translates to:
  /// **'Power-Ups'**
  String get storeTabPowerUps;

  /// No description provided for @storeBonusMultiplier.
  ///
  /// In en, this message translates to:
  /// **'{multiplier}x BONUS'**
  String storeBonusMultiplier(Object multiplier);

  /// No description provided for @storeSubscribeBeforePromoEnds.
  ///
  /// In en, this message translates to:
  /// **'Subscribe before your free Pro ends'**
  String get storeSubscribeBeforePromoEnds;

  /// No description provided for @storeMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get storeMonthly;

  /// No description provided for @storeYearly.
  ///
  /// In en, this message translates to:
  /// **'Yearly'**
  String get storeYearly;

  /// No description provided for @storePerMonth.
  ///
  /// In en, this message translates to:
  /// **'/month'**
  String get storePerMonth;

  /// No description provided for @storePerYear.
  ///
  /// In en, this message translates to:
  /// **'/year'**
  String get storePerYear;

  /// No description provided for @storeFreeTrialBadge.
  ///
  /// In en, this message translates to:
  /// **'{days}-day free trial'**
  String storeFreeTrialBadge(Object days);

  /// No description provided for @storeStartFreeTrial.
  ///
  /// In en, this message translates to:
  /// **'Start free trial'**
  String get storeStartFreeTrial;

  /// No description provided for @storePlanDisplayName.
  ///
  /// In en, this message translates to:
  /// **'{title} plan'**
  String storePlanDisplayName(Object title);

  /// No description provided for @storeVerifyingEllipsis.
  ///
  /// In en, this message translates to:
  /// **'Verifying…'**
  String get storeVerifyingEllipsis;

  /// No description provided for @storeYoureOnFreePro.
  ///
  /// In en, this message translates to:
  /// **'You\'re on free Pro!'**
  String get storeYoureOnFreePro;

  /// No description provided for @storeFreePro.
  ///
  /// In en, this message translates to:
  /// **'Free Pro'**
  String get storeFreePro;

  /// No description provided for @storeProMonthly.
  ///
  /// In en, this message translates to:
  /// **'Pro Monthly'**
  String get storeProMonthly;

  /// No description provided for @storeKeepPro.
  ///
  /// In en, this message translates to:
  /// **'Keep Pro — Subscribe'**
  String get storeKeepPro;

  /// No description provided for @storePromoBadge.
  ///
  /// In en, this message translates to:
  /// **'PROMO'**
  String get storePromoBadge;

  /// No description provided for @storeEndingSoon.
  ///
  /// In en, this message translates to:
  /// **'Ending soon'**
  String get storeEndingSoon;

  /// No description provided for @storeEndsInDh.
  ///
  /// In en, this message translates to:
  /// **'Ends in {days}d {hours}h'**
  String storeEndsInDh(Object days, Object hours);

  /// No description provided for @storeEndsInHm.
  ///
  /// In en, this message translates to:
  /// **'Ends in {hours}h {minutes}m'**
  String storeEndsInHm(Object hours, Object minutes);

  /// No description provided for @storeEndsInM.
  ///
  /// In en, this message translates to:
  /// **'Ends in {minutes}m'**
  String storeEndsInM(Object minutes);

  /// No description provided for @storeInitiatingPurchase.
  ///
  /// In en, this message translates to:
  /// **'Initiating {name} purchase...'**
  String storeInitiatingPurchase(Object name);

  /// No description provided for @storeSubNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'Subscription not available. Please try again later.'**
  String get storeSubNotAvailable;

  /// No description provided for @storePurchaseFailed.
  ///
  /// In en, this message translates to:
  /// **'Purchase failed. Please try again.'**
  String get storePurchaseFailed;

  /// No description provided for @storePurchasePending.
  ///
  /// In en, this message translates to:
  /// **'Payment pending. Your purchase will unlock once the store confirms it.'**
  String get storePurchasePending;

  /// No description provided for @storeBuyCoins.
  ///
  /// In en, this message translates to:
  /// **'Buy Snake Coins'**
  String get storeBuyCoins;

  /// No description provided for @storeEarnFreeCoins.
  ///
  /// In en, this message translates to:
  /// **'Earn Free Coins'**
  String get storeEarnFreeCoins;

  /// No description provided for @storeEarnPlay.
  ///
  /// In en, this message translates to:
  /// **'Play a Game'**
  String get storeEarnPlay;

  /// No description provided for @storeEarnPlayReward.
  ///
  /// In en, this message translates to:
  /// **'5 coins per game'**
  String get storeEarnPlayReward;

  /// No description provided for @storeEarnDaily.
  ///
  /// In en, this message translates to:
  /// **'Daily Login'**
  String get storeEarnDaily;

  /// No description provided for @storeEarnDailyReward.
  ///
  /// In en, this message translates to:
  /// **'10-50 coins daily'**
  String get storeEarnDailyReward;

  /// No description provided for @storeEarnAchievements.
  ///
  /// In en, this message translates to:
  /// **'Achievements'**
  String get storeEarnAchievements;

  /// No description provided for @storeEarnAchievementsReward.
  ///
  /// In en, this message translates to:
  /// **'25-100 coins'**
  String get storeEarnAchievementsReward;

  /// No description provided for @storeEarnTournaments.
  ///
  /// In en, this message translates to:
  /// **'Tournaments'**
  String get storeEarnTournaments;

  /// No description provided for @storeEarnTournamentsReward.
  ///
  /// In en, this message translates to:
  /// **'100+ coins'**
  String get storeEarnTournamentsReward;

  /// No description provided for @storePopularBadge.
  ///
  /// In en, this message translates to:
  /// **'POPULAR'**
  String get storePopularBadge;

  /// No description provided for @storeBuyItem.
  ///
  /// In en, this message translates to:
  /// **'Buy {name}'**
  String storeBuyItem(Object name);

  /// No description provided for @storeBuyCoinsBody.
  ///
  /// In en, this message translates to:
  /// **'Purchase {coins} for {price}?'**
  String storeBuyCoinsBody(Object coins, Object price);

  /// No description provided for @storeBuyForPrice.
  ///
  /// In en, this message translates to:
  /// **'Buy - {price}'**
  String storeBuyForPrice(Object price);

  /// No description provided for @storeInitiatingFor.
  ///
  /// In en, this message translates to:
  /// **'Initiating purchase for {name}...'**
  String storeInitiatingFor(Object name);

  /// No description provided for @storeProductNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'Product not available. Please try again later.'**
  String get storeProductNotAvailable;

  /// No description provided for @storeUnlockedWithPro.
  ///
  /// In en, this message translates to:
  /// **'Unlocked with Pro'**
  String get storeUnlockedWithPro;

  /// No description provided for @storeIncludedWithPro.
  ///
  /// In en, this message translates to:
  /// **'Included with Snake Classic Pro'**
  String get storeIncludedWithPro;

  /// No description provided for @storeProBannerThemesOwned.
  ///
  /// In en, this message translates to:
  /// **'Every theme here is yours with your subscription.'**
  String get storeProBannerThemesOwned;

  /// No description provided for @storeProBannerThemesUpsell.
  ///
  /// In en, this message translates to:
  /// **'Subscribe to Pro to unlock every theme here — no separate purchase needed.'**
  String get storeProBannerThemesUpsell;

  /// No description provided for @storeProBannerSkinsOwned.
  ///
  /// In en, this message translates to:
  /// **'Every skin here is yours with your subscription.'**
  String get storeProBannerSkinsOwned;

  /// No description provided for @storeProBannerSkinsUpsell.
  ///
  /// In en, this message translates to:
  /// **'Subscribe to Pro to unlock every skin here — no separate purchase needed.'**
  String get storeProBannerSkinsUpsell;

  /// No description provided for @storeProBannerTrailsOwned.
  ///
  /// In en, this message translates to:
  /// **'Every trail here is yours with your subscription.'**
  String get storeProBannerTrailsOwned;

  /// No description provided for @storeProBannerTrailsUpsell.
  ///
  /// In en, this message translates to:
  /// **'Subscribe to Pro to unlock every trail here — no separate purchase needed.'**
  String get storeProBannerTrailsUpsell;

  /// No description provided for @storePremiumThemes.
  ///
  /// In en, this message translates to:
  /// **'Premium themes'**
  String get storePremiumThemes;

  /// No description provided for @storeFreeThemes.
  ///
  /// In en, this message translates to:
  /// **'Free themes'**
  String get storeFreeThemes;

  /// No description provided for @storeFreeThemesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Always available — switch back any time.'**
  String get storeFreeThemesSubtitle;

  /// No description provided for @storeAllThemesBundle.
  ///
  /// In en, this message translates to:
  /// **'All Themes Bundle'**
  String get storeAllThemesBundle;

  /// No description provided for @storeAllThemesBundleSubtitle.
  ///
  /// In en, this message translates to:
  /// **'All 6 premium themes · save 33%'**
  String get storeAllThemesBundleSubtitle;

  /// One-time purchase that turns off banners and pop-up ads. Also the purchase dialog title.
  ///
  /// In en, this message translates to:
  /// **'Remove Ads'**
  String get storeRemoveAdsTitle;

  /// Under Remove Ads. 'Bonus ads' = the optional watch-to-earn reward ads, which still exist.
  ///
  /// In en, this message translates to:
  /// **'One-time · no banners or pop-up ads. Bonus ads stay optional.'**
  String get storeRemoveAdsSubtitle;

  /// No description provided for @storeRemoveAdsOwned.
  ///
  /// In en, this message translates to:
  /// **'ADS REMOVED'**
  String get storeRemoveAdsOwned;

  /// No description provided for @storePillVerifying.
  ///
  /// In en, this message translates to:
  /// **'VERIFYING'**
  String get storePillVerifying;

  /// No description provided for @storePillOwned.
  ///
  /// In en, this message translates to:
  /// **'OWNED'**
  String get storePillOwned;

  /// A price in coins, e.g. a power-up bundle price; ¢ = coins. coins is already locale-formatted.
  ///
  /// In en, this message translates to:
  /// **'{coins}¢'**
  String storeCoinPrice(String coins);

  /// No description provided for @storePillFree.
  ///
  /// In en, this message translates to:
  /// **'FREE'**
  String get storePillFree;

  /// No description provided for @storePillActive.
  ///
  /// In en, this message translates to:
  /// **'ACTIVE'**
  String get storePillActive;

  /// No description provided for @storePillApply.
  ///
  /// In en, this message translates to:
  /// **'APPLY'**
  String get storePillApply;

  /// No description provided for @storeThemeDescClassic.
  ///
  /// In en, this message translates to:
  /// **'The original look'**
  String get storeThemeDescClassic;

  /// No description provided for @storeThemeDescModern.
  ///
  /// In en, this message translates to:
  /// **'Clean and minimal'**
  String get storeThemeDescModern;

  /// No description provided for @storeThemeDescNeon.
  ///
  /// In en, this message translates to:
  /// **'Glowing neon nights'**
  String get storeThemeDescNeon;

  /// No description provided for @storeThemeDescRetro.
  ///
  /// In en, this message translates to:
  /// **'80s neon arcade'**
  String get storeThemeDescRetro;

  /// No description provided for @storeThemeDescSpace.
  ///
  /// In en, this message translates to:
  /// **'Cosmic starfield'**
  String get storeThemeDescSpace;

  /// No description provided for @storeThemeDescOcean.
  ///
  /// In en, this message translates to:
  /// **'Deep-sea blues'**
  String get storeThemeDescOcean;

  /// No description provided for @storeThemeDescCyberpunk.
  ///
  /// In en, this message translates to:
  /// **'Electric cyan & pink'**
  String get storeThemeDescCyberpunk;

  /// No description provided for @storeThemeDescForest.
  ///
  /// In en, this message translates to:
  /// **'Vivid emerald jungle'**
  String get storeThemeDescForest;

  /// No description provided for @storeThemeDescDesert.
  ///
  /// In en, this message translates to:
  /// **'Canyon + cactus teal'**
  String get storeThemeDescDesert;

  /// No description provided for @storeThemeDescCrystal.
  ///
  /// In en, this message translates to:
  /// **'Icy crystalline blue'**
  String get storeThemeDescCrystal;

  /// No description provided for @storeThemeDescMiamiNights.
  ///
  /// In en, this message translates to:
  /// **'Sunset neon and palm-tree nights'**
  String get storeThemeDescMiamiNights;

  /// Title of the one-time sheet announcing the limited Miami Nights theme (cell font, keep short)
  ///
  /// In en, this message translates to:
  /// **'NEW THEME'**
  String get promoMiamiTitle;

  /// Body of the Miami Nights announcement; date is month + day
  ///
  /// In en, this message translates to:
  /// **'The biggest game launch of the year deserves a sunset. Miami Nights is here: neon, palm trees and a pink snake. Free for everyone until {date}.'**
  String promoMiamiBody(String date);

  /// Second ask after the player taps Not now on the Miami Nights announcement; date is month + day
  ///
  /// In en, this message translates to:
  /// **'Sure? It costs nothing right now, and it\'s yours to play until {date}. After that it goes on sale.'**
  String promoMiamiSure(String date);

  /// No description provided for @promoMiamiSureYes.
  ///
  /// In en, this message translates to:
  /// **'OK, try it'**
  String get promoMiamiSureYes;

  /// No description provided for @promoMiamiSureNo.
  ///
  /// In en, this message translates to:
  /// **'No thanks'**
  String get promoMiamiSureNo;

  /// Button that applies the Miami Nights theme from the announcement
  ///
  /// In en, this message translates to:
  /// **'Try it free'**
  String get promoMiamiTry;

  /// One-time invitation sheet for the limited Sleighther winter theme. Keep the name Sleighther as is. date = month + day of its last day.
  ///
  /// In en, this message translates to:
  /// **'Snow, pine trees and string lights on the board. Sleighther is free for everyone until {date}, then it\'s gone.'**
  String promoSleightherBody(String date);

  /// Store featured-card footnote for a limited event theme; date is month + day
  ///
  /// In en, this message translates to:
  /// **'Free for everyone until {date}'**
  String storeThemeFreeUntil(String date);

  /// No description provided for @storeUnlockFor.
  ///
  /// In en, this message translates to:
  /// **'Unlock {name} for {price}?'**
  String storeUnlockFor(Object name, Object price);

  /// No description provided for @storeVerifyingPurchase.
  ///
  /// In en, this message translates to:
  /// **'Verifying {name} purchase…'**
  String storeVerifyingPurchase(Object name);

  /// No description provided for @storeThemeNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'Theme not available. Please try again later.'**
  String get storeThemeNotAvailable;

  /// No description provided for @storeItemNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'Item not available. Please try again later.'**
  String get storeItemNotAvailable;

  /// No description provided for @storeEquippedToast.
  ///
  /// In en, this message translates to:
  /// **'{name} equipped'**
  String storeEquippedToast(Object name);

  /// Confirm dialog body before buying a skin/trail/theme with coins; coins is locale-formatted
  ///
  /// In en, this message translates to:
  /// **'Unlock {name} for good for {coins} coins?'**
  String storeCoinCosmeticBody(String name, String coins);

  /// Toast after a successful coin purchase of a cosmetic
  ///
  /// In en, this message translates to:
  /// **'{name} is yours! Equipped.'**
  String storeCoinCosmeticBought(String name);

  /// Not enough coins for a coin-priced cosmetic; coins = how many are missing, locale-formatted
  ///
  /// In en, this message translates to:
  /// **'You need {coins} more coins.'**
  String storeCoinCosmeticNeedMore(String coins);

  /// The device shows enough coins but the server doesn't have them yet
  ///
  /// In en, this message translates to:
  /// **'Your latest coins are still syncing. Try again in a moment.'**
  String get storeCoinCosmeticSyncing;

  /// A coin purchase was refused because this week's sale ended between showing the price and the tap. Nothing was charged.
  ///
  /// In en, this message translates to:
  /// **'That price just changed. Check the new price and try again.'**
  String get storeCoinCosmeticPriceChanged;

  /// Coins tab section label: the weekly featured shelf of coin-priced skins and trails, the same for every player
  ///
  /// In en, this message translates to:
  /// **'This week\'s picks'**
  String get storeWeeklyPicks;

  /// Under the weekly picks label. date = when the shelf changes, a short locale-formatted month and day
  ///
  /// In en, this message translates to:
  /// **'Same picks and prices for everyone. New picks on {date}.'**
  String storeWeeklyPicksLine(String date);

  /// Small chip on a weekly pick sold below its usual coin price
  ///
  /// In en, this message translates to:
  /// **'SALE'**
  String get storeWeeklySale;

  /// Coins tab section label: every other skin and trail that can be bought with coins, cheapest first
  ///
  /// In en, this message translates to:
  /// **'More for coins'**
  String get storeCoinLadder;

  /// Goal line by the coin balance (store, game over): the player has enough coins for this cosmetic. item = its name
  ///
  /// In en, this message translates to:
  /// **'Affordable now: {item}'**
  String coinGoalAffordable(String item);

  /// Goal line by the coin balance: how many more coins the next cosmetic needs. ¢ = coins; coins is locale-formatted; item = its name
  ///
  /// In en, this message translates to:
  /// **'{coins}¢ to {item}'**
  String coinGoalMissing(String coins, String item);

  /// Coin purchase attempted offline or without a server session
  ///
  /// In en, this message translates to:
  /// **'Buying with coins needs an internet connection.'**
  String get storeCoinCosmeticNeedsConnection;

  /// Small chip on the store's price notice when the device has no internet. Uppercase where the script has case.
  ///
  /// In en, this message translates to:
  /// **'OFFLINE'**
  String get storePriceNoticeOfflineChip;

  /// Small chip on the store's price notice when prices are the built-in US dollar ones. The currency code; keep USD unless your market writes it differently.
  ///
  /// In en, this message translates to:
  /// **'USD'**
  String get storePriceNoticeUsdChip;

  /// Store notice while offline when local store prices are already shown. Calm, not an error.
  ///
  /// In en, this message translates to:
  /// **'You\'re offline. Purchases need an internet connection.'**
  String get storeOfflineNotice;

  /// Store notice while offline when the local store prices could not load, so built-in US dollar prices (marked ≈) are shown instead
  ///
  /// In en, this message translates to:
  /// **'You\'re offline, so prices are shown in US dollars and may differ from your local price. Purchases need an internet connection.'**
  String get storeOfflineUsdNotice;

  /// Store notice when online but the app/play store returned no prices, so built-in US dollar prices (marked ≈) are shown
  ///
  /// In en, this message translates to:
  /// **'Store prices didn\'t load, so prices are shown in US dollars and may differ from your local price.'**
  String get storeUsdPricesNotice;

  /// Snackbar when the player taps a real-money purchase, plan switch or restore while offline or while store prices are unavailable
  ///
  /// In en, this message translates to:
  /// **'Can\'t reach the store right now. Check your internet connection and try again.'**
  String get storePurchaseNeedsConnection;

  /// The server could not complete the coin purchase right now; no coins were taken
  ///
  /// In en, this message translates to:
  /// **'The store is busy. Nothing was charged, please try again.'**
  String get storeCoinCosmeticBusy;

  /// The server no longer sells this item for coins
  ///
  /// In en, this message translates to:
  /// **'This item can\'t be bought with coins right now.'**
  String get storeCoinCosmeticUnavailable;

  /// Daily login bonus item (day 3): one Speed Boost power-up
  ///
  /// In en, this message translates to:
  /// **'Speed Boost'**
  String get dbItemSpeedBoost;

  /// Daily login bonus item (day 5): Season (battle pass) XP doubled for 24 hours
  ///
  /// In en, this message translates to:
  /// **'2× Season XP · 24 h'**
  String get dbItemXpBoost;

  /// Daily login bonus item (day 7): a premium theme unlocked for one day
  ///
  /// In en, this message translates to:
  /// **'Premium theme · 1 day'**
  String get dbItemThemeDay;

  /// Store button under a locked skin/trail/theme: watch two rewarded ads to use it for 24 hours
  ///
  /// In en, this message translates to:
  /// **'Try 1 day · 2 ads'**
  String get storeTrialStart;

  /// Same button after the first of the two ads was watched
  ///
  /// In en, this message translates to:
  /// **'Try 1 day · 1 more ad'**
  String get storeTrialOneLeft;

  /// Toast after the first of the two trial ads
  ///
  /// In en, this message translates to:
  /// **'One more ad and it\'s yours for a day.'**
  String get storeTrialHalfToast;

  /// Toast after the second trial ad: the cosmetic is unlocked and equipped for 24 hours
  ///
  /// In en, this message translates to:
  /// **'{name} is yours for 24 hours!'**
  String storeTrialUnlockedToast(String name);

  /// Store link under a theme: opens a full-screen look at it without equipping it
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get storePreview;

  /// Small label above the theme name on the theme preview screen
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get storePreviewTitle;

  /// Theme preview tab: how a game looks in this theme
  ///
  /// In en, this message translates to:
  /// **'In game'**
  String get storePreviewInGame;

  /// Theme preview tab: how Home looks in this theme
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get storePreviewHome;

  /// Theme preview footnote: the preview does not equip or unlock anything
  ///
  /// In en, this message translates to:
  /// **'Just a look. Nothing changes until you buy or apply it.'**
  String get storePreviewNote;

  /// Store button under a cosmetic whose free trial was used in the last 7 days: days until it can be tried again, rounded up
  ///
  /// In en, this message translates to:
  /// **'Try again in {days} d'**
  String storeTrialAgainIn(int days);

  /// Store footnote on a cosmetic worn on a temporary unlock; hours left, rounded up
  ///
  /// In en, this message translates to:
  /// **'Yours for {hours} more h · buy it to keep it'**
  String storeTrialEndsIn(int hours);

  /// Season screen chip while the daily-bonus 2x XP boost runs
  ///
  /// In en, this message translates to:
  /// **'2× XP · {hours} h left'**
  String bpXpBoostActive(int hours);

  /// No description provided for @storeFreeSpeedBoostInventory.
  ///
  /// In en, this message translates to:
  /// **'🎉 Free Speed Boost added to your inventory!'**
  String get storeFreeSpeedBoostInventory;

  /// No description provided for @storeWatchAdTitle.
  ///
  /// In en, this message translates to:
  /// **'Watch an ad — free Speed Boost'**
  String get storeWatchAdTitle;

  /// No description provided for @storeWatchAdReady.
  ///
  /// In en, this message translates to:
  /// **'Adds 1 Speed Boost to your loadout'**
  String get storeWatchAdReady;

  /// No description provided for @storeWatchAdNotReady.
  ///
  /// In en, this message translates to:
  /// **'No ad available right now'**
  String get storeWatchAdNotReady;

  /// No description provided for @puSpeedBoostDesc.
  ///
  /// In en, this message translates to:
  /// **'Faster snake and 2× points for 9 seconds (no bonus points in tournaments).'**
  String get puSpeedBoostDesc;

  /// No description provided for @puInvincibilityDesc.
  ///
  /// In en, this message translates to:
  /// **'Pass through walls and yourself for 8 seconds.'**
  String get puInvincibilityDesc;

  /// No description provided for @puScoreMultiplierDesc.
  ///
  /// In en, this message translates to:
  /// **'Double points for 13 seconds.'**
  String get puScoreMultiplierDesc;

  /// No description provided for @puSlowMotionDesc.
  ///
  /// In en, this message translates to:
  /// **'Slows the game for precision (10 seconds).'**
  String get puSlowMotionDesc;

  /// No description provided for @puMagnet.
  ///
  /// In en, this message translates to:
  /// **'Magnet'**
  String get puMagnet;

  /// No description provided for @puMagnetDesc.
  ///
  /// In en, this message translates to:
  /// **'Pulls nearby food into your mouth (10 seconds).'**
  String get puMagnetDesc;

  /// No description provided for @puRewind.
  ///
  /// In en, this message translates to:
  /// **'Rewind'**
  String get puRewind;

  /// No description provided for @puRewindDesc.
  ///
  /// In en, this message translates to:
  /// **'Held until you crash, then takes you back 2 seconds. Once per run.'**
  String get puRewindDesc;

  /// No description provided for @storePowerUpsInfo.
  ///
  /// In en, this message translates to:
  /// **'Buy with coins, then arm one in the LOADOUT on the Setup screen before a run — it activates 5s into the game.'**
  String get storePowerUpsInfo;

  /// No description provided for @storePowerUps.
  ///
  /// In en, this message translates to:
  /// **'Power-Ups'**
  String get storePowerUps;

  /// No description provided for @storePowerUpBundles.
  ///
  /// In en, this message translates to:
  /// **'Power-Up Bundles'**
  String get storePowerUpBundles;

  /// No description provided for @storeBundlesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Unlock multiple power-up types at a discount.'**
  String get storeBundlesSubtitle;

  /// No description provided for @storeOwnedCountBadge.
  ///
  /// In en, this message translates to:
  /// **'x{count}'**
  String storeOwnedCountBadge(Object count);

  /// No description provided for @storeInsufficientCoins.
  ///
  /// In en, this message translates to:
  /// **'Insufficient coins!'**
  String get storeInsufficientCoins;

  /// No description provided for @storeBuyPowerUpBody.
  ///
  /// In en, this message translates to:
  /// **'Buy 1 {name} for {cost} coins?'**
  String storeBuyPowerUpBody(Object cost, Object name);

  /// No description provided for @storeBuyCostCoins.
  ///
  /// In en, this message translates to:
  /// **'Buy - {cost} coins'**
  String storeBuyCostCoins(Object cost);

  /// No description provided for @storePurchaseFailedRetry.
  ///
  /// In en, this message translates to:
  /// **'Purchase failed. Try again.'**
  String get storePurchaseFailedRetry;

  /// No description provided for @storeAddedToLoadout.
  ///
  /// In en, this message translates to:
  /// **'{name} added to your loadout!'**
  String storeAddedToLoadout(Object name);

  /// No description provided for @storeCoinsAmount.
  ///
  /// In en, this message translates to:
  /// **'{count} coins'**
  String storeCoinsAmount(Object count);

  /// No description provided for @storeBuyUpper.
  ///
  /// In en, this message translates to:
  /// **'BUY'**
  String get storeBuyUpper;

  /// No description provided for @storeNeedCoins.
  ///
  /// In en, this message translates to:
  /// **'NEED COINS'**
  String get storeNeedCoins;

  /// No description provided for @storeBundleUnlocked.
  ///
  /// In en, this message translates to:
  /// **'{name} unlocked!'**
  String storeBundleUnlocked(Object name);

  /// No description provided for @modeClassic.
  ///
  /// In en, this message translates to:
  /// **'Classic'**
  String get modeClassic;

  /// No description provided for @modeZen.
  ///
  /// In en, this message translates to:
  /// **'Zen Mode'**
  String get modeZen;

  /// No description provided for @modeSpeedChallenge.
  ///
  /// In en, this message translates to:
  /// **'Speed Challenge'**
  String get modeSpeedChallenge;

  /// No description provided for @modeMultiFood.
  ///
  /// In en, this message translates to:
  /// **'Multi-Food'**
  String get modeMultiFood;

  /// No description provided for @modeSurvival.
  ///
  /// In en, this message translates to:
  /// **'Survival'**
  String get modeSurvival;

  /// No description provided for @modeTimeAttack.
  ///
  /// In en, this message translates to:
  /// **'Time Attack'**
  String get modeTimeAttack;

  /// No description provided for @modePowerUpMadness.
  ///
  /// In en, this message translates to:
  /// **'Power-Up Madness'**
  String get modePowerUpMadness;

  /// No description provided for @modePerfectGame.
  ///
  /// In en, this message translates to:
  /// **'Perfect Game'**
  String get modePerfectGame;

  /// No description provided for @modeClassicDesc.
  ///
  /// In en, this message translates to:
  /// **'The classic Snake game with walls'**
  String get modeClassicDesc;

  /// No description provided for @modeZenDesc.
  ///
  /// In en, this message translates to:
  /// **'No walls - snake wraps around the screen'**
  String get modeZenDesc;

  /// No description provided for @modeSpeedChallengeDesc.
  ///
  /// In en, this message translates to:
  /// **'Speed increases rapidly for maximum challenge'**
  String get modeSpeedChallengeDesc;

  /// No description provided for @modeMultiFoodDesc.
  ///
  /// In en, this message translates to:
  /// **'Multiple food items appear at once'**
  String get modeMultiFoodDesc;

  /// No description provided for @modeSurvivalDesc.
  ///
  /// In en, this message translates to:
  /// **'Survive as long as possible with limited lives'**
  String get modeSurvivalDesc;

  /// No description provided for @modeTimeAttackDesc.
  ///
  /// In en, this message translates to:
  /// **'Score as much as possible in limited time'**
  String get modeTimeAttackDesc;

  /// No description provided for @modePowerUpMadnessDesc.
  ///
  /// In en, this message translates to:
  /// **'Power-ups spawn far more often — embrace the chaos'**
  String get modePowerUpMadnessDesc;

  /// No description provided for @modePerfectGameDesc.
  ///
  /// In en, this message translates to:
  /// **'Never cross your own trail. One step on a visited cell ends the run.'**
  String get modePerfectGameDesc;

  /// No description provided for @diffEasy.
  ///
  /// In en, this message translates to:
  /// **'Easy'**
  String get diffEasy;

  /// No description provided for @diffNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get diffNormal;

  /// No description provided for @diffHard.
  ///
  /// In en, this message translates to:
  /// **'Hard'**
  String get diffHard;

  /// No description provided for @diffEasyDesc.
  ///
  /// In en, this message translates to:
  /// **'A slower snake to start. Scores stay off the leaderboards.'**
  String get diffEasyDesc;

  /// No description provided for @diffNormalDesc.
  ///
  /// In en, this message translates to:
  /// **'The original Snake Classic pace.'**
  String get diffNormalDesc;

  /// No description provided for @diffHardDesc.
  ///
  /// In en, this message translates to:
  /// **'Starts fast and only gets faster.'**
  String get diffHardDesc;

  /// No description provided for @themeClassic.
  ///
  /// In en, this message translates to:
  /// **'Classic'**
  String get themeClassic;

  /// No description provided for @themeModern.
  ///
  /// In en, this message translates to:
  /// **'Modern'**
  String get themeModern;

  /// No description provided for @themeNeon.
  ///
  /// In en, this message translates to:
  /// **'Neon'**
  String get themeNeon;

  /// No description provided for @themeRetro.
  ///
  /// In en, this message translates to:
  /// **'Retro'**
  String get themeRetro;

  /// No description provided for @themeSpace.
  ///
  /// In en, this message translates to:
  /// **'Space'**
  String get themeSpace;

  /// No description provided for @themeOcean.
  ///
  /// In en, this message translates to:
  /// **'Ocean'**
  String get themeOcean;

  /// No description provided for @themeCyberpunk.
  ///
  /// In en, this message translates to:
  /// **'Cyberpunk'**
  String get themeCyberpunk;

  /// No description provided for @themeForest.
  ///
  /// In en, this message translates to:
  /// **'Forest'**
  String get themeForest;

  /// No description provided for @themeDesert.
  ///
  /// In en, this message translates to:
  /// **'Desert'**
  String get themeDesert;

  /// No description provided for @themeCrystal.
  ///
  /// In en, this message translates to:
  /// **'Crystal'**
  String get themeCrystal;

  /// No description provided for @themeMiamiNights.
  ///
  /// In en, this message translates to:
  /// **'Miami Nights'**
  String get themeMiamiNights;

  /// Name of the limited winter theme. A pun on sleigh + slither: keep it as "Sleighther" in every language, never translate it.
  ///
  /// In en, this message translates to:
  /// **'Sleighther'**
  String get themeSleighther;

  /// One-line description of the limited Sleighther winter theme on its store card
  ///
  /// In en, this message translates to:
  /// **'Limited winter theme: falling snow and string lights'**
  String get storeThemeDescSleighther;

  /// Title of the local notification on the Sleighther theme's launch day. Keep the name Sleighther as is.
  ///
  /// In en, this message translates to:
  /// **'Sleighther is here ❄️'**
  String get sleightherNotifTitle;

  /// Body of the Sleighther launch-day notification; date is month + day of its last free day
  ///
  /// In en, this message translates to:
  /// **'A free winter theme, only until {date}. Tap to try it.'**
  String sleightherNotifBody(String date);

  /// No description provided for @dpadLeft.
  ///
  /// In en, this message translates to:
  /// **'Left'**
  String get dpadLeft;

  /// No description provided for @dpadCenter.
  ///
  /// In en, this message translates to:
  /// **'Center'**
  String get dpadCenter;

  /// No description provided for @dpadRight.
  ///
  /// In en, this message translates to:
  /// **'Right'**
  String get dpadRight;

  /// No description provided for @mpModeClassicBattle.
  ///
  /// In en, this message translates to:
  /// **'Classic Battle'**
  String get mpModeClassicBattle;

  /// No description provided for @mpModeSpeedRun.
  ///
  /// In en, this message translates to:
  /// **'Speed Run'**
  String get mpModeSpeedRun;

  /// No description provided for @mpModeSurvivalMode.
  ///
  /// In en, this message translates to:
  /// **'Survival Mode'**
  String get mpModeSurvivalMode;

  /// No description provided for @mpModePowerUpMadnessName.
  ///
  /// In en, this message translates to:
  /// **'Power-up Madness'**
  String get mpModePowerUpMadnessName;

  /// No description provided for @commonClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get commonClose;

  /// No description provided for @commonRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get commonRetry;

  /// No description provided for @pfSigningOut.
  ///
  /// In en, this message translates to:
  /// **'Signing out...'**
  String get pfSigningOut;

  /// No description provided for @pfStatistics.
  ///
  /// In en, this message translates to:
  /// **'Statistics'**
  String get pfStatistics;

  /// No description provided for @pfReplays.
  ///
  /// In en, this message translates to:
  /// **'Replays'**
  String get pfReplays;

  /// No description provided for @pfLoadingStats.
  ///
  /// In en, this message translates to:
  /// **'Loading stats...'**
  String get pfLoadingStats;

  /// No description provided for @pfPowerUps.
  ///
  /// In en, this message translates to:
  /// **'Power-ups'**
  String get pfPowerUps;

  /// No description provided for @pfUpgradeTitle.
  ///
  /// In en, this message translates to:
  /// **'Upgrade to Google Account'**
  String get pfUpgradeTitle;

  /// No description provided for @pfUpgradeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Save your progress and sync across devices'**
  String get pfUpgradeSubtitle;

  /// No description provided for @pfBenefitSync.
  ///
  /// In en, this message translates to:
  /// **'Sync Progress'**
  String get pfBenefitSync;

  /// No description provided for @pfBenefitSyncSub.
  ///
  /// In en, this message translates to:
  /// **'across devices'**
  String get pfBenefitSyncSub;

  /// No description provided for @pfBenefitLeaderboards.
  ///
  /// In en, this message translates to:
  /// **'Global Leaderboards'**
  String get pfBenefitLeaderboards;

  /// No description provided for @pfBenefitLeaderboardsSub.
  ///
  /// In en, this message translates to:
  /// **'compete worldwide'**
  String get pfBenefitLeaderboardsSub;

  /// No description provided for @pfBenefitSocial.
  ///
  /// In en, this message translates to:
  /// **'Friends & Social'**
  String get pfBenefitSocial;

  /// No description provided for @pfBenefitSocialSub.
  ///
  /// In en, this message translates to:
  /// **'connect with others'**
  String get pfBenefitSocialSub;

  /// No description provided for @pfSignInGoogle.
  ///
  /// In en, this message translates to:
  /// **'Sign in with Google'**
  String get pfSignInGoogle;

  /// No description provided for @pfSignInApple.
  ///
  /// In en, this message translates to:
  /// **'Sign in with Apple'**
  String get pfSignInApple;

  /// No description provided for @pfReplaysSaved.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} replay saved} other{{count} replays saved}}'**
  String pfReplaysSaved(num count);

  /// No description provided for @pfAccountManagement.
  ///
  /// In en, this message translates to:
  /// **'Account Management'**
  String get pfAccountManagement;

  /// No description provided for @pfSignOut.
  ///
  /// In en, this message translates to:
  /// **'Sign Out'**
  String get pfSignOut;

  /// No description provided for @pfDeleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete Account'**
  String get pfDeleteAccount;

  /// Profile: section label above Delete Account, kept apart from Sign Out
  ///
  /// In en, this message translates to:
  /// **'DANGER ZONE'**
  String get pfDangerZone;

  /// No description provided for @pfDangerZoneNote.
  ///
  /// In en, this message translates to:
  /// **'Permanently deletes your account and progress. This can\'t be undone.'**
  String get pfDangerZoneNote;

  /// No description provided for @pfAppleUpgradeSuccess.
  ///
  /// In en, this message translates to:
  /// **'Successfully upgraded to Apple account! 🎉'**
  String get pfAppleUpgradeSuccess;

  /// No description provided for @pfAppleIdInUse.
  ///
  /// In en, this message translates to:
  /// **'That Apple ID already has an account. Sign out, then sign in with Apple instead.'**
  String get pfAppleIdInUse;

  /// No description provided for @pfUpgradeFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to upgrade account. Please try again.'**
  String get pfUpgradeFailed;

  /// No description provided for @pfUpgradeError.
  ///
  /// In en, this message translates to:
  /// **'An error occurred during account upgrade.'**
  String get pfUpgradeError;

  /// No description provided for @pfGoogleUpgradeSuccess.
  ///
  /// In en, this message translates to:
  /// **'Successfully upgraded to Google account! 🎉'**
  String get pfGoogleUpgradeSuccess;

  /// No description provided for @pfDeleteAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Account?'**
  String get pfDeleteAccountTitle;

  /// No description provided for @pfDeleteAccountBody.
  ///
  /// In en, this message translates to:
  /// **'This permanently deletes your account and everything attached to it:\n\n• High scores and statistics\n• Coins and purchased items\n• Themes, skins, trails and power-ups\n• Battle pass and challenge progress\n• Leaderboard entries and friends\n\nThis cannot be undone. Active subscriptions must be cancelled separately in your {storeName} settings.'**
  String pfDeleteAccountBody(Object storeName);

  /// No description provided for @pfAppStore.
  ///
  /// In en, this message translates to:
  /// **'App Store'**
  String get pfAppStore;

  /// No description provided for @pfDeviceAppStore.
  ///
  /// In en, this message translates to:
  /// **'device\'s app store'**
  String get pfDeviceAppStore;

  /// No description provided for @pfAccountDeleted.
  ///
  /// In en, this message translates to:
  /// **'Your account has been permanently deleted.'**
  String get pfAccountDeleted;

  /// No description provided for @pfDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not delete your account. Check your connection and try again.'**
  String get pfDeleteFailed;

  /// No description provided for @pfDeleteForever.
  ///
  /// In en, this message translates to:
  /// **'Delete Forever'**
  String get pfDeleteForever;

  /// No description provided for @pfSignOutBody.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to sign out?\n\nYour progress will be saved if you\'re signed in with Google.'**
  String get pfSignOutBody;

  /// No description provided for @pfSignedOut.
  ///
  /// In en, this message translates to:
  /// **'Signed out successfully 👋'**
  String get pfSignedOut;

  /// No description provided for @stLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading Statistics...'**
  String get stLoading;

  /// No description provided for @stPerformanceOverview.
  ///
  /// In en, this message translates to:
  /// **'Performance Overview'**
  String get stPerformanceOverview;

  /// No description provided for @stTotalGames.
  ///
  /// In en, this message translates to:
  /// **'Total Games'**
  String get stTotalGames;

  /// No description provided for @stWinStreak.
  ///
  /// In en, this message translates to:
  /// **'Win Streak'**
  String get stWinStreak;

  /// No description provided for @stGameActivity.
  ///
  /// In en, this message translates to:
  /// **'Game Activity'**
  String get stGameActivity;

  /// No description provided for @stLongestGame.
  ///
  /// In en, this message translates to:
  /// **'Longest Game'**
  String get stLongestGame;

  /// No description provided for @stHighestLevel.
  ///
  /// In en, this message translates to:
  /// **'Highest Level'**
  String get stHighestLevel;

  /// No description provided for @stPerfectGames.
  ///
  /// In en, this message translates to:
  /// **'Perfect Games'**
  String get stPerfectGames;

  /// No description provided for @stFoodPowerUps.
  ///
  /// In en, this message translates to:
  /// **'Food & Power-ups'**
  String get stFoodPowerUps;

  /// No description provided for @stPowerUpsUsed.
  ///
  /// In en, this message translates to:
  /// **'Power-ups Used'**
  String get stPowerUpsUsed;

  /// No description provided for @stFavoriteFood.
  ///
  /// In en, this message translates to:
  /// **'Favorite Food'**
  String get stFavoriteFood;

  /// No description provided for @stFavoritePowerUp.
  ///
  /// In en, this message translates to:
  /// **'Favorite Power-up'**
  String get stFavoritePowerUp;

  /// No description provided for @stPerformanceTrends.
  ///
  /// In en, this message translates to:
  /// **'Performance Trends'**
  String get stPerformanceTrends;

  /// No description provided for @stOverallTrend.
  ///
  /// In en, this message translates to:
  /// **'Overall Trend'**
  String get stOverallTrend;

  /// No description provided for @stRecentAverage.
  ///
  /// In en, this message translates to:
  /// **'Recent Average'**
  String get stRecentAverage;

  /// No description provided for @stBestRecent.
  ///
  /// In en, this message translates to:
  /// **'Best Recent'**
  String get stBestRecent;

  /// No description provided for @stConsistency.
  ///
  /// In en, this message translates to:
  /// **'Consistency'**
  String get stConsistency;

  /// No description provided for @stPlayPatterns.
  ///
  /// In en, this message translates to:
  /// **'Play Patterns (Last 7 Days)'**
  String get stPlayPatterns;

  /// No description provided for @stWeeklyTime.
  ///
  /// In en, this message translates to:
  /// **'Weekly Time'**
  String get stWeeklyTime;

  /// No description provided for @stMostActiveDay.
  ///
  /// In en, this message translates to:
  /// **'Most Active Day'**
  String get stMostActiveDay;

  /// No description provided for @stDailyActivity.
  ///
  /// In en, this message translates to:
  /// **'Daily Activity'**
  String get stDailyActivity;

  /// No description provided for @stAchievementProgress.
  ///
  /// In en, this message translates to:
  /// **'Achievement Progress'**
  String get stAchievementProgress;

  /// No description provided for @stResetStatistics.
  ///
  /// In en, this message translates to:
  /// **'RESET STATISTICS'**
  String get stResetStatistics;

  /// No description provided for @stResetTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset Statistics?'**
  String get stResetTitle;

  /// No description provided for @stResetBody.
  ///
  /// In en, this message translates to:
  /// **'This will permanently delete all your game statistics. This action cannot be undone.'**
  String get stResetBody;

  /// No description provided for @stReset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get stReset;

  /// No description provided for @stNA.
  ///
  /// In en, this message translates to:
  /// **'N/A'**
  String get stNA;

  /// No description provided for @stExcellent.
  ///
  /// In en, this message translates to:
  /// **'Excellent'**
  String get stExcellent;

  /// No description provided for @stGood.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get stGood;

  /// No description provided for @stFair.
  ///
  /// In en, this message translates to:
  /// **'Fair'**
  String get stFair;

  /// No description provided for @stPoor.
  ///
  /// In en, this message translates to:
  /// **'Poor'**
  String get stPoor;

  /// No description provided for @stNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get stNone;

  /// No description provided for @stProgressLastGames.
  ///
  /// In en, this message translates to:
  /// **'Progress (Last {count, plural, one{{count} Game} other{{count} Games}})'**
  String stProgressLastGames(num count);

  /// No description provided for @stPercentComplete.
  ///
  /// In en, this message translates to:
  /// **'{percent} Complete'**
  String stPercentComplete(Object percent);

  /// No description provided for @stInsights.
  ///
  /// In en, this message translates to:
  /// **'Performance Insights'**
  String get stInsights;

  /// No description provided for @stInsightPlayMore.
  ///
  /// In en, this message translates to:
  /// **'Play more games to get performance insights!'**
  String get stInsightPlayMore;

  /// No description provided for @stInsightImproving.
  ///
  /// In en, this message translates to:
  /// **'Great job! Your performance is on an upward trend.'**
  String get stInsightImproving;

  /// No description provided for @stInsightAboveAverage.
  ///
  /// In en, this message translates to:
  /// **'Your recent games are significantly above your average.'**
  String get stInsightAboveAverage;

  /// No description provided for @stInsightDeclined.
  ///
  /// In en, this message translates to:
  /// **'Your performance has declined recently. Consider practicing more.'**
  String get stInsightDeclined;

  /// No description provided for @stInsightPractice.
  ///
  /// In en, this message translates to:
  /// **'Try focusing on avoiding collisions and planning your moves ahead.'**
  String get stInsightPractice;

  /// No description provided for @stInsightStable.
  ///
  /// In en, this message translates to:
  /// **'Your performance is stable. Challenge yourself to improve!'**
  String get stInsightStable;

  /// No description provided for @stInsightPotential.
  ///
  /// In en, this message translates to:
  /// **'You have potential for high scores - work on consistency.'**
  String get stInsightPotential;

  /// No description provided for @stInsightSolid.
  ///
  /// In en, this message translates to:
  /// **'You\'re maintaining solid performance across recent games.'**
  String get stInsightSolid;

  /// No description provided for @frTitle.
  ///
  /// In en, this message translates to:
  /// **'Friends'**
  String get frTitle;

  /// No description provided for @frBlockedUsers.
  ///
  /// In en, this message translates to:
  /// **'Blocked users'**
  String get frBlockedUsers;

  /// No description provided for @frSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search by name or email...'**
  String get frSearchHint;

  /// No description provided for @frSearching.
  ///
  /// In en, this message translates to:
  /// **'Searching...'**
  String get frSearching;

  /// No description provided for @frSearchTitle.
  ///
  /// In en, this message translates to:
  /// **'Search for Friends'**
  String get frSearchTitle;

  /// No description provided for @frSearchSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter a name or email to find friends'**
  String get frSearchSubtitle;

  /// No description provided for @frNoUsersFound.
  ///
  /// In en, this message translates to:
  /// **'No Users Found'**
  String get frNoUsersFound;

  /// No description provided for @frNoUsersFoundSub.
  ///
  /// In en, this message translates to:
  /// **'Try searching with a different name or email'**
  String get frNoUsersFoundSub;

  /// No description provided for @frRequests.
  ///
  /// In en, this message translates to:
  /// **'Requests'**
  String get frRequests;

  /// No description provided for @frSearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get frSearch;

  /// No description provided for @frNoCacheYet.
  ///
  /// In en, this message translates to:
  /// **'No cache yet'**
  String get frNoCacheYet;

  /// No description provided for @frUpdatedAgo.
  ///
  /// In en, this message translates to:
  /// **'Updated {ago}'**
  String frUpdatedAgo(Object ago);

  /// No description provided for @frRefreshFailed.
  ///
  /// In en, this message translates to:
  /// **'{base} · refresh failed, tap to retry'**
  String frRefreshFailed(Object base);

  /// No description provided for @frJustNow.
  ///
  /// In en, this message translates to:
  /// **'just now'**
  String get frJustNow;

  /// No description provided for @frSecondsAgo.
  ///
  /// In en, this message translates to:
  /// **'{count}s ago'**
  String frSecondsAgo(Object count);

  /// No description provided for @frMinutesAgo.
  ///
  /// In en, this message translates to:
  /// **'{count}m ago'**
  String frMinutesAgo(Object count);

  /// No description provided for @frHoursAgo.
  ///
  /// In en, this message translates to:
  /// **'{count}h ago'**
  String frHoursAgo(Object count);

  /// No description provided for @frDaysAgo.
  ///
  /// In en, this message translates to:
  /// **'{count}d ago'**
  String frDaysAgo(Object count);

  /// No description provided for @frLoadingFriends.
  ///
  /// In en, this message translates to:
  /// **'Loading friends...'**
  String get frLoadingFriends;

  /// No description provided for @frNoFriendsYet.
  ///
  /// In en, this message translates to:
  /// **'No Friends Yet'**
  String get frNoFriendsYet;

  /// No description provided for @frNoFriendsSub.
  ///
  /// In en, this message translates to:
  /// **'Search for users to add as friends!'**
  String get frNoFriendsSub;

  /// No description provided for @frNoRequests.
  ///
  /// In en, this message translates to:
  /// **'No Friend Requests'**
  String get frNoRequests;

  /// No description provided for @frNoRequestsSub.
  ///
  /// In en, this message translates to:
  /// **'Friend requests will appear here'**
  String get frNoRequestsSub;

  /// No description provided for @frChallengeMenu.
  ///
  /// In en, this message translates to:
  /// **'Challenge to a Match'**
  String get frChallengeMenu;

  /// No description provided for @frViewProfile.
  ///
  /// In en, this message translates to:
  /// **'View Profile'**
  String get frViewProfile;

  /// No description provided for @frRemoveFriend.
  ///
  /// In en, this message translates to:
  /// **'Remove Friend'**
  String get frRemoveFriend;

  /// No description provided for @frBlockUser.
  ///
  /// In en, this message translates to:
  /// **'Block User'**
  String get frBlockUser;

  /// No description provided for @frReceivedHeader.
  ///
  /// In en, this message translates to:
  /// **'Received ({count})'**
  String frReceivedHeader(Object count);

  /// No description provided for @frSentHeader.
  ///
  /// In en, this message translates to:
  /// **'Sent ({count})'**
  String frSentHeader(Object count);

  /// No description provided for @frGamesCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} game} other{{count} games}}'**
  String frGamesCount(num count);

  /// No description provided for @frSentDate.
  ///
  /// In en, this message translates to:
  /// **'Sent {date}'**
  String frSentDate(Object date);

  /// No description provided for @frPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get frPending;

  /// No description provided for @frCancelRequest.
  ///
  /// In en, this message translates to:
  /// **'Cancel request'**
  String get frCancelRequest;

  /// No description provided for @frReject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get frReject;

  /// No description provided for @frAccept.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get frAccept;

  /// No description provided for @frAlreadyFriends.
  ///
  /// In en, this message translates to:
  /// **'✓ Friends'**
  String get frAlreadyFriends;

  /// No description provided for @frAddFriend.
  ///
  /// In en, this message translates to:
  /// **'Add Friend'**
  String get frAddFriend;

  /// No description provided for @frSendRequestFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not send the friend request — check your connection and try again'**
  String get frSendRequestFailed;

  /// No description provided for @frAcceptFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not accept the request — check your connection and try again'**
  String get frAcceptFailed;

  /// No description provided for @frRejectFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not reject the request — check your connection and try again'**
  String get frRejectFailed;

  /// No description provided for @frCancelFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not cancel the request — check your connection and try again'**
  String get frCancelFailed;

  /// No description provided for @frBlockFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not block this user — check your connection and try again'**
  String get frBlockFailed;

  /// No description provided for @frSignInSocial.
  ///
  /// In en, this message translates to:
  /// **'Sign in to add friends and use social features'**
  String get frSignInSocial;

  /// No description provided for @frRequestSent.
  ///
  /// In en, this message translates to:
  /// **'Friend request sent!'**
  String get frRequestSent;

  /// No description provided for @frRequestAccepted.
  ///
  /// In en, this message translates to:
  /// **'Friend request accepted!'**
  String get frRequestAccepted;

  /// No description provided for @frRequestRejected.
  ///
  /// In en, this message translates to:
  /// **'Friend request rejected'**
  String get frRequestRejected;

  /// No description provided for @frRequestCancelled.
  ///
  /// In en, this message translates to:
  /// **'Friend request cancelled'**
  String get frRequestCancelled;

  /// No description provided for @frChallengeSent.
  ///
  /// In en, this message translates to:
  /// **'🎮 Challenge sent to {name}!'**
  String frChallengeSent(Object name);

  /// No description provided for @frChallengeFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not send the challenge — try again'**
  String get frChallengeFailed;

  /// No description provided for @frBlocked.
  ///
  /// In en, this message translates to:
  /// **'{name} blocked'**
  String frBlocked(Object name);

  /// No description provided for @frUnblocked.
  ///
  /// In en, this message translates to:
  /// **'{name} unblocked'**
  String frUnblocked(Object name);

  /// No description provided for @frUnblockFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not unblock — try again'**
  String get frUnblockFailed;

  /// No description provided for @frRemoved.
  ///
  /// In en, this message translates to:
  /// **'{name} removed from friends'**
  String frRemoved(Object name);

  /// No description provided for @frBlockTitle.
  ///
  /// In en, this message translates to:
  /// **'Block {name}?'**
  String frBlockTitle(Object name);

  /// No description provided for @frBlockBody.
  ///
  /// In en, this message translates to:
  /// **'They will be removed from your friends and unable to send you friend requests or match challenges. They will not be notified.'**
  String get frBlockBody;

  /// No description provided for @frBlock.
  ///
  /// In en, this message translates to:
  /// **'Block'**
  String get frBlock;

  /// No description provided for @frNoBlocked.
  ///
  /// In en, this message translates to:
  /// **'You have not blocked anyone.'**
  String get frNoBlocked;

  /// No description provided for @frUnblock.
  ///
  /// In en, this message translates to:
  /// **'Unblock'**
  String get frUnblock;

  /// No description provided for @frHighScoreLine.
  ///
  /// In en, this message translates to:
  /// **'High Score: {score}'**
  String frHighScoreLine(Object score);

  /// No description provided for @frTotalGamesLine.
  ///
  /// In en, this message translates to:
  /// **'Total Games: {count}'**
  String frTotalGamesLine(Object count);

  /// No description provided for @frLevelLine.
  ///
  /// In en, this message translates to:
  /// **'Level: {level}'**
  String frLevelLine(Object level);

  /// No description provided for @frStatusLine.
  ///
  /// In en, this message translates to:
  /// **'Status: \"{status}\"'**
  String frStatusLine(Object status);

  /// No description provided for @frRemoveBody.
  ///
  /// In en, this message translates to:
  /// **'Remove {name} from your friends list?'**
  String frRemoveBody(Object name);

  /// No description provided for @frRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get frRemove;

  /// No description provided for @frLeaderboardSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Compete with your friends'**
  String get frLeaderboardSubtitle;

  /// No description provided for @frLoadingLeaderboard.
  ///
  /// In en, this message translates to:
  /// **'Loading leaderboard...'**
  String get frLoadingLeaderboard;

  /// No description provided for @frRankBadge.
  ///
  /// In en, this message translates to:
  /// **'#{rank}'**
  String frRankBadge(Object rank);

  /// No description provided for @frLeaderboardEmptySub.
  ///
  /// In en, this message translates to:
  /// **'Add friends to see your private leaderboard!'**
  String get frLeaderboardEmptySub;

  /// No description provided for @frAddFriends.
  ///
  /// In en, this message translates to:
  /// **'Add Friends'**
  String get frAddFriends;

  /// No description provided for @tnTitle.
  ///
  /// In en, this message translates to:
  /// **'Tournaments'**
  String get tnTitle;

  /// No description provided for @tnActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get tnActive;

  /// No description provided for @tnHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get tnHistory;

  /// No description provided for @tnMyStats.
  ///
  /// In en, this message translates to:
  /// **'My Stats'**
  String get tnMyStats;

  /// No description provided for @tnLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading tournaments...'**
  String get tnLoading;

  /// No description provided for @tnNoActive.
  ///
  /// In en, this message translates to:
  /// **'No Active Tournaments'**
  String get tnNoActive;

  /// No description provided for @tnNoActiveSub.
  ///
  /// In en, this message translates to:
  /// **'Check back later for new tournaments!'**
  String get tnNoActiveSub;

  /// No description provided for @tnNoHistory.
  ///
  /// In en, this message translates to:
  /// **'No Tournament History'**
  String get tnNoHistory;

  /// No description provided for @tnNoHistorySub.
  ///
  /// In en, this message translates to:
  /// **'Participate in tournaments to see your history!'**
  String get tnNoHistorySub;

  /// No description provided for @tnNoStats.
  ///
  /// In en, this message translates to:
  /// **'No Tournament Stats'**
  String get tnNoStats;

  /// No description provided for @tnNoStatsSub.
  ///
  /// In en, this message translates to:
  /// **'Join tournaments to track your progress!'**
  String get tnNoStatsSub;

  /// No description provided for @tnPlayersCount.
  ///
  /// In en, this message translates to:
  /// **'{current}/{max} players'**
  String tnPlayersCount(Object current, Object max);

  /// No description provided for @tnJoined.
  ///
  /// In en, this message translates to:
  /// **'Joined'**
  String get tnJoined;

  /// No description provided for @tnBestScoreChip.
  ///
  /// In en, this message translates to:
  /// **'Best: {score}'**
  String tnBestScoreChip(Object score);

  /// No description provided for @tnRankReward.
  ///
  /// In en, this message translates to:
  /// **'Rank #{rank} - {reward}'**
  String tnRankReward(Object rank, Object reward);

  /// No description provided for @tnRewardsAvailable.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} reward available} other{{count} rewards available}}'**
  String tnRewardsAvailable(num count);

  /// No description provided for @tnViewDetails.
  ///
  /// In en, this message translates to:
  /// **'View Details →'**
  String get tnViewDetails;

  /// No description provided for @tnOverviewCard.
  ///
  /// In en, this message translates to:
  /// **'Tournament Overview'**
  String get tnOverviewCard;

  /// No description provided for @tnWins.
  ///
  /// In en, this message translates to:
  /// **'Wins'**
  String get tnWins;

  /// No description provided for @tnTopThree.
  ///
  /// In en, this message translates to:
  /// **'Top 3 Finishes'**
  String get tnTopThree;

  /// No description provided for @tnBestScore.
  ///
  /// In en, this message translates to:
  /// **'Best Score'**
  String get tnBestScore;

  /// No description provided for @tnDetailedStats.
  ///
  /// In en, this message translates to:
  /// **'Detailed Statistics'**
  String get tnDetailedStats;

  /// No description provided for @tnTotalAttempts.
  ///
  /// In en, this message translates to:
  /// **'Total Attempts'**
  String get tnTotalAttempts;

  /// No description provided for @tnWinRate.
  ///
  /// In en, this message translates to:
  /// **'Win Rate'**
  String get tnWinRate;

  /// No description provided for @tnPercentValue.
  ///
  /// In en, this message translates to:
  /// **'{value}%'**
  String tnPercentValue(Object value);

  /// No description provided for @tnAvgPerformance.
  ///
  /// In en, this message translates to:
  /// **'Average Performance'**
  String get tnAvgPerformance;

  /// No description provided for @tnTopPercent.
  ///
  /// In en, this message translates to:
  /// **'Top {percent}%'**
  String tnTopPercent(Object percent);

  /// No description provided for @tnNotFound.
  ///
  /// In en, this message translates to:
  /// **'Tournament not found'**
  String get tnNotFound;

  /// No description provided for @tnLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load tournament'**
  String get tnLoadFailed;

  /// No description provided for @tnLoadingTournament.
  ///
  /// In en, this message translates to:
  /// **'Loading tournament...'**
  String get tnLoadingTournament;

  /// No description provided for @tnGoBack.
  ///
  /// In en, this message translates to:
  /// **'Go Back'**
  String get tnGoBack;

  /// No description provided for @tnParticipating.
  ///
  /// In en, this message translates to:
  /// **'You\'re participating!'**
  String get tnParticipating;

  /// No description provided for @tnBestAttempts.
  ///
  /// In en, this message translates to:
  /// **'Best Score: {score} • Attempts: {count}'**
  String tnBestAttempts(Object count, Object score);

  /// No description provided for @tnRankChip.
  ///
  /// In en, this message translates to:
  /// **'Rank #{rank}'**
  String tnRankChip(Object rank);

  /// No description provided for @tnOverview.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get tnOverview;

  /// No description provided for @tnLeaderboard.
  ///
  /// In en, this message translates to:
  /// **'Leaderboard'**
  String get tnLeaderboard;

  /// No description provided for @tnRules.
  ///
  /// In en, this message translates to:
  /// **'Rules'**
  String get tnRules;

  /// No description provided for @tnLeaderboardFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load the leaderboard'**
  String get tnLeaderboardFailed;

  /// No description provided for @tnCheckConnection.
  ///
  /// In en, this message translates to:
  /// **'Check your connection and try again.'**
  String get tnCheckConnection;

  /// No description provided for @tnNoParticipants.
  ///
  /// In en, this message translates to:
  /// **'No participants yet'**
  String get tnNoParticipants;

  /// No description provided for @tnBeFirst.
  ///
  /// In en, this message translates to:
  /// **'Be the first to join!'**
  String get tnBeFirst;

  /// No description provided for @tnDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get tnDescription;

  /// No description provided for @tnRewards.
  ///
  /// In en, this message translates to:
  /// **'Rewards'**
  String get tnRewards;

  /// No description provided for @tnAttemptsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} attempt} other{{count} attempts}}'**
  String tnAttemptsCount(num count);

  /// No description provided for @tnRulesHeader.
  ///
  /// In en, this message translates to:
  /// **'Tournament Rules'**
  String get tnRulesHeader;

  /// No description provided for @tnScoringSystem.
  ///
  /// In en, this message translates to:
  /// **'Scoring System'**
  String get tnScoringSystem;

  /// No description provided for @tnScoringBody.
  ///
  /// In en, this message translates to:
  /// **'Your highest score during the tournament period will count towards the final ranking. You can play multiple times to improve your score.'**
  String get tnScoringBody;

  /// No description provided for @tnJoining.
  ///
  /// In en, this message translates to:
  /// **'JOINING…'**
  String get tnJoining;

  /// No description provided for @tnJoin.
  ///
  /// In en, this message translates to:
  /// **'JOIN TOURNAMENT'**
  String get tnJoin;

  /// No description provided for @tnPlayNow.
  ///
  /// In en, this message translates to:
  /// **'PLAY NOW'**
  String get tnPlayNow;

  /// No description provided for @tnProUnlimited.
  ///
  /// In en, this message translates to:
  /// **'Pro · Unlimited entries'**
  String get tnProUnlimited;

  /// No description provided for @tnEntriesRemaining.
  ///
  /// In en, this message translates to:
  /// **'Entries remaining: {count}'**
  String tnEntriesRemaining(Object count);

  /// No description provided for @tnNoEntries.
  ///
  /// In en, this message translates to:
  /// **'No entries — tap JOIN to buy'**
  String get tnNoEntries;

  /// No description provided for @tnStarts.
  ///
  /// In en, this message translates to:
  /// **'Starts {time}'**
  String tnStarts(Object time);

  /// No description provided for @tnRule1.
  ///
  /// In en, this message translates to:
  /// **'Play during the tournament period to have your scores counted'**
  String get tnRule1;

  /// No description provided for @tnRule2.
  ///
  /// In en, this message translates to:
  /// **'You can play multiple times - only your highest score counts'**
  String get tnRule2;

  /// No description provided for @tnRule3.
  ///
  /// In en, this message translates to:
  /// **'Must be signed in to participate'**
  String get tnRule3;

  /// No description provided for @tnRule4.
  ///
  /// In en, this message translates to:
  /// **'Final rankings are determined at tournament end'**
  String get tnRule4;

  /// No description provided for @tnRuleSpeed.
  ///
  /// In en, this message translates to:
  /// **'Game speed increases rapidly every 10 points'**
  String get tnRuleSpeed;

  /// No description provided for @tnRuleSurvival.
  ///
  /// In en, this message translates to:
  /// **'Score is based on survival time, not food consumed'**
  String get tnRuleSurvival;

  /// No description provided for @tnRuleNoWalls.
  ///
  /// In en, this message translates to:
  /// **'Snake wraps around screen edges instead of hitting walls'**
  String get tnRuleNoWalls;

  /// No description provided for @tnRulePowerUps.
  ///
  /// In en, this message translates to:
  /// **'Power-ups spawn every 5 seconds'**
  String get tnRulePowerUps;

  /// No description provided for @tnRulePerfect.
  ///
  /// In en, this message translates to:
  /// **'Any collision immediately ends the game'**
  String get tnRulePerfect;

  /// No description provided for @tnRuleClassic.
  ///
  /// In en, this message translates to:
  /// **'Standard Snake rules apply'**
  String get tnRuleClassic;

  /// No description provided for @tnJoinSuccess.
  ///
  /// In en, this message translates to:
  /// **'Successfully joined tournament!'**
  String get tnJoinSuccess;

  /// No description provided for @tnJoinFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to join tournament'**
  String get tnJoinFailed;

  /// No description provided for @tnJoinError.
  ///
  /// In en, this message translates to:
  /// **'Error joining tournament'**
  String get tnJoinError;

  /// No description provided for @tnTierBronze.
  ///
  /// In en, this message translates to:
  /// **'Bronze'**
  String get tnTierBronze;

  /// No description provided for @tnTierSilver.
  ///
  /// In en, this message translates to:
  /// **'Silver'**
  String get tnTierSilver;

  /// No description provided for @tnTierGold.
  ///
  /// In en, this message translates to:
  /// **'Gold'**
  String get tnTierGold;

  /// No description provided for @tnEntryRequired.
  ///
  /// In en, this message translates to:
  /// **'Entry Required'**
  String get tnEntryRequired;

  /// No description provided for @tnEntryNeeded.
  ///
  /// In en, this message translates to:
  /// **'You need a {tier} tournament entry to join this tournament.'**
  String tnEntryNeeded(Object tier);

  /// No description provided for @tnCurrentEntries.
  ///
  /// In en, this message translates to:
  /// **'Current {tier} entries: {count}'**
  String tnCurrentEntries(Object count, Object tier);

  /// No description provided for @tnProUnlimitedNote.
  ///
  /// In en, this message translates to:
  /// **'Pro subscribers get unlimited tournament access.'**
  String get tnProUnlimitedNote;

  /// No description provided for @tnFreeBronzeAdded.
  ///
  /// In en, this message translates to:
  /// **'🎉 Free Bronze tournament entry added!'**
  String get tnFreeBronzeAdded;

  /// No description provided for @tnFreeEntryAd.
  ///
  /// In en, this message translates to:
  /// **'Free entry (ad)'**
  String get tnFreeEntryAd;

  /// No description provided for @tnBuyEntry.
  ///
  /// In en, this message translates to:
  /// **'Buy {tier} Entry - {price}'**
  String tnBuyEntry(Object price, Object tier);

  /// No description provided for @acLocked.
  ///
  /// In en, this message translates to:
  /// **'Locked'**
  String get acLocked;

  /// No description provided for @acPercentComplete.
  ///
  /// In en, this message translates to:
  /// **'{percent}% complete'**
  String acPercentComplete(Object percent);

  /// No description provided for @acEmpty.
  ///
  /// In en, this message translates to:
  /// **'No achievements here'**
  String get acEmpty;

  /// No description provided for @acXpReward.
  ///
  /// In en, this message translates to:
  /// **'+{xp} XP'**
  String acXpReward(Object xp);

  /// No description provided for @rpRecent.
  ///
  /// In en, this message translates to:
  /// **'Recent'**
  String get rpRecent;

  /// No description provided for @rpBest.
  ///
  /// In en, this message translates to:
  /// **'Best'**
  String get rpBest;

  /// No description provided for @rpCrashes.
  ///
  /// In en, this message translates to:
  /// **'Crashes'**
  String get rpCrashes;

  /// No description provided for @rpLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading replays...'**
  String get rpLoading;

  /// No description provided for @rpNoRecent.
  ///
  /// In en, this message translates to:
  /// **'No recent replays'**
  String get rpNoRecent;

  /// No description provided for @rpNoBest.
  ///
  /// In en, this message translates to:
  /// **'No high-score replays'**
  String get rpNoBest;

  /// No description provided for @rpNoCrashes.
  ///
  /// In en, this message translates to:
  /// **'No crash replays'**
  String get rpNoCrashes;

  /// No description provided for @rpEmptySub.
  ///
  /// In en, this message translates to:
  /// **'Play some games to generate replays!'**
  String get rpEmptySub;

  /// No description provided for @rpScore.
  ///
  /// In en, this message translates to:
  /// **'Score'**
  String get rpScore;

  /// No description provided for @rpDuration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get rpDuration;

  /// No description provided for @rpFood.
  ///
  /// In en, this message translates to:
  /// **'Food'**
  String get rpFood;

  /// No description provided for @rpFrames.
  ///
  /// In en, this message translates to:
  /// **'Frames'**
  String get rpFrames;

  /// No description provided for @rpMaxLength.
  ///
  /// In en, this message translates to:
  /// **'Max Length'**
  String get rpMaxLength;

  /// No description provided for @rpWatch.
  ///
  /// In en, this message translates to:
  /// **'Watch'**
  String get rpWatch;

  /// No description provided for @rpYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get rpYesterday;

  /// No description provided for @rpDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Replay'**
  String get rpDeleteTitle;

  /// No description provided for @rpDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'Delete replay from {date}?'**
  String rpDeleteBody(Object date);

  /// No description provided for @rpDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get rpDelete;

  /// No description provided for @rpDeleted.
  ///
  /// In en, this message translates to:
  /// **'Replay deleted'**
  String get rpDeleted;

  /// No description provided for @rpDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete replay'**
  String get rpDeleteFailed;

  /// No description provided for @lbWeeklySub.
  ///
  /// In en, this message translates to:
  /// **'Ranked by your best single-game score this week (resets Sunday)'**
  String get lbWeeklySub;

  /// No description provided for @lbLoadingGlobal.
  ///
  /// In en, this message translates to:
  /// **'Loading global leaderboard...'**
  String get lbLoadingGlobal;

  /// No description provided for @lbLoadingWeekly.
  ///
  /// In en, this message translates to:
  /// **'Loading weekly leaderboard...'**
  String get lbLoadingWeekly;

  /// No description provided for @lbNoScores.
  ///
  /// In en, this message translates to:
  /// **'No scores yet'**
  String get lbNoScores;

  /// No description provided for @lbNoWeekly.
  ///
  /// In en, this message translates to:
  /// **'No weekly scores yet'**
  String get lbNoWeekly;

  /// No description provided for @lbPlayThisWeek.
  ///
  /// In en, this message translates to:
  /// **'Play this week to appear here!'**
  String get lbPlayThisWeek;

  /// No description provided for @lbAnonymous.
  ///
  /// In en, this message translates to:
  /// **'Anonymous'**
  String get lbAnonymous;

  /// No description provided for @lbPts.
  ///
  /// In en, this message translates to:
  /// **'pts'**
  String get lbPts;

  /// No description provided for @bpClaimedToast.
  ///
  /// In en, this message translates to:
  /// **'{name} claimed!'**
  String bpClaimedToast(Object name);

  /// No description provided for @bpLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading battle pass...'**
  String get bpLoading;

  /// No description provided for @bpXpEarned.
  ///
  /// In en, this message translates to:
  /// **'+50 Battle Pass XP earned!'**
  String get bpXpEarned;

  /// No description provided for @bpHoursLeft.
  ///
  /// In en, this message translates to:
  /// **'{hours}h left'**
  String bpHoursLeft(Object hours);

  /// No description provided for @bpSeasonCompleteUpper.
  ///
  /// In en, this message translates to:
  /// **'SEASON COMPLETE'**
  String get bpSeasonCompleteUpper;

  /// Name of the launch battle-pass season, shown as the screen's page title (uppercased at render). Keyed on the exact English season name because seasons can also arrive from the backend — an unrecognised server season falls through untranslated. Flavour text: translate for feel, not literally.
  ///
  /// In en, this message translates to:
  /// **'Cosmic Serpent Season'**
  String get bpSeasonCosmicSerpent;

  /// No description provided for @bpUnlockedEverything.
  ///
  /// In en, this message translates to:
  /// **'You\'ve unlocked every tier in this season.'**
  String get bpUnlockedEverything;

  /// No description provided for @bpTierN.
  ///
  /// In en, this message translates to:
  /// **'Tier {tier}'**
  String bpTierN(Object tier);

  /// No description provided for @bpUnlockWithPro.
  ///
  /// In en, this message translates to:
  /// **'UNLOCK WITH PRO'**
  String get bpUnlockWithPro;

  /// No description provided for @bpAvailableNow.
  ///
  /// In en, this message translates to:
  /// **'AVAILABLE NOW'**
  String get bpAvailableNow;

  /// No description provided for @bpTierAbbrev.
  ///
  /// In en, this message translates to:
  /// **'T{tier}'**
  String bpTierAbbrev(Object tier);

  /// No description provided for @bpClaim.
  ///
  /// In en, this message translates to:
  /// **'CLAIM'**
  String get bpClaim;

  /// No description provided for @bpPremiumWaiting.
  ///
  /// In en, this message translates to:
  /// **'Premium rewards waiting'**
  String get bpPremiumWaiting;

  /// No description provided for @bpSubscribeToClaim.
  ///
  /// In en, this message translates to:
  /// **'Subscribe to Pro to claim them.'**
  String get bpSubscribeToClaim;

  /// No description provided for @bpHideTiers.
  ///
  /// In en, this message translates to:
  /// **'Hide tiers'**
  String get bpHideTiers;

  /// No description provided for @bpViewAllTiers.
  ///
  /// In en, this message translates to:
  /// **'View all {count} tiers'**
  String bpViewAllTiers(Object count);

  /// No description provided for @bpTierUpperN.
  ///
  /// In en, this message translates to:
  /// **'TIER {tier}'**
  String bpTierUpperN(Object tier);

  /// No description provided for @bpUnlocked.
  ///
  /// In en, this message translates to:
  /// **'Unlocked'**
  String get bpUnlocked;

  /// No description provided for @bpReachTier.
  ///
  /// In en, this message translates to:
  /// **'Reach Tier {tier} to unlock'**
  String bpReachTier(Object tier);

  /// No description provided for @bpBetweenSeasons.
  ///
  /// In en, this message translates to:
  /// **'Between Seasons'**
  String get bpBetweenSeasons;

  /// No description provided for @bpNoSeasonBody.
  ///
  /// In en, this message translates to:
  /// **'No Battle Pass is running right now — the next season will start automatically. Check back soon.'**
  String get bpNoSeasonBody;

  /// No description provided for @bpCheckNewSeason.
  ///
  /// In en, this message translates to:
  /// **'Check for new season'**
  String get bpCheckNewSeason;

  /// No description provided for @pbActiveSub.
  ///
  /// In en, this message translates to:
  /// **'You have access to all premium features'**
  String get pbActiveSub;

  /// No description provided for @pbYourPlan.
  ///
  /// In en, this message translates to:
  /// **'Your plan'**
  String get pbYourPlan;

  /// No description provided for @pbPlanMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get pbPlanMonthly;

  /// No description provided for @pbPlanYearly.
  ///
  /// In en, this message translates to:
  /// **'Yearly'**
  String get pbPlanYearly;

  /// No description provided for @pbRenewsOn.
  ///
  /// In en, this message translates to:
  /// **'Renews {date}'**
  String pbRenewsOn(Object date);

  /// No description provided for @pbSwitchToYearly.
  ///
  /// In en, this message translates to:
  /// **'Switch to yearly'**
  String get pbSwitchToYearly;

  /// No description provided for @pbSwitchToMonthly.
  ///
  /// In en, this message translates to:
  /// **'Switch to monthly'**
  String get pbSwitchToMonthly;

  /// No description provided for @pbSwitchToYearlyBlurb.
  ///
  /// In en, this message translates to:
  /// **'Starts today. The rest of this month is credited, and a year costs less than 12 months.'**
  String get pbSwitchToYearlyBlurb;

  /// No description provided for @pbSwitchToMonthlyBlurb.
  ///
  /// In en, this message translates to:
  /// **'Starts when your paid year ends. Nothing is charged today.'**
  String get pbSwitchToMonthlyBlurb;

  /// No description provided for @pbManageSubscription.
  ///
  /// In en, this message translates to:
  /// **'Manage subscription'**
  String get pbManageSubscription;

  /// No description provided for @pbManageBlurb.
  ///
  /// In en, this message translates to:
  /// **'Cancel or update payment in the store'**
  String get pbManageBlurb;

  /// No description provided for @pbSwitchedToYearly.
  ///
  /// In en, this message translates to:
  /// **'Switched to yearly'**
  String get pbSwitchedToYearly;

  /// No description provided for @pbSwitchedToMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly starts when this period ends'**
  String get pbSwitchedToMonthly;

  /// No description provided for @pbAllUnlocked.
  ///
  /// In en, this message translates to:
  /// **'Everything below is yours'**
  String get pbAllUnlocked;

  /// No description provided for @pbFeatLucky.
  ///
  /// In en, this message translates to:
  /// **'Lucky Forager — More Special Foods'**
  String get pbFeatLucky;

  /// No description provided for @pbFeatLuckyDesc.
  ///
  /// In en, this message translates to:
  /// **'+50% chance to spawn the rare 50-point special food in every game'**
  String get pbFeatLuckyDesc;

  /// No description provided for @pbFeatPowerUps.
  ///
  /// In en, this message translates to:
  /// **'More In-Game Power-ups'**
  String get pbFeatPowerUps;

  /// No description provided for @pbFeatPowerUpsDesc.
  ///
  /// In en, this message translates to:
  /// **'+30% spawn rate for on-board power-ups during gameplay'**
  String get pbFeatPowerUpsDesc;

  /// No description provided for @pbFeatTournament.
  ///
  /// In en, this message translates to:
  /// **'Tournaments'**
  String get pbFeatTournament;

  /// No description provided for @pbFeatTournamentDesc.
  ///
  /// In en, this message translates to:
  /// **'Enter every tournament free while you\'re Pro, plus a Bronze, Silver & Gold entry each billing period — yours to keep'**
  String get pbFeatTournamentDesc;

  /// No description provided for @pbNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'Premium subscription not available'**
  String get pbNotAvailable;

  /// No description provided for @eaTitleSignIn.
  ///
  /// In en, this message translates to:
  /// **'Email Sign-In'**
  String get eaTitleSignIn;

  /// No description provided for @eaExplainer.
  ///
  /// In en, this message translates to:
  /// **'Add an email and password to your account so you can buy items, restore on reinstall, and sign in from any device.'**
  String get eaExplainer;

  /// No description provided for @eaLinkExisting.
  ///
  /// In en, this message translates to:
  /// **'Link Existing'**
  String get eaLinkExisting;

  /// No description provided for @eaSignIn.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get eaSignIn;

  /// No description provided for @eaCreateAccount.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get eaCreateAccount;

  /// No description provided for @eaForgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get eaForgotPassword;

  /// No description provided for @eaLinkToExisting.
  ///
  /// In en, this message translates to:
  /// **'Link to Existing Account'**
  String get eaLinkToExisting;

  /// No description provided for @eaMinChars.
  ///
  /// In en, this message translates to:
  /// **'At least 8 characters'**
  String get eaMinChars;

  /// No description provided for @eaMinCharsN.
  ///
  /// In en, this message translates to:
  /// **'At least {count} characters'**
  String eaMinCharsN(Object count);

  /// No description provided for @eaCreateAndLink.
  ///
  /// In en, this message translates to:
  /// **'Create & Link Account'**
  String get eaCreateAndLink;

  /// No description provided for @eaEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get eaEmail;

  /// No description provided for @eaEmailRequired.
  ///
  /// In en, this message translates to:
  /// **'Email is required'**
  String get eaEmailRequired;

  /// No description provided for @eaEmailInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email'**
  String get eaEmailInvalid;

  /// No description provided for @eaPassword.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get eaPassword;

  /// No description provided for @eaPasswordRequired.
  ///
  /// In en, this message translates to:
  /// **'Password is required'**
  String get eaPasswordRequired;

  /// No description provided for @eaForgotFirst.
  ///
  /// In en, this message translates to:
  /// **'Enter your email above first, then tap Forgot password.'**
  String get eaForgotFirst;

  /// No description provided for @eaResetSent.
  ///
  /// In en, this message translates to:
  /// **'Password reset email sent to {email}.'**
  String eaResetSent(Object email);

  /// No description provided for @eaErrInvalidEmail.
  ///
  /// In en, this message translates to:
  /// **'That email address is not valid.'**
  String get eaErrInvalidEmail;

  /// No description provided for @eaErrDisabled.
  ///
  /// In en, this message translates to:
  /// **'This account has been disabled.'**
  String get eaErrDisabled;

  /// No description provided for @eaErrNoAccount.
  ///
  /// In en, this message translates to:
  /// **'No account found with that email.'**
  String get eaErrNoAccount;

  /// No description provided for @eaErrWrongCreds.
  ///
  /// In en, this message translates to:
  /// **'Wrong email or password.'**
  String get eaErrWrongCreds;

  /// No description provided for @eaErrEmailInUse.
  ///
  /// In en, this message translates to:
  /// **'An account with that email already exists. Try signing in instead.'**
  String get eaErrEmailInUse;

  /// No description provided for @eaErrWeakPassword.
  ///
  /// In en, this message translates to:
  /// **'Password is too weak. Use at least 8 characters.'**
  String get eaErrWeakPassword;

  /// No description provided for @eaErrNotEnabled.
  ///
  /// In en, this message translates to:
  /// **'Email/password sign-in is not enabled. Contact support.'**
  String get eaErrNotEnabled;

  /// No description provided for @eaErrTooMany.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Please wait a few minutes and try again.'**
  String get eaErrTooMany;

  /// No description provided for @eaErrNetwork.
  ///
  /// In en, this message translates to:
  /// **'Network error. Check your connection.'**
  String get eaErrNetwork;

  /// No description provided for @eaErrAlreadyLinked.
  ///
  /// In en, this message translates to:
  /// **'This account is already linked to email/password.'**
  String get eaErrAlreadyLinked;

  /// No description provided for @eaErrRecentLogin.
  ///
  /// In en, this message translates to:
  /// **'For security, please sign in again before linking.'**
  String get eaErrRecentLogin;

  /// No description provided for @eaErrGeneric.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get eaErrGeneric;

  /// No description provided for @faChooseHow.
  ///
  /// In en, this message translates to:
  /// **'Choose how you\'d like to play:'**
  String get faChooseHow;

  /// No description provided for @faSigningIn.
  ///
  /// In en, this message translates to:
  /// **'Signing you in...'**
  String get faSigningIn;

  /// No description provided for @faSignInEmail.
  ///
  /// In en, this message translates to:
  /// **'Sign in with Email'**
  String get faSignInEmail;

  /// No description provided for @faContinueGuest.
  ///
  /// In en, this message translates to:
  /// **'Continue as Guest'**
  String get faContinueGuest;

  /// No description provided for @faReviewNote.
  ///
  /// In en, this message translates to:
  /// **'Please review our Privacy Policy and Terms of Use before continuing'**
  String get faReviewNote;

  /// No description provided for @faAgreeCheckbox.
  ///
  /// In en, this message translates to:
  /// **'I have read and agree to the Privacy Policy and Terms of Use'**
  String get faAgreeCheckbox;

  /// No description provided for @faContinueToSignIn.
  ///
  /// In en, this message translates to:
  /// **'Continue to Sign In'**
  String get faContinueToSignIn;

  /// No description provided for @faAppleFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to sign in with Apple. Please try again.'**
  String get faAppleFailed;

  /// No description provided for @faGoogleFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to sign in with Google. Please try again.'**
  String get faGoogleFailed;

  /// No description provided for @faUnexpected.
  ///
  /// In en, this message translates to:
  /// **'An unexpected error occurred. Please try again.'**
  String get faUnexpected;

  /// No description provided for @faGuestFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to continue as guest. Please try again.'**
  String get faGuestFailed;

  /// No description provided for @ldInitializing.
  ///
  /// In en, this message translates to:
  /// **'Initializing Snake Classic...'**
  String get ldInitializing;

  /// No description provided for @ldStepCore.
  ///
  /// In en, this message translates to:
  /// **'Initializing core systems...'**
  String get ldStepCore;

  /// No description provided for @ldStepProfile.
  ///
  /// In en, this message translates to:
  /// **'Creating your player profile...'**
  String get ldStepProfile;

  /// No description provided for @ldStepPrefs.
  ///
  /// In en, this message translates to:
  /// **'Loading your preferences...'**
  String get ldStepPrefs;

  /// No description provided for @ldStepCloud.
  ///
  /// In en, this message translates to:
  /// **'Syncing with cloud...'**
  String get ldStepCloud;

  /// No description provided for @ldStepGameData.
  ///
  /// In en, this message translates to:
  /// **'Loading game data...'**
  String get ldStepGameData;

  /// No description provided for @ldStepAudio.
  ///
  /// In en, this message translates to:
  /// **'Configuring audio system...'**
  String get ldStepAudio;

  /// No description provided for @ldStepAds.
  ///
  /// In en, this message translates to:
  /// **'Warming up rewards...'**
  String get ldStepAds;

  /// No description provided for @ldStepSetup.
  ///
  /// In en, this message translates to:
  /// **'Checking setup status...'**
  String get ldStepSetup;

  /// No description provided for @ldWelcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome!'**
  String get ldWelcome;

  /// No description provided for @ldReady.
  ///
  /// In en, this message translates to:
  /// **'Ready to play!'**
  String get ldReady;

  /// No description provided for @ldInitFailed.
  ///
  /// In en, this message translates to:
  /// **'Initialization failed: {error}'**
  String ldInitFailed(Object error);

  /// No description provided for @ldRetrying.
  ///
  /// In en, this message translates to:
  /// **'Retrying initialization...'**
  String get ldRetrying;

  /// No description provided for @ldInitFailedUpper.
  ///
  /// In en, this message translates to:
  /// **'INITIALIZATION FAILED'**
  String get ldInitFailedUpper;

  /// No description provided for @ldRetryUpper.
  ///
  /// In en, this message translates to:
  /// **'RETRY'**
  String get ldRetryUpper;

  /// No description provided for @pgPreparing.
  ///
  /// In en, this message translates to:
  /// **'PREPARING ARENA'**
  String get pgPreparing;

  /// No description provided for @pgTournamentMode.
  ///
  /// In en, this message translates to:
  /// **'TOURNAMENT MODE'**
  String get pgTournamentMode;

  /// No description provided for @pgDPadControls.
  ///
  /// In en, this message translates to:
  /// **'D-Pad Controls'**
  String get pgDPadControls;

  /// No description provided for @pgSwipeControls.
  ///
  /// In en, this message translates to:
  /// **'Swipe Controls'**
  String get pgSwipeControls;

  /// No description provided for @pgLevel.
  ///
  /// In en, this message translates to:
  /// **'LEVEL'**
  String get pgLevel;

  /// No description provided for @pgBest.
  ///
  /// In en, this message translates to:
  /// **'BEST'**
  String get pgBest;

  /// No description provided for @pgGames.
  ///
  /// In en, this message translates to:
  /// **'GAMES'**
  String get pgGames;

  /// No description provided for @pgTapToStart.
  ///
  /// In en, this message translates to:
  /// **'TAP ANYWHERE TO START'**
  String get pgTapToStart;

  /// No description provided for @wtWelcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome to the Game!'**
  String get wtWelcomeTitle;

  /// No description provided for @wtWelcomeMsg.
  ///
  /// In en, this message translates to:
  /// **'Let\'s learn how to play Snake Classic. This quick tutorial will show you the basics.'**
  String get wtWelcomeMsg;

  /// No description provided for @wtHudTitle.
  ///
  /// In en, this message translates to:
  /// **'Game Info'**
  String get wtHudTitle;

  /// No description provided for @wtHudMsg.
  ///
  /// In en, this message translates to:
  /// **'The top bar shows your score, level, and high score. Watch your progress as you play!'**
  String get wtHudMsg;

  /// No description provided for @wtControlsTitle.
  ///
  /// In en, this message translates to:
  /// **'Steering'**
  String get wtControlsTitle;

  /// No description provided for @wtControlsMsg.
  ///
  /// In en, this message translates to:
  /// **'Change direction by swiping the board, with an on-screen D-Pad, Turn buttons or Joystick, or with the arrow keys. Pick your style in Settings → Controls or from the pause menu.'**
  String get wtControlsMsg;

  /// No description provided for @wtPracticeRightTitle.
  ///
  /// In en, this message translates to:
  /// **'Try it — turn RIGHT'**
  String get wtPracticeRightTitle;

  /// No description provided for @wtPracticeRightMsg.
  ///
  /// In en, this message translates to:
  /// **'Turn right to continue. Swipe, D-pad or arrow keys all work.'**
  String get wtPracticeRightMsg;

  /// No description provided for @wtPracticeUpTitle.
  ///
  /// In en, this message translates to:
  /// **'Nice — now turn UP'**
  String get wtPracticeUpTitle;

  /// No description provided for @wtPracticeUpMsg.
  ///
  /// In en, this message translates to:
  /// **'Turn up to continue.'**
  String get wtPracticeUpMsg;

  /// No description provided for @wtFoodTitle.
  ///
  /// In en, this message translates to:
  /// **'Eat to Grow'**
  String get wtFoodTitle;

  /// No description provided for @wtFoodMsg.
  ///
  /// In en, this message translates to:
  /// **'Guide your snake to eat the food that appears on the board. Each food item makes your snake longer!'**
  String get wtFoodMsg;

  /// No description provided for @wtComboTitle.
  ///
  /// In en, this message translates to:
  /// **'Build a Combo'**
  String get wtComboTitle;

  /// No description provided for @wtComboMsg.
  ///
  /// In en, this message translates to:
  /// **'Eat food without dying to build a combo. At 5 bites you get 1.5×, at 10 you get 2×, at 20 you get 3×. The fire chip near your score heats up and pulses as you climb.'**
  String get wtComboMsg;

  /// No description provided for @wtPowerUpsTitle.
  ///
  /// In en, this message translates to:
  /// **'Power-ups'**
  String get wtPowerUpsTitle;

  /// No description provided for @wtPowerUpsMsg.
  ///
  /// In en, this message translates to:
  /// **'Sparkly icons spawn occasionally — eat one to activate it. The ring around its icon drains as the effect runs out, and the timer freezes if you pause the game.'**
  String get wtPowerUpsMsg;

  /// No description provided for @wtWallsTitle.
  ///
  /// In en, this message translates to:
  /// **'Avoid the Walls!'**
  String get wtWallsTitle;

  /// No description provided for @wtWallsMsg.
  ///
  /// In en, this message translates to:
  /// **'Don\'t hit the edges of the board - it\'s game over if you crash into a wall!'**
  String get wtWallsMsg;

  /// No description provided for @wtSelfTitle.
  ///
  /// In en, this message translates to:
  /// **'Don\'t Hit Yourself!'**
  String get wtSelfTitle;

  /// No description provided for @wtSelfMsg.
  ///
  /// In en, this message translates to:
  /// **'As your snake grows longer, be careful not to crash into your own body!'**
  String get wtSelfMsg;

  /// No description provided for @wtPauseTitle.
  ///
  /// In en, this message translates to:
  /// **'Pause Anytime'**
  String get wtPauseTitle;

  /// No description provided for @wtPauseMsg.
  ///
  /// In en, this message translates to:
  /// **'Tap the pause icon to freeze the run. From there you can resume, restart, open the Game Guide, replay this tutorial, switch your controls, or turn Snap Movement on.'**
  String get wtPauseMsg;

  /// No description provided for @wtReadyTitle.
  ///
  /// In en, this message translates to:
  /// **'You\'re Ready!'**
  String get wtReadyTitle;

  /// No description provided for @wtReadyMsg.
  ///
  /// In en, this message translates to:
  /// **'Good luck! Open the pause menu\'s Game Guide anytime to read up on combos, power-ups, modes, and crash feedback. Check your Profile to see achievements unlock as you hit goals.'**
  String get wtReadyMsg;

  /// No description provided for @wtStartPlaying.
  ///
  /// In en, this message translates to:
  /// **'Start Playing!'**
  String get wtStartPlaying;

  /// No description provided for @wtSkipTutorial.
  ///
  /// In en, this message translates to:
  /// **'Skip Tutorial'**
  String get wtSkipTutorial;

  /// No description provided for @wtSwipeRightUpper.
  ///
  /// In en, this message translates to:
  /// **'TURN RIGHT'**
  String get wtSwipeRightUpper;

  /// No description provided for @wtSwipeLeftUpper.
  ///
  /// In en, this message translates to:
  /// **'TURN LEFT'**
  String get wtSwipeLeftUpper;

  /// No description provided for @wtSwipeUpUpper.
  ///
  /// In en, this message translates to:
  /// **'TURN UP'**
  String get wtSwipeUpUpper;

  /// No description provided for @wtSwipeDownUpper.
  ///
  /// In en, this message translates to:
  /// **'TURN DOWN'**
  String get wtSwipeDownUpper;

  /// No description provided for @wtSwipeAnywhereScreen.
  ///
  /// In en, this message translates to:
  /// **'Swipe, D-pad or arrow keys'**
  String get wtSwipeAnywhereScreen;

  /// No description provided for @wtSwipeAnywhere.
  ///
  /// In en, this message translates to:
  /// **'Your move!'**
  String get wtSwipeAnywhere;

  /// No description provided for @wtGotIt.
  ///
  /// In en, this message translates to:
  /// **'Got it!'**
  String get wtGotIt;

  /// No description provided for @wtNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get wtNext;

  /// No description provided for @wtSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get wtSkip;

  /// No description provided for @wtWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting...'**
  String get wtWaiting;

  /// No description provided for @hwDailyTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily Challenges'**
  String get hwDailyTitle;

  /// No description provided for @hwDailyMsg.
  ///
  /// In en, this message translates to:
  /// **'Complete daily challenges for bonus coins and rewards. New challenges every day!'**
  String get hwDailyMsg;

  /// No description provided for @hudTournamentBadge.
  ///
  /// In en, this message translates to:
  /// **'TOURNAMENT'**
  String get hudTournamentBadge;

  /// No description provided for @poStore.
  ///
  /// In en, this message translates to:
  /// **'Store'**
  String get poStore;

  /// No description provided for @poSnapOn.
  ///
  /// In en, this message translates to:
  /// **'SNAP: ON'**
  String get poSnapOn;

  /// No description provided for @poSnapOff.
  ///
  /// In en, this message translates to:
  /// **'SNAP: OFF'**
  String get poSnapOff;

  /// No description provided for @updateReadyTitle.
  ///
  /// In en, this message translates to:
  /// **'Update ready'**
  String get updateReadyTitle;

  /// No description provided for @updateReadyRestart.
  ///
  /// In en, this message translates to:
  /// **'Restart'**
  String get updateReadyRestart;

  /// No description provided for @poUpdateReady.
  ///
  /// In en, this message translates to:
  /// **'RESTART TO UPDATE'**
  String get poUpdateReady;

  /// No description provided for @poHowToPlay.
  ///
  /// In en, this message translates to:
  /// **'HOW TO PLAY'**
  String get poHowToPlay;

  /// No description provided for @poGameGuide.
  ///
  /// In en, this message translates to:
  /// **'GAME GUIDE'**
  String get poGameGuide;

  /// No description provided for @dcTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily Challenges'**
  String get dcTitle;

  /// No description provided for @dcNoChallenges.
  ///
  /// In en, this message translates to:
  /// **'No challenges available'**
  String get dcNoChallenges;

  /// No description provided for @dcAllComplete.
  ///
  /// In en, this message translates to:
  /// **'All Complete!'**
  String get dcAllComplete;

  /// No description provided for @dcBonusCoins.
  ///
  /// In en, this message translates to:
  /// **'+{count} Bonus'**
  String dcBonusCoins(Object count);

  /// No description provided for @crVersionLine.
  ///
  /// In en, this message translates to:
  /// **'v{version} · build {build}'**
  String crVersionLine(Object build, Object version);

  /// No description provided for @crTagline.
  ///
  /// In en, this message translates to:
  /// **'The classic snake game, reimagined.'**
  String get crTagline;

  /// No description provided for @crChipModes.
  ///
  /// In en, this message translates to:
  /// **'Modes'**
  String get crChipModes;

  /// No description provided for @crChipAchievements.
  ///
  /// In en, this message translates to:
  /// **'Achievements'**
  String get crChipAchievements;

  /// No description provided for @crChipDaily.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get crChipDaily;

  /// No description provided for @crChipLeaderboards.
  ///
  /// In en, this message translates to:
  /// **'Leaderboards'**
  String get crChipLeaderboards;

  /// No description provided for @crChipCosmetics.
  ///
  /// In en, this message translates to:
  /// **'Cosmetics'**
  String get crChipCosmetics;

  /// No description provided for @crCraftedBy.
  ///
  /// In en, this message translates to:
  /// **'Crafted by'**
  String get crCraftedBy;

  /// No description provided for @crCopyright.
  ///
  /// In en, this message translates to:
  /// **'© {year} Pranta Dutta · All rights reserved'**
  String crCopyright(Object year);

  /// No description provided for @gbSpeedNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get gbSpeedNormal;

  /// No description provided for @gbSpeedFast.
  ///
  /// In en, this message translates to:
  /// **'Fast'**
  String get gbSpeedFast;

  /// No description provided for @gbSpeedFaster.
  ///
  /// In en, this message translates to:
  /// **'Faster'**
  String get gbSpeedFaster;

  /// No description provided for @gbSpeedBlazing.
  ///
  /// In en, this message translates to:
  /// **'Blazing'**
  String get gbSpeedBlazing;

  /// No description provided for @gbSpeedInsane.
  ///
  /// In en, this message translates to:
  /// **'Insane'**
  String get gbSpeedInsane;

  /// No description provided for @gbSpeedMax.
  ///
  /// In en, this message translates to:
  /// **'MAX'**
  String get gbSpeedMax;

  /// No description provided for @gbLength.
  ///
  /// In en, this message translates to:
  /// **'Length'**
  String get gbLength;

  /// No description provided for @gbSpeed.
  ///
  /// In en, this message translates to:
  /// **'Speed'**
  String get gbSpeed;

  /// No description provided for @rarityCommon.
  ///
  /// In en, this message translates to:
  /// **'Common'**
  String get rarityCommon;

  /// No description provided for @rarityRare.
  ///
  /// In en, this message translates to:
  /// **'Rare'**
  String get rarityRare;

  /// No description provided for @rarityEpic.
  ///
  /// In en, this message translates to:
  /// **'Epic'**
  String get rarityEpic;

  /// No description provided for @rarityLegendary.
  ///
  /// In en, this message translates to:
  /// **'Legendary'**
  String get rarityLegendary;

  /// No description provided for @rarityDiamond.
  ///
  /// In en, this message translates to:
  /// **'Diamond'**
  String get rarityDiamond;

  /// No description provided for @achTitleFirstBite.
  ///
  /// In en, this message translates to:
  /// **'First Bite'**
  String get achTitleFirstBite;

  /// No description provided for @achDescFirstBite.
  ///
  /// In en, this message translates to:
  /// **'Score your first point'**
  String get achDescFirstBite;

  /// No description provided for @achTitleGettingStarted.
  ///
  /// In en, this message translates to:
  /// **'Getting Started'**
  String get achTitleGettingStarted;

  /// No description provided for @achDescGettingStarted.
  ///
  /// In en, this message translates to:
  /// **'Score 100 points'**
  String get achDescGettingStarted;

  /// No description provided for @achTitleHighScorer.
  ///
  /// In en, this message translates to:
  /// **'High Scorer'**
  String get achTitleHighScorer;

  /// No description provided for @achDescHighScorer.
  ///
  /// In en, this message translates to:
  /// **'Score 500 points in a single game'**
  String get achDescHighScorer;

  /// No description provided for @achTitleMasterScorer.
  ///
  /// In en, this message translates to:
  /// **'Master Scorer'**
  String get achTitleMasterScorer;

  /// No description provided for @achDescMasterScorer.
  ///
  /// In en, this message translates to:
  /// **'Score 1000 points in a single game'**
  String get achDescMasterScorer;

  /// No description provided for @achTitleLegendaryScorer.
  ///
  /// In en, this message translates to:
  /// **'Legendary Scorer'**
  String get achTitleLegendaryScorer;

  /// No description provided for @achDescLegendaryScorer.
  ///
  /// In en, this message translates to:
  /// **'Score 2000 points in a single game'**
  String get achDescLegendaryScorer;

  /// No description provided for @achTitleFirstGame.
  ///
  /// In en, this message translates to:
  /// **'First Game'**
  String get achTitleFirstGame;

  /// No description provided for @achDescFirstGame.
  ///
  /// In en, this message translates to:
  /// **'Play your first game'**
  String get achDescFirstGame;

  /// No description provided for @achTitleRegularPlayer.
  ///
  /// In en, this message translates to:
  /// **'Regular Player'**
  String get achTitleRegularPlayer;

  /// No description provided for @achDescRegularPlayer.
  ///
  /// In en, this message translates to:
  /// **'Play 10 games'**
  String get achDescRegularPlayer;

  /// No description provided for @achTitleDedicatedPlayer.
  ///
  /// In en, this message translates to:
  /// **'Dedicated Player'**
  String get achTitleDedicatedPlayer;

  /// No description provided for @achDescDedicatedPlayer.
  ///
  /// In en, this message translates to:
  /// **'Play 50 games'**
  String get achDescDedicatedPlayer;

  /// No description provided for @achTitleSnakeEnthusiast.
  ///
  /// In en, this message translates to:
  /// **'Snake Enthusiast'**
  String get achTitleSnakeEnthusiast;

  /// No description provided for @achDescSnakeEnthusiast.
  ///
  /// In en, this message translates to:
  /// **'Play 100 games'**
  String get achDescSnakeEnthusiast;

  /// No description provided for @achTitleSnakeAddict.
  ///
  /// In en, this message translates to:
  /// **'Snake Addict'**
  String get achTitleSnakeAddict;

  /// No description provided for @achDescSnakeAddict.
  ///
  /// In en, this message translates to:
  /// **'Play 500 games'**
  String get achDescSnakeAddict;

  /// No description provided for @achTitleSurvivor.
  ///
  /// In en, this message translates to:
  /// **'Survivor'**
  String get achTitleSurvivor;

  /// No description provided for @achDescSurvivor.
  ///
  /// In en, this message translates to:
  /// **'Survive for 60 seconds'**
  String get achDescSurvivor;

  /// No description provided for @achTitleEndurance.
  ///
  /// In en, this message translates to:
  /// **'Endurance'**
  String get achTitleEndurance;

  /// No description provided for @achDescEndurance.
  ///
  /// In en, this message translates to:
  /// **'Survive for 2 minutes'**
  String get achDescEndurance;

  /// No description provided for @achTitleMarathon.
  ///
  /// In en, this message translates to:
  /// **'Marathon'**
  String get achTitleMarathon;

  /// No description provided for @achDescMarathon.
  ///
  /// In en, this message translates to:
  /// **'Survive for 5 minutes'**
  String get achDescMarathon;

  /// No description provided for @achTitleNoWalls.
  ///
  /// In en, this message translates to:
  /// **'Wall Avoider'**
  String get achTitleNoWalls;

  /// No description provided for @achDescNoWalls.
  ///
  /// In en, this message translates to:
  /// **'Play 5 games without hitting walls'**
  String get achDescNoWalls;

  /// No description provided for @achTitleSpeedster.
  ///
  /// In en, this message translates to:
  /// **'Speedster'**
  String get achTitleSpeedster;

  /// No description provided for @achDescSpeedster.
  ///
  /// In en, this message translates to:
  /// **'Reach level 10 (max speed)'**
  String get achDescSpeedster;

  /// No description provided for @achTitlePerfectionist.
  ///
  /// In en, this message translates to:
  /// **'Perfectionist'**
  String get achTitlePerfectionist;

  /// No description provided for @achDescPerfectionist.
  ///
  /// In en, this message translates to:
  /// **'Complete a game without hitting yourself'**
  String get achDescPerfectionist;

  /// No description provided for @achTitleAllFoodTypes.
  ///
  /// In en, this message translates to:
  /// **'Gourmet'**
  String get achTitleAllFoodTypes;

  /// No description provided for @achDescAllFoodTypes.
  ///
  /// In en, this message translates to:
  /// **'Eat all 3 types of food in a single game'**
  String get achDescAllFoodTypes;

  /// No description provided for @achTitleHalfGrand.
  ///
  /// In en, this message translates to:
  /// **'Half Grand'**
  String get achTitleHalfGrand;

  /// No description provided for @achDescHalfGrand.
  ///
  /// In en, this message translates to:
  /// **'Score 5,000 in a single game'**
  String get achDescHalfGrand;

  /// No description provided for @achTitleScoreSniper.
  ///
  /// In en, this message translates to:
  /// **'Score Sniper'**
  String get achTitleScoreSniper;

  /// No description provided for @achDescScoreSniper.
  ///
  /// In en, this message translates to:
  /// **'Score 10,000 in a single game'**
  String get achDescScoreSniper;

  /// No description provided for @achTitleFiveDigitClub.
  ///
  /// In en, this message translates to:
  /// **'Five-Digit Club'**
  String get achTitleFiveDigitClub;

  /// No description provided for @achDescFiveDigitClub.
  ///
  /// In en, this message translates to:
  /// **'Score 25,000 in a single game'**
  String get achDescFiveDigitClub;

  /// No description provided for @achTitleScoreTycoon.
  ///
  /// In en, this message translates to:
  /// **'Score Tycoon'**
  String get achTitleScoreTycoon;

  /// No description provided for @achDescScoreTycoon.
  ///
  /// In en, this message translates to:
  /// **'Score 50,000 in a single game'**
  String get achDescScoreTycoon;

  /// No description provided for @achTitleScoreGod.
  ///
  /// In en, this message translates to:
  /// **'Score God'**
  String get achTitleScoreGod;

  /// No description provided for @achDescScoreGod.
  ///
  /// In en, this message translates to:
  /// **'Score 100,000 in a single game'**
  String get achDescScoreGod;

  /// No description provided for @achTitlePointCollector.
  ///
  /// In en, this message translates to:
  /// **'Point Collector'**
  String get achTitlePointCollector;

  /// No description provided for @achDescPointCollector.
  ///
  /// In en, this message translates to:
  /// **'Accumulate 10,000 points lifetime'**
  String get achDescPointCollector;

  /// No description provided for @achTitlePointHoarder.
  ///
  /// In en, this message translates to:
  /// **'Point Hoarder'**
  String get achTitlePointHoarder;

  /// No description provided for @achDescPointHoarder.
  ///
  /// In en, this message translates to:
  /// **'Accumulate 100,000 points lifetime'**
  String get achDescPointHoarder;

  /// No description provided for @achTitleHalfMillionClub.
  ///
  /// In en, this message translates to:
  /// **'Half Million Club'**
  String get achTitleHalfMillionClub;

  /// No description provided for @achDescHalfMillionClub.
  ///
  /// In en, this message translates to:
  /// **'Accumulate 500,000 points lifetime'**
  String get achDescHalfMillionClub;

  /// No description provided for @achTitlePointMillionaire.
  ///
  /// In en, this message translates to:
  /// **'Point Millionaire'**
  String get achTitlePointMillionaire;

  /// No description provided for @achDescPointMillionaire.
  ///
  /// In en, this message translates to:
  /// **'Accumulate 1,000,000 points lifetime'**
  String get achDescPointMillionaire;

  /// No description provided for @achTitleDecamillionaire.
  ///
  /// In en, this message translates to:
  /// **'Decamillionaire'**
  String get achTitleDecamillionaire;

  /// No description provided for @achDescDecamillionaire.
  ///
  /// In en, this message translates to:
  /// **'Accumulate 10,000,000 points lifetime'**
  String get achDescDecamillionaire;

  /// No description provided for @achTitleSnakeVeteran.
  ///
  /// In en, this message translates to:
  /// **'Snake Veteran'**
  String get achTitleSnakeVeteran;

  /// No description provided for @achDescSnakeVeteran.
  ///
  /// In en, this message translates to:
  /// **'Play 1,000 games'**
  String get achDescSnakeVeteran;

  /// No description provided for @achTitleSnakeLegend.
  ///
  /// In en, this message translates to:
  /// **'Snake Legend'**
  String get achTitleSnakeLegend;

  /// No description provided for @achDescSnakeLegend.
  ///
  /// In en, this message translates to:
  /// **'Play 5,000 games'**
  String get achDescSnakeLegend;

  /// No description provided for @achTitleIronWill.
  ///
  /// In en, this message translates to:
  /// **'Iron Will'**
  String get achTitleIronWill;

  /// No description provided for @achDescIronWill.
  ///
  /// In en, this message translates to:
  /// **'Survive 10 minutes in a single game'**
  String get achDescIronWill;

  /// No description provided for @achTitleEternalSnake.
  ///
  /// In en, this message translates to:
  /// **'Eternal Snake'**
  String get achTitleEternalSnake;

  /// No description provided for @achDescEternalSnake.
  ///
  /// In en, this message translates to:
  /// **'Survive 20 minutes in a single game'**
  String get achDescEternalSnake;

  /// No description provided for @achTitleTimeLord.
  ///
  /// In en, this message translates to:
  /// **'Time Lord'**
  String get achTitleTimeLord;

  /// No description provided for @achDescTimeLord.
  ///
  /// In en, this message translates to:
  /// **'Survive 30 minutes in a single game'**
  String get achDescTimeLord;

  /// No description provided for @achTitleFirstBiteSnack.
  ///
  /// In en, this message translates to:
  /// **'First Bite Snack'**
  String get achTitleFirstBiteSnack;

  /// No description provided for @achDescFirstBiteSnack.
  ///
  /// In en, this message translates to:
  /// **'Eat 5 foods in one game'**
  String get achDescFirstBiteSnack;

  /// No description provided for @achTitleHungrySnake.
  ///
  /// In en, this message translates to:
  /// **'Hungry Snake'**
  String get achTitleHungrySnake;

  /// No description provided for @achDescHungrySnake.
  ///
  /// In en, this message translates to:
  /// **'Eat 20 foods in one game'**
  String get achDescHungrySnake;

  /// No description provided for @achTitleFamished.
  ///
  /// In en, this message translates to:
  /// **'Famished'**
  String get achTitleFamished;

  /// No description provided for @achDescFamished.
  ///
  /// In en, this message translates to:
  /// **'Eat 50 foods in one game'**
  String get achDescFamished;

  /// No description provided for @achTitleRavenous.
  ///
  /// In en, this message translates to:
  /// **'Ravenous'**
  String get achTitleRavenous;

  /// No description provided for @achDescRavenous.
  ///
  /// In en, this message translates to:
  /// **'Eat 100 foods in one game'**
  String get achDescRavenous;

  /// No description provided for @achTitleInsatiable.
  ///
  /// In en, this message translates to:
  /// **'Insatiable'**
  String get achTitleInsatiable;

  /// No description provided for @achDescInsatiable.
  ///
  /// In en, this message translates to:
  /// **'Eat 200 foods in one game'**
  String get achDescInsatiable;

  /// No description provided for @achTitleBlackHoleStomach.
  ///
  /// In en, this message translates to:
  /// **'Black Hole Stomach'**
  String get achTitleBlackHoleStomach;

  /// No description provided for @achDescBlackHoleStomach.
  ///
  /// In en, this message translates to:
  /// **'Eat 500 foods in one game'**
  String get achDescBlackHoleStomach;

  /// No description provided for @achTitleFoodieApprentice.
  ///
  /// In en, this message translates to:
  /// **'Foodie Apprentice'**
  String get achTitleFoodieApprentice;

  /// No description provided for @achDescFoodieApprentice.
  ///
  /// In en, this message translates to:
  /// **'Eat 100 foods lifetime'**
  String get achDescFoodieApprentice;

  /// No description provided for @achTitleFoodiePro.
  ///
  /// In en, this message translates to:
  /// **'Foodie Pro'**
  String get achTitleFoodiePro;

  /// No description provided for @achDescFoodiePro.
  ///
  /// In en, this message translates to:
  /// **'Eat 1,000 foods lifetime'**
  String get achDescFoodiePro;

  /// No description provided for @achTitleFoodieMaster.
  ///
  /// In en, this message translates to:
  /// **'Foodie Master'**
  String get achTitleFoodieMaster;

  /// No description provided for @achDescFoodieMaster.
  ///
  /// In en, this message translates to:
  /// **'Eat 10,000 foods lifetime'**
  String get achDescFoodieMaster;

  /// No description provided for @achTitleFoodieGod.
  ///
  /// In en, this message translates to:
  /// **'Foodie God'**
  String get achTitleFoodieGod;

  /// No description provided for @achDescFoodieGod.
  ///
  /// In en, this message translates to:
  /// **'Eat 50,000 foods lifetime'**
  String get achDescFoodieGod;

  /// No description provided for @achTitleQuickPlayer.
  ///
  /// In en, this message translates to:
  /// **'Quick Player'**
  String get achTitleQuickPlayer;

  /// No description provided for @achDescQuickPlayer.
  ///
  /// In en, this message translates to:
  /// **'Play for 1 hour total'**
  String get achDescQuickPlayer;

  /// No description provided for @achTitleEngagedPlayer.
  ///
  /// In en, this message translates to:
  /// **'Engaged Player'**
  String get achTitleEngagedPlayer;

  /// No description provided for @achDescEngagedPlayer.
  ///
  /// In en, this message translates to:
  /// **'Play for 10 hours total'**
  String get achDescEngagedPlayer;

  /// No description provided for @achTitleHardcorePlayer.
  ///
  /// In en, this message translates to:
  /// **'Hardcore Player'**
  String get achTitleHardcorePlayer;

  /// No description provided for @achDescHardcorePlayer.
  ///
  /// In en, this message translates to:
  /// **'Play for 50 hours total'**
  String get achDescHardcorePlayer;

  /// No description provided for @achTitleSnakeObsessed.
  ///
  /// In en, this message translates to:
  /// **'Snake Obsessed'**
  String get achTitleSnakeObsessed;

  /// No description provided for @achDescSnakeObsessed.
  ///
  /// In en, this message translates to:
  /// **'Play for 100 hours total'**
  String get achDescSnakeObsessed;

  /// No description provided for @achTitleTouchGrass.
  ///
  /// In en, this message translates to:
  /// **'Touch Grass'**
  String get achTitleTouchGrass;

  /// No description provided for @achDescTouchGrass.
  ///
  /// In en, this message translates to:
  /// **'Play for 250 hours total — maybe step outside?'**
  String get achDescTouchGrass;

  /// No description provided for @achTitleLevel5.
  ///
  /// In en, this message translates to:
  /// **'Apprentice'**
  String get achTitleLevel5;

  /// No description provided for @achDescLevel5.
  ///
  /// In en, this message translates to:
  /// **'Reach Level 5'**
  String get achDescLevel5;

  /// No description provided for @achTitleLevel10.
  ///
  /// In en, this message translates to:
  /// **'Journeyman'**
  String get achTitleLevel10;

  /// No description provided for @achDescLevel10.
  ///
  /// In en, this message translates to:
  /// **'Reach Level 10'**
  String get achDescLevel10;

  /// No description provided for @achTitleLevel25.
  ///
  /// In en, this message translates to:
  /// **'Expert'**
  String get achTitleLevel25;

  /// No description provided for @achDescLevel25.
  ///
  /// In en, this message translates to:
  /// **'Reach Level 25'**
  String get achDescLevel25;

  /// No description provided for @achTitleLevel50.
  ///
  /// In en, this message translates to:
  /// **'Master'**
  String get achTitleLevel50;

  /// No description provided for @achDescLevel50.
  ///
  /// In en, this message translates to:
  /// **'Reach Level 50'**
  String get achDescLevel50;

  /// No description provided for @achTitleLevel100.
  ///
  /// In en, this message translates to:
  /// **'Grandmaster'**
  String get achTitleLevel100;

  /// No description provided for @achDescLevel100.
  ///
  /// In en, this message translates to:
  /// **'Reach Level 100'**
  String get achDescLevel100;

  /// No description provided for @achTitleClassicInitiate.
  ///
  /// In en, this message translates to:
  /// **'Classic Initiate'**
  String get achTitleClassicInitiate;

  /// No description provided for @achDescClassicInitiate.
  ///
  /// In en, this message translates to:
  /// **'Finish 10 Classic-mode games'**
  String get achDescClassicInitiate;

  /// No description provided for @achTitleClassicVeteran.
  ///
  /// In en, this message translates to:
  /// **'Classic Veteran'**
  String get achTitleClassicVeteran;

  /// No description provided for @achDescClassicVeteran.
  ///
  /// In en, this message translates to:
  /// **'Finish 100 Classic-mode games'**
  String get achDescClassicVeteran;

  /// No description provided for @achTitleClassic1000.
  ///
  /// In en, this message translates to:
  /// **'Classic Connoisseur'**
  String get achTitleClassic1000;

  /// No description provided for @achDescClassic1000.
  ///
  /// In en, this message translates to:
  /// **'Score 1,000 in Classic mode'**
  String get achDescClassic1000;

  /// No description provided for @achTitleClassic5000.
  ///
  /// In en, this message translates to:
  /// **'Classic Maestro'**
  String get achTitleClassic5000;

  /// No description provided for @achDescClassic5000.
  ///
  /// In en, this message translates to:
  /// **'Score 5,000 in Classic mode'**
  String get achDescClassic5000;

  /// No description provided for @achTitleZenInitiate.
  ///
  /// In en, this message translates to:
  /// **'Zen Initiate'**
  String get achTitleZenInitiate;

  /// No description provided for @achDescZenInitiate.
  ///
  /// In en, this message translates to:
  /// **'Finish 10 Zen games'**
  String get achDescZenInitiate;

  /// No description provided for @achTitleZenGarden.
  ///
  /// In en, this message translates to:
  /// **'Zen Garden'**
  String get achTitleZenGarden;

  /// No description provided for @achDescZenGarden.
  ///
  /// In en, this message translates to:
  /// **'Score 500 in Zen mode'**
  String get achDescZenGarden;

  /// No description provided for @achTitleZenMaster.
  ///
  /// In en, this message translates to:
  /// **'Zen Master'**
  String get achTitleZenMaster;

  /// No description provided for @achDescZenMaster.
  ///
  /// In en, this message translates to:
  /// **'Score 5,000 in Zen mode'**
  String get achDescZenMaster;

  /// No description provided for @achTitleSpeedInitiate.
  ///
  /// In en, this message translates to:
  /// **'Need For Speed'**
  String get achTitleSpeedInitiate;

  /// No description provided for @achDescSpeedInitiate.
  ///
  /// In en, this message translates to:
  /// **'Finish 10 Speed Challenge games'**
  String get achDescSpeedInitiate;

  /// No description provided for @achTitleSpeedrunner.
  ///
  /// In en, this message translates to:
  /// **'Speedrunner'**
  String get achTitleSpeedrunner;

  /// No description provided for @achDescSpeedrunner.
  ///
  /// In en, this message translates to:
  /// **'Score 500 in Speed Challenge'**
  String get achDescSpeedrunner;

  /// No description provided for @achTitleLightning.
  ///
  /// In en, this message translates to:
  /// **'Lightning'**
  String get achTitleLightning;

  /// No description provided for @achDescLightning.
  ///
  /// In en, this message translates to:
  /// **'Score 2,000 in Speed Challenge'**
  String get achDescLightning;

  /// No description provided for @achTitleMultifoodInitiate.
  ///
  /// In en, this message translates to:
  /// **'Foodscape'**
  String get achTitleMultifoodInitiate;

  /// No description provided for @achDescMultifoodInitiate.
  ///
  /// In en, this message translates to:
  /// **'Finish 10 MultiFood games'**
  String get achDescMultifoodInitiate;

  /// No description provided for @achTitleBuffet.
  ///
  /// In en, this message translates to:
  /// **'Buffet'**
  String get achTitleBuffet;

  /// No description provided for @achDescBuffet.
  ///
  /// In en, this message translates to:
  /// **'Score 1,000 in MultiFood'**
  String get achDescBuffet;

  /// No description provided for @achTitleSmorgasbord.
  ///
  /// In en, this message translates to:
  /// **'Smorgasbord'**
  String get achTitleSmorgasbord;

  /// No description provided for @achDescSmorgasbord.
  ///
  /// In en, this message translates to:
  /// **'Score 5,000 in MultiFood'**
  String get achDescSmorgasbord;

  /// No description provided for @achTitleSurvivalInitiate.
  ///
  /// In en, this message translates to:
  /// **'Survival Initiate'**
  String get achTitleSurvivalInitiate;

  /// No description provided for @achDescSurvivalInitiate.
  ///
  /// In en, this message translates to:
  /// **'Finish 10 Survival games'**
  String get achDescSurvivalInitiate;

  /// No description provided for @achTitleSurvivalPro.
  ///
  /// In en, this message translates to:
  /// **'Survival Pro'**
  String get achTitleSurvivalPro;

  /// No description provided for @achDescSurvivalPro.
  ///
  /// In en, this message translates to:
  /// **'Survive 5 minutes in Survival mode'**
  String get achDescSurvivalPro;

  /// No description provided for @achTitleLastSnakeStanding.
  ///
  /// In en, this message translates to:
  /// **'Last Snake Standing'**
  String get achTitleLastSnakeStanding;

  /// No description provided for @achDescLastSnakeStanding.
  ///
  /// In en, this message translates to:
  /// **'Score 2,500 in Survival'**
  String get achDescLastSnakeStanding;

  /// No description provided for @achTitleTimeattackInitiate.
  ///
  /// In en, this message translates to:
  /// **'Time Attacker'**
  String get achTitleTimeattackInitiate;

  /// No description provided for @achDescTimeattackInitiate.
  ///
  /// In en, this message translates to:
  /// **'Finish 10 TimeAttack games'**
  String get achDescTimeattackInitiate;

  /// No description provided for @achTitleBeatTheClock.
  ///
  /// In en, this message translates to:
  /// **'Beat the Clock'**
  String get achTitleBeatTheClock;

  /// No description provided for @achDescBeatTheClock.
  ///
  /// In en, this message translates to:
  /// **'Survive the full 3-minute TimeAttack'**
  String get achDescBeatTheClock;

  /// No description provided for @achTitleTimeattackMaster.
  ///
  /// In en, this message translates to:
  /// **'TimeAttack Master'**
  String get achTitleTimeattackMaster;

  /// No description provided for @achDescTimeattackMaster.
  ///
  /// In en, this message translates to:
  /// **'Score 3,000 in TimeAttack'**
  String get achDescTimeattackMaster;

  /// No description provided for @achTitleComboStarter.
  ///
  /// In en, this message translates to:
  /// **'Combo Starter'**
  String get achTitleComboStarter;

  /// No description provided for @achDescComboStarter.
  ///
  /// In en, this message translates to:
  /// **'Hit a 5x combo in a single game'**
  String get achDescComboStarter;

  /// No description provided for @achTitleComboMaster.
  ///
  /// In en, this message translates to:
  /// **'Combo Master'**
  String get achTitleComboMaster;

  /// No description provided for @achDescComboMaster.
  ///
  /// In en, this message translates to:
  /// **'Hit a 10x combo in a single game'**
  String get achDescComboMaster;

  /// No description provided for @achTitleComboPro.
  ///
  /// In en, this message translates to:
  /// **'Combo Pro'**
  String get achTitleComboPro;

  /// No description provided for @achDescComboPro.
  ///
  /// In en, this message translates to:
  /// **'Hit a 20x combo in a single game'**
  String get achDescComboPro;

  /// No description provided for @achTitleComboGod.
  ///
  /// In en, this message translates to:
  /// **'Combo God'**
  String get achTitleComboGod;

  /// No description provided for @achDescComboGod.
  ///
  /// In en, this message translates to:
  /// **'Hit a 50x combo in a single game'**
  String get achDescComboGod;

  /// No description provided for @achTitleComboLegend.
  ///
  /// In en, this message translates to:
  /// **'Combo Legend'**
  String get achTitleComboLegend;

  /// No description provided for @achDescComboLegend.
  ///
  /// In en, this message translates to:
  /// **'Hit a 100x combo in a single game'**
  String get achDescComboLegend;

  /// No description provided for @achTitleGrowingSnake.
  ///
  /// In en, this message translates to:
  /// **'Growing Snake'**
  String get achTitleGrowingSnake;

  /// No description provided for @achDescGrowingSnake.
  ///
  /// In en, this message translates to:
  /// **'Grow snake to length 20'**
  String get achDescGrowingSnake;

  /// No description provided for @achTitleBigSnake.
  ///
  /// In en, this message translates to:
  /// **'Big Snake'**
  String get achTitleBigSnake;

  /// No description provided for @achDescBigSnake.
  ///
  /// In en, this message translates to:
  /// **'Grow snake to length 50'**
  String get achDescBigSnake;

  /// No description provided for @achTitleHugeSnake.
  ///
  /// In en, this message translates to:
  /// **'Huge Snake'**
  String get achTitleHugeSnake;

  /// No description provided for @achDescHugeSnake.
  ///
  /// In en, this message translates to:
  /// **'Grow snake to length 100'**
  String get achDescHugeSnake;

  /// No description provided for @achTitleMassiveSnake.
  ///
  /// In en, this message translates to:
  /// **'Massive Snake'**
  String get achTitleMassiveSnake;

  /// No description provided for @achDescMassiveSnake.
  ///
  /// In en, this message translates to:
  /// **'Grow snake to length 200'**
  String get achDescMassiveSnake;

  /// No description provided for @achTitleAnaconda.
  ///
  /// In en, this message translates to:
  /// **'Anaconda'**
  String get achTitleAnaconda;

  /// No description provided for @achDescAnaconda.
  ///
  /// In en, this message translates to:
  /// **'Grow snake to length 500'**
  String get achDescAnaconda;

  /// No description provided for @achTitleFirstPowerUp.
  ///
  /// In en, this message translates to:
  /// **'Power Up!'**
  String get achTitleFirstPowerUp;

  /// No description provided for @achDescFirstPowerUp.
  ///
  /// In en, this message translates to:
  /// **'Collect your first power-up'**
  String get achDescFirstPowerUp;

  /// No description provided for @achTitlePowerPlayer.
  ///
  /// In en, this message translates to:
  /// **'Power Player'**
  String get achTitlePowerPlayer;

  /// No description provided for @achDescPowerPlayer.
  ///
  /// In en, this message translates to:
  /// **'Collect 10 power-ups lifetime'**
  String get achDescPowerPlayer;

  /// No description provided for @achTitlePowerHungry.
  ///
  /// In en, this message translates to:
  /// **'Power Hungry'**
  String get achTitlePowerHungry;

  /// No description provided for @achDescPowerHungry.
  ///
  /// In en, this message translates to:
  /// **'Collect 50 power-ups lifetime'**
  String get achDescPowerHungry;

  /// No description provided for @achTitlePowerAddict.
  ///
  /// In en, this message translates to:
  /// **'Power Addict'**
  String get achTitlePowerAddict;

  /// No description provided for @achDescPowerAddict.
  ///
  /// In en, this message translates to:
  /// **'Collect 200 power-ups lifetime'**
  String get achDescPowerAddict;

  /// No description provided for @achTitlePowerMaster.
  ///
  /// In en, this message translates to:
  /// **'Power Master'**
  String get achTitlePowerMaster;

  /// No description provided for @achDescPowerMaster.
  ///
  /// In en, this message translates to:
  /// **'Collect 1,000 power-ups lifetime'**
  String get achDescPowerMaster;

  /// No description provided for @achTitleVarietyPack.
  ///
  /// In en, this message translates to:
  /// **'Variety Pack'**
  String get achTitleVarietyPack;

  /// No description provided for @achDescVarietyPack.
  ///
  /// In en, this message translates to:
  /// **'Collect each of the 4 power-up types at least once'**
  String get achDescVarietyPack;

  /// No description provided for @achTitleSpeedDemon.
  ///
  /// In en, this message translates to:
  /// **'Speed Demon'**
  String get achTitleSpeedDemon;

  /// No description provided for @achDescSpeedDemon.
  ///
  /// In en, this message translates to:
  /// **'Collect 25 Speed Boost power-ups'**
  String get achDescSpeedDemon;

  /// No description provided for @achTitleImmortalStreak.
  ///
  /// In en, this message translates to:
  /// **'Immortal Streak'**
  String get achTitleImmortalStreak;

  /// No description provided for @achDescImmortalStreak.
  ///
  /// In en, this message translates to:
  /// **'Collect 25 Invincibility power-ups'**
  String get achDescImmortalStreak;

  /// No description provided for @achTitleSpecialDiet.
  ///
  /// In en, this message translates to:
  /// **'Special Diet'**
  String get achTitleSpecialDiet;

  /// No description provided for @achDescSpecialDiet.
  ///
  /// In en, this message translates to:
  /// **'Eat 50 special foods lifetime'**
  String get achDescSpecialDiet;

  /// No description provided for @achTitleBonusHunter.
  ///
  /// In en, this message translates to:
  /// **'Bonus Hunter'**
  String get achTitleBonusHunter;

  /// No description provided for @achDescBonusHunter.
  ///
  /// In en, this message translates to:
  /// **'Eat 100 bonus foods lifetime'**
  String get achDescBonusHunter;

  /// No description provided for @achTitleUntouchable5.
  ///
  /// In en, this message translates to:
  /// **'Untouchable'**
  String get achTitleUntouchable5;

  /// No description provided for @achDescUntouchable5.
  ///
  /// In en, this message translates to:
  /// **'Complete 5 perfect games (no hits, 30s+)'**
  String get achDescUntouchable5;

  /// No description provided for @achTitleUntouchable20.
  ///
  /// In en, this message translates to:
  /// **'Flawless'**
  String get achTitleUntouchable20;

  /// No description provided for @achDescUntouchable20.
  ///
  /// In en, this message translates to:
  /// **'Complete 20 perfect games'**
  String get achDescUntouchable20;

  /// No description provided for @achTitleUntouchable50.
  ///
  /// In en, this message translates to:
  /// **'Untouchable Legend'**
  String get achTitleUntouchable50;

  /// No description provided for @achDescUntouchable50.
  ///
  /// In en, this message translates to:
  /// **'Complete 50 perfect games'**
  String get achDescUntouchable50;

  /// No description provided for @achTitleHotStreak.
  ///
  /// In en, this message translates to:
  /// **'Hot Streak'**
  String get achTitleHotStreak;

  /// No description provided for @achDescHotStreak.
  ///
  /// In en, this message translates to:
  /// **'5 consecutive games scoring >0 and lasting 30s+'**
  String get achDescHotStreak;

  /// No description provided for @achTitleOnFire.
  ///
  /// In en, this message translates to:
  /// **'On Fire'**
  String get achTitleOnFire;

  /// No description provided for @achDescOnFire.
  ///
  /// In en, this message translates to:
  /// **'10-game streak (30s+ each)'**
  String get achDescOnFire;

  /// No description provided for @achTitleUnstoppable.
  ///
  /// In en, this message translates to:
  /// **'Unstoppable'**
  String get achTitleUnstoppable;

  /// No description provided for @achDescUnstoppable.
  ///
  /// In en, this message translates to:
  /// **'25-game streak (30s+ each)'**
  String get achDescUnstoppable;

  /// No description provided for @achTitleDailyThree.
  ///
  /// In en, this message translates to:
  /// **'Daily Player'**
  String get achTitleDailyThree;

  /// No description provided for @achDescDailyThree.
  ///
  /// In en, this message translates to:
  /// **'Play on 3 consecutive days'**
  String get achDescDailyThree;

  /// No description provided for @achTitleWeekWarrior.
  ///
  /// In en, this message translates to:
  /// **'Week Warrior'**
  String get achTitleWeekWarrior;

  /// No description provided for @achDescWeekWarrior.
  ///
  /// In en, this message translates to:
  /// **'Play on 7 consecutive days'**
  String get achDescWeekWarrior;

  /// No description provided for @achTitleVelocity.
  ///
  /// In en, this message translates to:
  /// **'Velocity'**
  String get achTitleVelocity;

  /// No description provided for @achDescVelocity.
  ///
  /// In en, this message translates to:
  /// **'Reach in-game level 15 in one game'**
  String get achDescVelocity;

  /// No description provided for @achTitleMachSpeed.
  ///
  /// In en, this message translates to:
  /// **'Mach Speed'**
  String get achTitleMachSpeed;

  /// No description provided for @achDescMachSpeed.
  ///
  /// In en, this message translates to:
  /// **'Reach in-game level 20 in one game'**
  String get achDescMachSpeed;

  /// No description provided for @achTitleCosmicSnake.
  ///
  /// In en, this message translates to:
  /// **'Cosmic Snake'**
  String get achTitleCosmicSnake;

  /// No description provided for @achDescCosmicSnake.
  ///
  /// In en, this message translates to:
  /// **'Reach in-game level 25 in one game'**
  String get achDescCosmicSnake;

  /// No description provided for @achTitleModeExplorer.
  ///
  /// In en, this message translates to:
  /// **'Mode Explorer'**
  String get achTitleModeExplorer;

  /// No description provided for @achDescModeExplorer.
  ///
  /// In en, this message translates to:
  /// **'Play at least one game in 3 distinct modes'**
  String get achDescModeExplorer;

  /// No description provided for @achTitleAllModePlayer.
  ///
  /// In en, this message translates to:
  /// **'All-Mode Player'**
  String get achTitleAllModePlayer;

  /// No description provided for @achDescAllModePlayer.
  ///
  /// In en, this message translates to:
  /// **'Play at least one game in every mode (8 modes)'**
  String get achDescAllModePlayer;

  /// No description provided for @achTitleNightOwl.
  ///
  /// In en, this message translates to:
  /// **'Night Owl'**
  String get achTitleNightOwl;

  /// No description provided for @achDescNightOwl.
  ///
  /// In en, this message translates to:
  /// **'Finish a game between midnight and 5 AM'**
  String get achDescNightOwl;

  /// No description provided for @achTitleEarlyBird.
  ///
  /// In en, this message translates to:
  /// **'Early Bird'**
  String get achTitleEarlyBird;

  /// No description provided for @achDescEarlyBird.
  ///
  /// In en, this message translates to:
  /// **'Finish a game between 5 and 8 AM'**
  String get achDescEarlyBird;

  /// No description provided for @achTitleWeekendWarrior.
  ///
  /// In en, this message translates to:
  /// **'Weekend Warrior'**
  String get achTitleWeekendWarrior;

  /// No description provided for @achDescWeekendWarrior.
  ///
  /// In en, this message translates to:
  /// **'Finish 10 games on weekends'**
  String get achDescWeekendWarrior;

  /// No description provided for @ppuMegaSpeedBoost.
  ///
  /// In en, this message translates to:
  /// **'Mega Speed Boost'**
  String get ppuMegaSpeedBoost;

  /// No description provided for @ppuMegaInvincibility.
  ///
  /// In en, this message translates to:
  /// **'Mega Invincibility'**
  String get ppuMegaInvincibility;

  /// No description provided for @ppuMegaScoreMultiplier.
  ///
  /// In en, this message translates to:
  /// **'Mega Score Multiplier'**
  String get ppuMegaScoreMultiplier;

  /// No description provided for @ppuMegaSlowMotion.
  ///
  /// In en, this message translates to:
  /// **'Mega Slow Motion'**
  String get ppuMegaSlowMotion;

  /// No description provided for @ppuTeleport.
  ///
  /// In en, this message translates to:
  /// **'Teleport'**
  String get ppuTeleport;

  /// No description provided for @ppuSizeReducer.
  ///
  /// In en, this message translates to:
  /// **'Size Reducer'**
  String get ppuSizeReducer;

  /// No description provided for @ppuScoreShield.
  ///
  /// In en, this message translates to:
  /// **'Score Shield'**
  String get ppuScoreShield;

  /// No description provided for @ppuComboMultiplier.
  ///
  /// In en, this message translates to:
  /// **'Combo Multiplier'**
  String get ppuComboMultiplier;

  /// No description provided for @ppuTimeWarp.
  ///
  /// In en, this message translates to:
  /// **'Time Warp'**
  String get ppuTimeWarp;

  /// No description provided for @ppuMagneticFood.
  ///
  /// In en, this message translates to:
  /// **'Magnetic Food'**
  String get ppuMagneticFood;

  /// No description provided for @ppuGhostMode.
  ///
  /// In en, this message translates to:
  /// **'Ghost Mode'**
  String get ppuGhostMode;

  /// No description provided for @ppuDoubleTrouble.
  ///
  /// In en, this message translates to:
  /// **'Double Trouble'**
  String get ppuDoubleTrouble;

  /// No description provided for @ppuLuckyCharm.
  ///
  /// In en, this message translates to:
  /// **'Lucky Charm'**
  String get ppuLuckyCharm;

  /// No description provided for @ppuPowerSurge.
  ///
  /// In en, this message translates to:
  /// **'Power Surge'**
  String get ppuPowerSurge;

  /// No description provided for @bundleMegaPack.
  ///
  /// In en, this message translates to:
  /// **'Mega Power Pack'**
  String get bundleMegaPack;

  /// No description provided for @bundleMegaPackDesc.
  ///
  /// In en, this message translates to:
  /// **'Enhanced versions of classic power-ups'**
  String get bundleMegaPackDesc;

  /// No description provided for @skinClassic.
  ///
  /// In en, this message translates to:
  /// **'Classic'**
  String get skinClassic;

  /// No description provided for @skinGolden.
  ///
  /// In en, this message translates to:
  /// **'Golden Snake'**
  String get skinGolden;

  /// No description provided for @skinRainbow.
  ///
  /// In en, this message translates to:
  /// **'Rainbow Snake'**
  String get skinRainbow;

  /// No description provided for @skinGalaxy.
  ///
  /// In en, this message translates to:
  /// **'Galaxy Snake'**
  String get skinGalaxy;

  /// No description provided for @skinDragon.
  ///
  /// In en, this message translates to:
  /// **'Dragon Snake'**
  String get skinDragon;

  /// No description provided for @skinElectric.
  ///
  /// In en, this message translates to:
  /// **'Electric Snake'**
  String get skinElectric;

  /// No description provided for @skinFire.
  ///
  /// In en, this message translates to:
  /// **'Fire Snake'**
  String get skinFire;

  /// No description provided for @skinIce.
  ///
  /// In en, this message translates to:
  /// **'Ice Snake'**
  String get skinIce;

  /// No description provided for @skinShadow.
  ///
  /// In en, this message translates to:
  /// **'Shadow Snake'**
  String get skinShadow;

  /// No description provided for @skinNeon.
  ///
  /// In en, this message translates to:
  /// **'Neon Snake'**
  String get skinNeon;

  /// No description provided for @skinCrystal.
  ///
  /// In en, this message translates to:
  /// **'Crystal Snake'**
  String get skinCrystal;

  /// No description provided for @skinCosmic.
  ///
  /// In en, this message translates to:
  /// **'Cosmic Snake'**
  String get skinCosmic;

  /// No description provided for @skinClassicDesc.
  ///
  /// In en, this message translates to:
  /// **'The original snake appearance'**
  String get skinClassicDesc;

  /// No description provided for @skinGoldenDesc.
  ///
  /// In en, this message translates to:
  /// **'Gleaming gold snake that shines with every move'**
  String get skinGoldenDesc;

  /// No description provided for @skinRainbowDesc.
  ///
  /// In en, this message translates to:
  /// **'A colorful snake that shifts through rainbow colors'**
  String get skinRainbowDesc;

  /// No description provided for @skinGalaxyDesc.
  ///
  /// In en, this message translates to:
  /// **'Cosmic snake with starry patterns'**
  String get skinGalaxyDesc;

  /// No description provided for @skinDragonDesc.
  ///
  /// In en, this message translates to:
  /// **'Fierce dragon-scaled snake with mystical powers'**
  String get skinDragonDesc;

  /// No description provided for @skinElectricDesc.
  ///
  /// In en, this message translates to:
  /// **'Crackling with electric energy'**
  String get skinElectricDesc;

  /// No description provided for @skinFireDesc.
  ///
  /// In en, this message translates to:
  /// **'Burning bright with fiery patterns'**
  String get skinFireDesc;

  /// No description provided for @skinIceDesc.
  ///
  /// In en, this message translates to:
  /// **'Frozen beauty with crystalline effects'**
  String get skinIceDesc;

  /// No description provided for @skinShadowDesc.
  ///
  /// In en, this message translates to:
  /// **'Dark and mysterious shadow snake'**
  String get skinShadowDesc;

  /// No description provided for @skinNeonDesc.
  ///
  /// In en, this message translates to:
  /// **'Glowing with cyberpunk neon lights'**
  String get skinNeonDesc;

  /// No description provided for @skinCrystalDesc.
  ///
  /// In en, this message translates to:
  /// **'Translucent crystal snake with prismatic effects'**
  String get skinCrystalDesc;

  /// No description provided for @skinCosmicDesc.
  ///
  /// In en, this message translates to:
  /// **'Snake made of stardust and cosmic matter'**
  String get skinCosmicDesc;

  /// No description provided for @trailNone.
  ///
  /// In en, this message translates to:
  /// **'No Trail'**
  String get trailNone;

  /// No description provided for @trailParticle.
  ///
  /// In en, this message translates to:
  /// **'Particle Trail'**
  String get trailParticle;

  /// No description provided for @trailGlow.
  ///
  /// In en, this message translates to:
  /// **'Glow Trail'**
  String get trailGlow;

  /// No description provided for @trailRainbow.
  ///
  /// In en, this message translates to:
  /// **'Rainbow Trail'**
  String get trailRainbow;

  /// No description provided for @trailFire.
  ///
  /// In en, this message translates to:
  /// **'Fire Trail'**
  String get trailFire;

  /// No description provided for @trailElectric.
  ///
  /// In en, this message translates to:
  /// **'Electric Trail'**
  String get trailElectric;

  /// No description provided for @trailStar.
  ///
  /// In en, this message translates to:
  /// **'Star Trail'**
  String get trailStar;

  /// No description provided for @trailCosmic.
  ///
  /// In en, this message translates to:
  /// **'Cosmic Trail'**
  String get trailCosmic;

  /// No description provided for @trailNeon.
  ///
  /// In en, this message translates to:
  /// **'Neon Trail'**
  String get trailNeon;

  /// No description provided for @trailShadow.
  ///
  /// In en, this message translates to:
  /// **'Shadow Trail'**
  String get trailShadow;

  /// No description provided for @trailCrystal.
  ///
  /// In en, this message translates to:
  /// **'Crystal Trail'**
  String get trailCrystal;

  /// No description provided for @trailDragon.
  ///
  /// In en, this message translates to:
  /// **'Dragon Trail'**
  String get trailDragon;

  /// No description provided for @trailNoneDesc.
  ///
  /// In en, this message translates to:
  /// **'Clean snake with no trail effects'**
  String get trailNoneDesc;

  /// No description provided for @trailParticleDesc.
  ///
  /// In en, this message translates to:
  /// **'Leaves a trail of sparkling particles'**
  String get trailParticleDesc;

  /// No description provided for @trailGlowDesc.
  ///
  /// In en, this message translates to:
  /// **'Glowing trail that fades behind the snake'**
  String get trailGlowDesc;

  /// No description provided for @trailRainbowDesc.
  ///
  /// In en, this message translates to:
  /// **'Colorful rainbow trail effect'**
  String get trailRainbowDesc;

  /// No description provided for @trailFireDesc.
  ///
  /// In en, this message translates to:
  /// **'Blazing fire trail with ember particles'**
  String get trailFireDesc;

  /// No description provided for @trailElectricDesc.
  ///
  /// In en, this message translates to:
  /// **'Crackling electric trail with lightning effects'**
  String get trailElectricDesc;

  /// No description provided for @trailStarDesc.
  ///
  /// In en, this message translates to:
  /// **'Twinkling stars follow the snake\'s path'**
  String get trailStarDesc;

  /// No description provided for @trailCosmicDesc.
  ///
  /// In en, this message translates to:
  /// **'Cosmic dust and nebula effects'**
  String get trailCosmicDesc;

  /// No description provided for @trailNeonDesc.
  ///
  /// In en, this message translates to:
  /// **'Bright neon glow with cyberpunk style'**
  String get trailNeonDesc;

  /// No description provided for @trailShadowDesc.
  ///
  /// In en, this message translates to:
  /// **'Dark shadow trail with smoky effects'**
  String get trailShadowDesc;

  /// No description provided for @trailCrystalDesc.
  ///
  /// In en, this message translates to:
  /// **'Crystalline shards that fade away'**
  String get trailCrystalDesc;

  /// No description provided for @trailDragonDesc.
  ///
  /// In en, this message translates to:
  /// **'Mystical dragon breath trail'**
  String get trailDragonDesc;

  /// No description provided for @coinPackSmall.
  ///
  /// In en, this message translates to:
  /// **'Starter Pack'**
  String get coinPackSmall;

  /// No description provided for @coinPackMedium.
  ///
  /// In en, this message translates to:
  /// **'Value Pack'**
  String get coinPackMedium;

  /// No description provided for @coinPackLarge.
  ///
  /// In en, this message translates to:
  /// **'Premium Pack'**
  String get coinPackLarge;

  /// No description provided for @coinPackMega.
  ///
  /// In en, this message translates to:
  /// **'Ultimate Pack'**
  String get coinPackMega;

  /// No description provided for @coinsAmount.
  ///
  /// In en, this message translates to:
  /// **'{coins} coins'**
  String coinsAmount(Object coins);

  /// No description provided for @coinsAmountBonus.
  ///
  /// In en, this message translates to:
  /// **'{coins} + {bonus} bonus'**
  String coinsAmountBonus(Object coins, Object bonus);

  /// No description provided for @boardSmall.
  ///
  /// In en, this message translates to:
  /// **'Small'**
  String get boardSmall;

  /// No description provided for @boardClassic.
  ///
  /// In en, this message translates to:
  /// **'Classic'**
  String get boardClassic;

  /// No description provided for @boardLarge.
  ///
  /// In en, this message translates to:
  /// **'Large'**
  String get boardLarge;

  /// No description provided for @boardHuge.
  ///
  /// In en, this message translates to:
  /// **'Huge'**
  String get boardHuge;

  /// No description provided for @boardEpic.
  ///
  /// In en, this message translates to:
  /// **'Epic'**
  String get boardEpic;

  /// No description provided for @boardMassive.
  ///
  /// In en, this message translates to:
  /// **'Massive'**
  String get boardMassive;

  /// No description provided for @boardUltimate.
  ///
  /// In en, this message translates to:
  /// **'Ultimate'**
  String get boardUltimate;

  /// No description provided for @boardSmallDesc.
  ///
  /// In en, this message translates to:
  /// **'Quick games, tight spaces'**
  String get boardSmallDesc;

  /// No description provided for @boardClassicDesc.
  ///
  /// In en, this message translates to:
  /// **'The original Snake experience'**
  String get boardClassicDesc;

  /// No description provided for @boardLargeDesc.
  ///
  /// In en, this message translates to:
  /// **'More room to grow'**
  String get boardLargeDesc;

  /// No description provided for @boardHugeDesc.
  ///
  /// In en, this message translates to:
  /// **'Maximum challenge and space'**
  String get boardHugeDesc;

  /// No description provided for @boardEpicDesc.
  ///
  /// In en, this message translates to:
  /// **'A big board for advanced players'**
  String get boardEpicDesc;

  /// No description provided for @boardMassiveDesc.
  ///
  /// In en, this message translates to:
  /// **'Enormous board for epic games'**
  String get boardMassiveDesc;

  /// No description provided for @boardUltimateDesc.
  ///
  /// In en, this message translates to:
  /// **'The largest possible board'**
  String get boardUltimateDesc;

  /// No description provided for @crashLabelSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get crashLabelSkip;

  /// No description provided for @crashLabelUntilTap.
  ///
  /// In en, this message translates to:
  /// **'Until Tap'**
  String get crashLabelUntilTap;

  /// No description provided for @tgmClassic.
  ///
  /// In en, this message translates to:
  /// **'Classic'**
  String get tgmClassic;

  /// No description provided for @tgmSpeedRun.
  ///
  /// In en, this message translates to:
  /// **'Speed Run'**
  String get tgmSpeedRun;

  /// No description provided for @tgmSurvival.
  ///
  /// In en, this message translates to:
  /// **'Survival'**
  String get tgmSurvival;

  /// No description provided for @tgmNoWalls.
  ///
  /// In en, this message translates to:
  /// **'No Walls'**
  String get tgmNoWalls;

  /// No description provided for @tgmPowerUpMadness.
  ///
  /// In en, this message translates to:
  /// **'Power-up Madness'**
  String get tgmPowerUpMadness;

  /// No description provided for @tgmPerfectGame.
  ///
  /// In en, this message translates to:
  /// **'Perfect Game'**
  String get tgmPerfectGame;

  /// No description provided for @tgmClassicDesc.
  ///
  /// In en, this message translates to:
  /// **'Standard Snake game rules'**
  String get tgmClassicDesc;

  /// No description provided for @tgmSpeedRunDesc.
  ///
  /// In en, this message translates to:
  /// **'Game speed increases rapidly'**
  String get tgmSpeedRunDesc;

  /// No description provided for @tgmSurvivalDesc.
  ///
  /// In en, this message translates to:
  /// **'Survive as long as possible'**
  String get tgmSurvivalDesc;

  /// No description provided for @tgmNoWallsDesc.
  ///
  /// In en, this message translates to:
  /// **'Snake wraps around screen edges'**
  String get tgmNoWallsDesc;

  /// No description provided for @tgmPowerUpMadnessDesc.
  ///
  /// In en, this message translates to:
  /// **'Frequent power-ups spawn'**
  String get tgmPowerUpMadnessDesc;

  /// No description provided for @tgmPerfectGameDesc.
  ///
  /// In en, this message translates to:
  /// **'No mistakes allowed - one hit ends game'**
  String get tgmPerfectGameDesc;

  /// No description provided for @ttDaily.
  ///
  /// In en, this message translates to:
  /// **'Daily Challenge'**
  String get ttDaily;

  /// No description provided for @ttWeekly.
  ///
  /// In en, this message translates to:
  /// **'Weekly Tournament'**
  String get ttWeekly;

  /// No description provided for @ttSpecial.
  ///
  /// In en, this message translates to:
  /// **'Special Event'**
  String get ttSpecial;

  /// No description provided for @tsUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get tsUpcoming;

  /// No description provided for @tsActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get tsActive;

  /// No description provided for @tsEnded.
  ///
  /// In en, this message translates to:
  /// **'Ended'**
  String get tsEnded;

  /// No description provided for @cdEasy.
  ///
  /// In en, this message translates to:
  /// **'Easy'**
  String get cdEasy;

  /// No description provided for @cdMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get cdMedium;

  /// No description provided for @cdHard.
  ///
  /// In en, this message translates to:
  /// **'Hard'**
  String get cdHard;

  /// No description provided for @usOnline.
  ///
  /// In en, this message translates to:
  /// **'Online'**
  String get usOnline;

  /// No description provided for @usOffline.
  ///
  /// In en, this message translates to:
  /// **'Offline'**
  String get usOffline;

  /// No description provided for @usPlaying.
  ///
  /// In en, this message translates to:
  /// **'Playing'**
  String get usPlaying;

  /// No description provided for @bprXpBoost.
  ///
  /// In en, this message translates to:
  /// **'XP Boost'**
  String get bprXpBoost;

  /// No description provided for @bprCoins.
  ///
  /// In en, this message translates to:
  /// **'Coins'**
  String get bprCoins;

  /// No description provided for @bprTheme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get bprTheme;

  /// No description provided for @bprSkin.
  ///
  /// In en, this message translates to:
  /// **'Snake Skin'**
  String get bprSkin;

  /// No description provided for @bprTrail.
  ///
  /// In en, this message translates to:
  /// **'Trail Effect'**
  String get bprTrail;

  /// No description provided for @bprPowerUp.
  ///
  /// In en, this message translates to:
  /// **'Power-Up'**
  String get bprPowerUp;

  /// No description provided for @bprTournamentEntry.
  ///
  /// In en, this message translates to:
  /// **'Tournament Entry'**
  String get bprTournamentEntry;

  /// No description provided for @bprTitle.
  ///
  /// In en, this message translates to:
  /// **'Player Title'**
  String get bprTitle;

  /// No description provided for @bprAvatar.
  ///
  /// In en, this message translates to:
  /// **'Avatar'**
  String get bprAvatar;

  /// No description provided for @bprSpecial.
  ///
  /// In en, this message translates to:
  /// **'Special Reward'**
  String get bprSpecial;

  /// No description provided for @bprnStarDust.
  ///
  /// In en, this message translates to:
  /// **'Star Dust'**
  String get bprnStarDust;

  /// No description provided for @bprnEnergyPack.
  ///
  /// In en, this message translates to:
  /// **'Energy Pack'**
  String get bprnEnergyPack;

  /// No description provided for @bprnBronzeEntry.
  ///
  /// In en, this message translates to:
  /// **'Bronze Entry'**
  String get bprnBronzeEntry;

  /// No description provided for @bprnSilverEntry.
  ///
  /// In en, this message translates to:
  /// **'Silver Entry'**
  String get bprnSilverEntry;

  /// No description provided for @bprnStargazer.
  ///
  /// In en, this message translates to:
  /// **'Stargazer'**
  String get bprnStargazer;

  /// No description provided for @bprnVoyager.
  ///
  /// In en, this message translates to:
  /// **'Voyager'**
  String get bprnVoyager;

  /// No description provided for @bprnNebulaTheme.
  ///
  /// In en, this message translates to:
  /// **'Nebula Theme'**
  String get bprnNebulaTheme;

  /// No description provided for @bprnStardustTrail.
  ///
  /// In en, this message translates to:
  /// **'Stardust Trail'**
  String get bprnStardustTrail;

  /// No description provided for @bprnLegendaryCrate.
  ///
  /// In en, this message translates to:
  /// **'Legendary Crate'**
  String get bprnLegendaryCrate;

  /// No description provided for @bprnMegaXp.
  ///
  /// In en, this message translates to:
  /// **'Mega XP'**
  String get bprnMegaXp;

  /// No description provided for @bprnCosmicCharge.
  ///
  /// In en, this message translates to:
  /// **'Cosmic Charge'**
  String get bprnCosmicCharge;

  /// No description provided for @bprnNovaBurst.
  ///
  /// In en, this message translates to:
  /// **'Nova Burst'**
  String get bprnNovaBurst;

  /// No description provided for @bprnGalaxySkin.
  ///
  /// In en, this message translates to:
  /// **'Galaxy Skin'**
  String get bprnGalaxySkin;

  /// No description provided for @bprnCrystalSerpent.
  ///
  /// In en, this message translates to:
  /// **'Crystal Serpent'**
  String get bprnCrystalSerpent;

  /// No description provided for @bprnPlasmaWake.
  ///
  /// In en, this message translates to:
  /// **'Plasma Wake'**
  String get bprnPlasmaWake;

  /// No description provided for @bprnCosmicAura.
  ///
  /// In en, this message translates to:
  /// **'Cosmic Aura'**
  String get bprnCosmicAura;

  /// No description provided for @bprnCyberpunkTheme.
  ///
  /// In en, this message translates to:
  /// **'Cyberpunk Theme'**
  String get bprnCyberpunkTheme;

  /// No description provided for @bprnCrystalTheme.
  ///
  /// In en, this message translates to:
  /// **'Crystal Theme'**
  String get bprnCrystalTheme;

  /// No description provided for @bprnSeasonTrophy.
  ///
  /// In en, this message translates to:
  /// **'Season Trophy'**
  String get bprnSeasonTrophy;

  /// No description provided for @bprnCosmicCrown.
  ///
  /// In en, this message translates to:
  /// **'Cosmic Crown'**
  String get bprnCosmicCrown;

  /// No description provided for @bprnCosmicLegend.
  ///
  /// In en, this message translates to:
  /// **'Cosmic Legend'**
  String get bprnCosmicLegend;

  /// No description provided for @bprnStarCommander.
  ///
  /// In en, this message translates to:
  /// **'Star Commander'**
  String get bprnStarCommander;

  /// No description provided for @bpRewardQtyCoins.
  ///
  /// In en, this message translates to:
  /// **'{quantity} Coins'**
  String bpRewardQtyCoins(Object quantity);

  /// No description provided for @bpRewardTypeQty.
  ///
  /// In en, this message translates to:
  /// **'{type} x{quantity}'**
  String bpRewardTypeQty(Object type, Object quantity);

  /// No description provided for @bpRewardDescFree.
  ///
  /// In en, this message translates to:
  /// **'Free {type} reward'**
  String bpRewardDescFree(Object type);

  /// No description provided for @bpRewardDescPremium.
  ///
  /// In en, this message translates to:
  /// **'Exclusive premium {type} reward'**
  String bpRewardDescPremium(Object type);

  /// No description provided for @insHowToPlay.
  ///
  /// In en, this message translates to:
  /// **'HOW TO PLAY'**
  String get insHowToPlay;

  /// No description provided for @insObjective.
  ///
  /// In en, this message translates to:
  /// **'OBJECTIVE'**
  String get insObjective;

  /// No description provided for @insObjectiveBody.
  ///
  /// In en, this message translates to:
  /// **'Eat to grow. A wall or your own body ends the run, and the snake gets faster the longer you last.'**
  String get insObjectiveBody;

  /// No description provided for @insControls.
  ///
  /// In en, this message translates to:
  /// **'CONTROLS'**
  String get insControls;

  /// No description provided for @insSwipeUp.
  ///
  /// In en, this message translates to:
  /// **'Swipe Up ↑'**
  String get insSwipeUp;

  /// No description provided for @insSwipeUpDesc.
  ///
  /// In en, this message translates to:
  /// **'Move snake up'**
  String get insSwipeUpDesc;

  /// No description provided for @insSwipeDown.
  ///
  /// In en, this message translates to:
  /// **'Swipe Down ↓'**
  String get insSwipeDown;

  /// No description provided for @insSwipeDownDesc.
  ///
  /// In en, this message translates to:
  /// **'Move snake down'**
  String get insSwipeDownDesc;

  /// No description provided for @insSwipeLeft.
  ///
  /// In en, this message translates to:
  /// **'Swipe Left ←'**
  String get insSwipeLeft;

  /// No description provided for @insSwipeLeftDesc.
  ///
  /// In en, this message translates to:
  /// **'Move snake left'**
  String get insSwipeLeftDesc;

  /// No description provided for @insSwipeRight.
  ///
  /// In en, this message translates to:
  /// **'Swipe Right →'**
  String get insSwipeRight;

  /// No description provided for @insSwipeRightDesc.
  ///
  /// In en, this message translates to:
  /// **'Move snake right'**
  String get insSwipeRightDesc;

  /// No description provided for @insArrowKeys.
  ///
  /// In en, this message translates to:
  /// **'Arrow keys'**
  String get insArrowKeys;

  /// No description provided for @insArrowKeysDesc.
  ///
  /// In en, this message translates to:
  /// **'Change direction'**
  String get insArrowKeysDesc;

  /// No description provided for @insWasd.
  ///
  /// In en, this message translates to:
  /// **'WASD'**
  String get insWasd;

  /// No description provided for @insWasdDesc.
  ///
  /// In en, this message translates to:
  /// **'Change direction'**
  String get insWasdDesc;

  /// No description provided for @insSpacebar.
  ///
  /// In en, this message translates to:
  /// **'Spacebar'**
  String get insSpacebar;

  /// No description provided for @insSpacebarDesc.
  ///
  /// In en, this message translates to:
  /// **'Pause/Resume game'**
  String get insSpacebarDesc;

  /// No description provided for @insFoodTypes.
  ///
  /// In en, this message translates to:
  /// **'FOOD TYPES'**
  String get insFoodTypes;

  /// No description provided for @insNormalFood.
  ///
  /// In en, this message translates to:
  /// **'Normal Food'**
  String get insNormalFood;

  /// No description provided for @insBonusFood.
  ///
  /// In en, this message translates to:
  /// **'Bonus Food'**
  String get insBonusFood;

  /// No description provided for @insSpecialFood.
  ///
  /// In en, this message translates to:
  /// **'Special Food'**
  String get insSpecialFood;

  /// No description provided for @insRules.
  ///
  /// In en, this message translates to:
  /// **'RULES'**
  String get insRules;

  /// No description provided for @insRule1.
  ///
  /// In en, this message translates to:
  /// **'Eat food to grow and score.'**
  String get insRule1;

  /// No description provided for @insRule2.
  ///
  /// In en, this message translates to:
  /// **'The snake speeds up as it grows and as you level up.'**
  String get insRule2;

  /// No description provided for @insRule3.
  ///
  /// In en, this message translates to:
  /// **'Hitting a wall or your own body ends the run.'**
  String get insRule3;

  /// No description provided for @insRule4.
  ///
  /// In en, this message translates to:
  /// **'No U-turns: the snake can\'t reverse into itself.'**
  String get insRule4;

  /// No description provided for @insRule5.
  ///
  /// In en, this message translates to:
  /// **'Crashed? REVIVE on the game-over screen brings you back: watch a short ad or pay coins before the timer runs out.'**
  String get insRule5;

  /// No description provided for @insProTips.
  ///
  /// In en, this message translates to:
  /// **'PRO TIPS'**
  String get insProTips;

  /// No description provided for @insTip1.
  ///
  /// In en, this message translates to:
  /// **'Early on, hug the edges and keep the middle open.'**
  String get insTip1;

  /// No description provided for @insTip2.
  ///
  /// In en, this message translates to:
  /// **'Think two turns ahead, not one.'**
  String get insTip2;

  /// No description provided for @insTip3.
  ///
  /// In en, this message translates to:
  /// **'Use Slow Motion to get out of tight spots.'**
  String get insTip3;

  /// No description provided for @insTip4.
  ///
  /// In en, this message translates to:
  /// **'Chain your bites: a ×3 combo triples every food.'**
  String get insTip4;

  /// No description provided for @dchClaimedReward.
  ///
  /// In en, this message translates to:
  /// **'Claimed {coins} coins and {xp} XP!'**
  String dchClaimedReward(Object coins, Object xp);

  /// No description provided for @dchClaimedCoins.
  ///
  /// In en, this message translates to:
  /// **'Claimed {coins} coins!'**
  String dchClaimedCoins(Object coins);

  /// No description provided for @dchWatchTo2x.
  ///
  /// In en, this message translates to:
  /// **'WATCH TO 2×'**
  String get dchWatchTo2x;

  /// No description provided for @dchDoubledBonus.
  ///
  /// In en, this message translates to:
  /// **'🎉 Doubled! +{coins} bonus coins!'**
  String dchDoubledBonus(Object coins);

  /// No description provided for @dchAllCompleteTitle.
  ///
  /// In en, this message translates to:
  /// **'All Challenges Complete!'**
  String get dchAllCompleteTitle;

  /// No description provided for @dchBonusClaimed.
  ///
  /// In en, this message translates to:
  /// **'Bonus reward claimed'**
  String get dchBonusClaimed;

  /// No description provided for @dchBonusPending.
  ///
  /// In en, this message translates to:
  /// **'Bonus reward pending — claim any challenge'**
  String get dchBonusPending;

  /// No description provided for @dchCheckBack.
  ///
  /// In en, this message translates to:
  /// **'Check back later for new daily challenges!'**
  String get dchCheckBack;

  /// No description provided for @dchAbout.
  ///
  /// In en, this message translates to:
  /// **'About Daily Challenges'**
  String get dchAbout;

  /// No description provided for @dchAbout1.
  ///
  /// In en, this message translates to:
  /// **'New challenges every day at midnight'**
  String get dchAbout1;

  /// No description provided for @dchAbout2.
  ///
  /// In en, this message translates to:
  /// **'Complete challenges to earn coins'**
  String get dchAbout2;

  /// No description provided for @dchAbout3.
  ///
  /// In en, this message translates to:
  /// **'Gain XP to level up your profile'**
  String get dchAbout3;

  /// No description provided for @dchAbout4.
  ///
  /// In en, this message translates to:
  /// **'Complete all 3 for a bonus reward!'**
  String get dchAbout4;

  /// No description provided for @dchAllBonusTitle.
  ///
  /// In en, this message translates to:
  /// **'All Challenges Bonus'**
  String get dchAllBonusTitle;

  /// No description provided for @dchAllBonusDesc.
  ///
  /// In en, this message translates to:
  /// **'Completed every daily challenge today.'**
  String get dchAllBonusDesc;

  /// No description provided for @wqNoQuests.
  ///
  /// In en, this message translates to:
  /// **'No weekly quests yet — check back Monday'**
  String get wqNoQuests;

  /// No description provided for @wqTitle.
  ///
  /// In en, this message translates to:
  /// **'Weekly Quests'**
  String get wqTitle;

  /// No description provided for @rvNotFound.
  ///
  /// In en, this message translates to:
  /// **'Replay not found'**
  String get rvNotFound;

  /// No description provided for @rvLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load replay'**
  String get rvLoadFailed;

  /// No description provided for @rvLoadingTitle.
  ///
  /// In en, this message translates to:
  /// **'Loading Replay...'**
  String get rvLoadingTitle;

  /// No description provided for @rvLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading replay...'**
  String get rvLoading;

  /// No description provided for @rvGoBack.
  ///
  /// In en, this message translates to:
  /// **'Go Back'**
  String get rvGoBack;

  /// No description provided for @rvScore.
  ///
  /// In en, this message translates to:
  /// **'Score'**
  String get rvScore;

  /// No description provided for @rvLevel.
  ///
  /// In en, this message translates to:
  /// **'Level'**
  String get rvLevel;

  /// No description provided for @rvFrame.
  ///
  /// In en, this message translates to:
  /// **'Frame'**
  String get rvFrame;

  /// No description provided for @rvTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get rvTime;

  /// No description provided for @rvNoFrameData.
  ///
  /// In en, this message translates to:
  /// **'No frame data'**
  String get rvNoFrameData;

  /// No description provided for @rvSpeedLabel.
  ///
  /// In en, this message translates to:
  /// **'Speed: '**
  String get rvSpeedLabel;

  /// No description provided for @rvAteFood.
  ///
  /// In en, this message translates to:
  /// **'🍎 Ate {type} food'**
  String rvAteFood(Object type);

  /// No description provided for @rvCollectedPowerUp.
  ///
  /// In en, this message translates to:
  /// **'⚡ Collected {type} power-up'**
  String rvCollectedPowerUp(Object type);

  /// No description provided for @unEmpty.
  ///
  /// In en, this message translates to:
  /// **'Username cannot be empty'**
  String get unEmpty;

  /// No description provided for @unSetFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to set username'**
  String get unSetFailed;

  /// No description provided for @unPickTitle.
  ///
  /// In en, this message translates to:
  /// **'Pick your username'**
  String get unPickTitle;

  /// No description provided for @unPickBody.
  ///
  /// In en, this message translates to:
  /// **'It\'s how you\'ll show up on the leaderboard. We\'ve picked one for you — keep it or change it.'**
  String get unPickBody;

  /// No description provided for @unLabel.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get unLabel;

  /// No description provided for @unSaving.
  ///
  /// In en, this message translates to:
  /// **'SAVING...'**
  String get unSaving;

  /// No description provided for @unContinue.
  ///
  /// In en, this message translates to:
  /// **'CONTINUE'**
  String get unContinue;

  /// No description provided for @unChangeAnytime.
  ///
  /// In en, this message translates to:
  /// **'You can change this anytime in Settings.'**
  String get unChangeAnytime;

  /// No description provided for @unMinLength.
  ///
  /// In en, this message translates to:
  /// **'Username must be at least {min} characters long'**
  String unMinLength(Object min);

  /// No description provided for @unMaxLength.
  ///
  /// In en, this message translates to:
  /// **'Username must be no more than {max} characters long'**
  String unMaxLength(Object max);

  /// No description provided for @unPattern.
  ///
  /// In en, this message translates to:
  /// **'Username must start with a letter and contain only letters, numbers, and underscores'**
  String get unPattern;

  /// No description provided for @unReserved.
  ///
  /// In en, this message translates to:
  /// **'This username is reserved and cannot be used'**
  String get unReserved;

  /// No description provided for @unTaken.
  ///
  /// In en, this message translates to:
  /// **'This username is already taken'**
  String get unTaken;

  /// No description provided for @unUpdateFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to update username'**
  String get unUpdateFailed;

  /// No description provided for @pcVersionLine.
  ///
  /// In en, this message translates to:
  /// **'Version {version} · please review and accept to continue'**
  String pcVersionLine(Object version);

  /// No description provided for @pcTabPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get pcTabPrivacy;

  /// No description provided for @pcTabTerms.
  ///
  /// In en, this message translates to:
  /// **'Terms of Use'**
  String get pcTabTerms;

  /// No description provided for @pcAgree.
  ///
  /// In en, this message translates to:
  /// **'I have read and agree to the updated Privacy Policy and Terms of Use'**
  String get pcAgree;

  /// No description provided for @pcContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get pcContinue;

  /// No description provided for @lgAvailableAt.
  ///
  /// In en, this message translates to:
  /// **'This document is available at {url}.'**
  String lgAvailableAt(Object url);

  /// No description provided for @lgUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This document is currently unavailable. Please try again later.'**
  String get lgUnavailable;

  /// No description provided for @auTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign up to make purchases'**
  String get auTitle;

  /// No description provided for @auBody.
  ///
  /// In en, this message translates to:
  /// **'Guest accounts can play and save progress locally, but cannot buy items or subscribe. Link an account to unlock purchases — your existing coins, cosmetics, and high scores stay attached.'**
  String get auBody;

  /// Title of the sign-in sheet opened from Settings / Profile (no purchase involved).
  ///
  /// In en, this message translates to:
  /// **'Save your progress'**
  String get auSignInTitle;

  /// No description provided for @auSignInBody.
  ///
  /// In en, this message translates to:
  /// **'Link an account to keep your coins, cosmetics and high scores safe and play on any device. Nothing you have now is lost.'**
  String get auSignInBody;

  /// No description provided for @auApple.
  ///
  /// In en, this message translates to:
  /// **'Continue with Apple'**
  String get auApple;

  /// No description provided for @auAppleSub.
  ///
  /// In en, this message translates to:
  /// **'Sign in with your Apple ID. Your email can stay private.'**
  String get auAppleSub;

  /// No description provided for @auGoogle.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get auGoogle;

  /// No description provided for @auGoogleSub.
  ///
  /// In en, this message translates to:
  /// **'Fastest option. Sign in with your Google account.'**
  String get auGoogleSub;

  /// No description provided for @auLinked.
  ///
  /// In en, this message translates to:
  /// **'Account linked. You can now make purchases.'**
  String get auLinked;

  /// No description provided for @auEmail.
  ///
  /// In en, this message translates to:
  /// **'Create an Email Account'**
  String get auEmail;

  /// No description provided for @auEmailSub.
  ///
  /// In en, this message translates to:
  /// **'Use any email and a password you choose. Restore on any device.'**
  String get auEmailSub;

  /// No description provided for @auNotNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get auNotNow;

  /// No description provided for @auErrCredentialInUse.
  ///
  /// In en, this message translates to:
  /// **'That credential is already linked to another account. Try signing in with it instead.'**
  String get auErrCredentialInUse;

  /// No description provided for @auErrAlreadyLinked.
  ///
  /// In en, this message translates to:
  /// **'This account is already linked.'**
  String get auErrAlreadyLinked;

  /// No description provided for @auErrRequiresRecentLogin.
  ///
  /// In en, this message translates to:
  /// **'For security, sign in again before linking.'**
  String get auErrRequiresRecentLogin;

  /// No description provided for @auErrNetwork.
  ///
  /// In en, this message translates to:
  /// **'Network error. Check your connection.'**
  String get auErrNetwork;

  /// No description provided for @auErrGeneric.
  ///
  /// In en, this message translates to:
  /// **'Linking failed. Please try again.'**
  String get auErrGeneric;

  /// No description provided for @sroSettingUpTitle.
  ///
  /// In en, this message translates to:
  /// **'Setting up your account…'**
  String get sroSettingUpTitle;

  /// No description provided for @sroSettingUpBody.
  ///
  /// In en, this message translates to:
  /// **'Getting things ready for your first session. This only happens once.'**
  String get sroSettingUpBody;

  /// No description provided for @sroLoadingTitle.
  ///
  /// In en, this message translates to:
  /// **'Loading your previous data…'**
  String get sroLoadingTitle;

  /// No description provided for @sroLoadingBody.
  ///
  /// In en, this message translates to:
  /// **'Fetching your stats, achievements, coins, and unlocks from the cloud.'**
  String get sroLoadingBody;

  /// No description provided for @sroRestoringTitle.
  ///
  /// In en, this message translates to:
  /// **'Restoring your progress…'**
  String get sroRestoringTitle;

  /// No description provided for @sroRestoringBody.
  ///
  /// In en, this message translates to:
  /// **'Applying everything to this device. Don\'t close the app.'**
  String get sroRestoringBody;

  /// No description provided for @sroDoneTitle.
  ///
  /// In en, this message translates to:
  /// **'All set!'**
  String get sroDoneTitle;

  /// No description provided for @sroDoneBody.
  ///
  /// In en, this message translates to:
  /// **'Your progress has been restored.'**
  String get sroDoneBody;

  /// No description provided for @sroFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t restore your data'**
  String get sroFailedTitle;

  /// No description provided for @sroFailedBody.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t reach the cloud just now. Check your internet connection and try again. You can also continue without restoring — we\'ll retry the next time you open the app.'**
  String get sroFailedBody;

  /// No description provided for @sroTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try Again'**
  String get sroTryAgain;

  /// No description provided for @sroContinueAnyway.
  ///
  /// In en, this message translates to:
  /// **'Continue Anyway'**
  String get sroContinueAnyway;

  /// No description provided for @ssiOfflinePending.
  ///
  /// In en, this message translates to:
  /// **'Offline - Changes will sync when connected'**
  String get ssiOfflinePending;

  /// No description provided for @ssiSyncing.
  ///
  /// In en, this message translates to:
  /// **'Syncing...'**
  String get ssiSyncing;

  /// No description provided for @ssiAllSynced.
  ///
  /// In en, this message translates to:
  /// **'All data synced'**
  String get ssiAllSynced;

  /// No description provided for @ssiFailedCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 item failed to sync} other{{count} items failed to sync}}'**
  String ssiFailedCount(num count);

  /// No description provided for @ssiPendingCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 item pending sync} other{{count} items pending sync}}'**
  String ssiPendingCount(num count);

  /// No description provided for @ssiOffline.
  ///
  /// In en, this message translates to:
  /// **'Offline'**
  String get ssiOffline;

  /// No description provided for @rvoLoadingAd.
  ///
  /// In en, this message translates to:
  /// **'Loading ad…'**
  String get rvoLoadingAd;

  /// No description provided for @tbTimesUp.
  ///
  /// In en, this message translates to:
  /// **'TIME\'S UP!'**
  String get tbTimesUp;

  /// No description provided for @tbKeepGoing.
  ///
  /// In en, this message translates to:
  /// **'Keep going · {seconds}s'**
  String tbKeepGoing(Object seconds);

  /// No description provided for @tbWatchAd.
  ///
  /// In en, this message translates to:
  /// **'Watch ad — +{seconds}s'**
  String tbWatchAd(Object seconds);

  /// No description provided for @tbEndRun.
  ///
  /// In en, this message translates to:
  /// **'End run'**
  String get tbEndRun;

  /// No description provided for @dbTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily Bonus'**
  String get dbTitle;

  /// No description provided for @dbClaimToday.
  ///
  /// In en, this message translates to:
  /// **'Claim your daily reward!'**
  String get dbClaimToday;

  /// No description provided for @dbComeBack.
  ///
  /// In en, this message translates to:
  /// **'Come back tomorrow!'**
  String get dbComeBack;

  /// No description provided for @dbDayChip.
  ///
  /// In en, this message translates to:
  /// **'D{day}'**
  String dbDayChip(Object day);

  /// No description provided for @dbTodaysReward.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Reward'**
  String get dbTodaysReward;

  /// No description provided for @dbAlreadyClaimed.
  ///
  /// In en, this message translates to:
  /// **'Already claimed today'**
  String get dbAlreadyClaimed;

  /// No description provided for @dbClaim.
  ///
  /// In en, this message translates to:
  /// **'CLAIM REWARD'**
  String get dbClaim;

  /// No description provided for @dbClaim2x.
  ///
  /// In en, this message translates to:
  /// **'CLAIM 2× — WATCH AD'**
  String get dbClaim2x;

  /// No description provided for @npPrimerTitle.
  ///
  /// In en, this message translates to:
  /// **'Don\'t miss out!'**
  String get npPrimerTitle;

  /// No description provided for @npPrimerBody.
  ///
  /// In en, this message translates to:
  /// **'We only send a couple of notifications a day — your daily challenge reminder and special events.\n\nNo spam, promise. 🐍'**
  String get npPrimerBody;

  /// No description provided for @npMaybeLater.
  ///
  /// In en, this message translates to:
  /// **'Maybe later'**
  String get npMaybeLater;

  /// No description provided for @npAllSet.
  ///
  /// In en, this message translates to:
  /// **'🎉 You\'re all set!'**
  String get npAllSet;

  /// No description provided for @npTurnOn.
  ///
  /// In en, this message translates to:
  /// **'Turn on'**
  String get npTurnOn;

  /// No description provided for @npSoftTitle.
  ///
  /// In en, this message translates to:
  /// **'Stay in the loop?'**
  String get npSoftTitle;

  /// No description provided for @npSoftBody.
  ///
  /// In en, this message translates to:
  /// **'Turn on notifications and we\'ll remind you about your daily challenges and streaks — plus the big stuff like FREE Premium giveaways and special events.\n\nJust a couple a day, no spam. 🐍'**
  String get npSoftBody;

  /// No description provided for @npNotNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get npNotNow;

  /// No description provided for @npEnable.
  ///
  /// In en, this message translates to:
  /// **'Enable notifications'**
  String get npEnable;

  /// No description provided for @aroUnlocked.
  ///
  /// In en, this message translates to:
  /// **'ACHIEVEMENT UNLOCKED'**
  String get aroUnlocked;

  /// No description provided for @aroTapToContinue.
  ///
  /// In en, this message translates to:
  /// **'Tap to continue'**
  String get aroTapToContinue;

  /// No description provided for @aroSkip.
  ///
  /// In en, this message translates to:
  /// **'SKIP'**
  String get aroSkip;

  /// No description provided for @aroSkipCount.
  ///
  /// In en, this message translates to:
  /// **'SKIP ({count})'**
  String aroSkipCount(Object count);

  /// No description provided for @luLevelUp.
  ///
  /// In en, this message translates to:
  /// **'LEVEL UP!'**
  String get luLevelUp;

  /// No description provided for @luReached.
  ///
  /// In en, this message translates to:
  /// **'You reached Level {level}'**
  String luReached(Object level);

  /// No description provided for @luNice.
  ///
  /// In en, this message translates to:
  /// **'NICE'**
  String get luNice;

  /// No description provided for @cfTapContinue.
  ///
  /// In en, this message translates to:
  /// **'Tap anywhere to continue'**
  String get cfTapContinue;

  /// No description provided for @cfTapSkip.
  ///
  /// In en, this message translates to:
  /// **'Tap anywhere to skip'**
  String get cfTapSkip;

  /// No description provided for @xgTitle.
  ///
  /// In en, this message translates to:
  /// **'Exit Game?'**
  String get xgTitle;

  /// No description provided for @xgBody.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to exit? Your current progress will be lost.'**
  String get xgBody;

  /// No description provided for @xgExit.
  ///
  /// In en, this message translates to:
  /// **'Exit'**
  String get xgExit;

  /// No description provided for @rgTitle.
  ///
  /// In en, this message translates to:
  /// **'Restart Game?'**
  String get rgTitle;

  /// No description provided for @rgBody.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to start over? Your current run will be scrapped.'**
  String get rgBody;

  /// No description provided for @rgRestart.
  ///
  /// In en, this message translates to:
  /// **'Restart'**
  String get rgRestart;

  /// No description provided for @ccTitle.
  ///
  /// In en, this message translates to:
  /// **'How do you want to play?'**
  String get ccTitle;

  /// No description provided for @ccBody.
  ///
  /// In en, this message translates to:
  /// **'Pick one — you can change it anytime in Settings → Controls.'**
  String get ccBody;

  /// No description provided for @ccSwipe.
  ///
  /// In en, this message translates to:
  /// **'Swipe Gestures'**
  String get ccSwipe;

  /// No description provided for @ccSwipeSub.
  ///
  /// In en, this message translates to:
  /// **'Swipe anywhere on the board to turn.'**
  String get ccSwipeSub;

  /// No description provided for @ccDpad.
  ///
  /// In en, this message translates to:
  /// **'D-Pad Controls'**
  String get ccDpad;

  /// No description provided for @ccDpadSub.
  ///
  /// In en, this message translates to:
  /// **'On-screen directional buttons.'**
  String get ccDpadSub;

  /// No description provided for @rcCoinsAdded.
  ///
  /// In en, this message translates to:
  /// **'🎉 +{coins} coins added to your wallet!'**
  String rcCoinsAdded(Object coins);

  /// No description provided for @rcWatchAd.
  ///
  /// In en, this message translates to:
  /// **'Watch an ad — +{coins} coins'**
  String rcWatchAd(Object coins);

  /// No description provided for @rcNoAd.
  ///
  /// In en, this message translates to:
  /// **'No ad available right now'**
  String get rcNoAd;

  /// No description provided for @raOptIn.
  ///
  /// In en, this message translates to:
  /// **'Opt-in — watch to earn'**
  String get raOptIn;

  /// No description provided for @compassSemantics.
  ///
  /// In en, this message translates to:
  /// **'Swipe direction indicator'**
  String get compassSemantics;

  /// No description provided for @homeBonusDoubled.
  ///
  /// In en, this message translates to:
  /// **'🎉 Daily bonus doubled — +{coins} bonus coins!'**
  String homeBonusDoubled(Object coins);

  /// No description provided for @nsNewNotification.
  ///
  /// In en, this message translates to:
  /// **'You have a new notification'**
  String get nsNewNotification;

  /// No description provided for @nsAchievementUnlocked.
  ///
  /// In en, this message translates to:
  /// **'🏆 Achievement Unlocked!'**
  String get nsAchievementUnlocked;

  /// No description provided for @nsDailyReminderTitle.
  ///
  /// In en, this message translates to:
  /// **'🐍 Time to play Snake Classic!'**
  String get nsDailyReminderTitle;

  /// No description provided for @nsDailyReminderBody.
  ///
  /// In en, this message translates to:
  /// **'Complete your daily challenge and climb the leaderboard!'**
  String get nsDailyReminderBody;

  /// No description provided for @mpErrMatchmaking.
  ///
  /// In en, this message translates to:
  /// **'Matchmaking failed. Please try again.'**
  String get mpErrMatchmaking;

  /// No description provided for @mpErrCreateFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to create game'**
  String get mpErrCreateFailed;

  /// No description provided for @mpErrJoinFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to join game. Game might be full or not exist.'**
  String get mpErrJoinFailed;

  /// No description provided for @mpErrReadyFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to update ready status'**
  String get mpErrReadyFailed;

  /// No description provided for @mpErrStartFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to start game'**
  String get mpErrStartFailed;

  /// No description provided for @mpErrStartTimeout.
  ///
  /// In en, this message translates to:
  /// **'Start game timed out. Please try again.'**
  String get mpErrStartTimeout;

  /// No description provided for @mpErrReconnectFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not reconnect to the match.'**
  String get mpErrReconnectFailed;

  /// No description provided for @mpErrConnectionLost.
  ///
  /// In en, this message translates to:
  /// **'Connection lost — the match could not be resumed.'**
  String get mpErrConnectionLost;

  /// No description provided for @mpErrMatchEndedAway.
  ///
  /// In en, this message translates to:
  /// **'The match ended while you were away.'**
  String get mpErrMatchEndedAway;

  /// No description provided for @mpErrWaitingReady.
  ///
  /// In en, this message translates to:
  /// **'Waiting for all players to be ready'**
  String get mpErrWaitingReady;

  /// No description provided for @mpErrOnlyHost.
  ///
  /// In en, this message translates to:
  /// **'Only the host can start the game'**
  String get mpErrOnlyHost;

  /// No description provided for @mpErrSessionExpired.
  ///
  /// In en, this message translates to:
  /// **'Game session expired. Please create a new game'**
  String get mpErrSessionExpired;

  /// No description provided for @mpErrAlreadyStarted.
  ///
  /// In en, this message translates to:
  /// **'This game has already started'**
  String get mpErrAlreadyStarted;

  /// No description provided for @mpErrNeedTwoPlayers.
  ///
  /// In en, this message translates to:
  /// **'Matches need exactly 2 players'**
  String get mpErrNeedTwoPlayers;

  /// No description provided for @mpErrSignIn.
  ///
  /// In en, this message translates to:
  /// **'Please sign in to play multiplayer'**
  String get mpErrSignIn;

  /// No description provided for @mpErrReconnectExpired.
  ///
  /// In en, this message translates to:
  /// **'Reconnection time expired'**
  String get mpErrReconnectExpired;

  /// No description provided for @mpErrCheckInternet.
  ///
  /// In en, this message translates to:
  /// **'Connection lost. Please check your internet'**
  String get mpErrCheckInternet;

  /// No description provided for @mpErrUnableJoin.
  ///
  /// In en, this message translates to:
  /// **'Unable to join room. Please try again'**
  String get mpErrUnableJoin;

  /// No description provided for @mpErrGeneric.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again'**
  String get mpErrGeneric;

  /// No description provided for @stDurSeconds.
  ///
  /// In en, this message translates to:
  /// **'{s}s'**
  String stDurSeconds(Object s);

  /// No description provided for @stDurMinutes.
  ///
  /// In en, this message translates to:
  /// **'{m}m'**
  String stDurMinutes(Object m);

  /// No description provided for @stDurHours.
  ///
  /// In en, this message translates to:
  /// **'{h}h'**
  String stDurHours(Object h);

  /// No description provided for @stDurMinSec.
  ///
  /// In en, this message translates to:
  /// **'{m}m {s}s'**
  String stDurMinSec(Object m, Object s);

  /// No description provided for @stDurHourMin.
  ///
  /// In en, this message translates to:
  /// **'{h}h {m}m'**
  String stDurHourMin(Object h, Object m);

  /// No description provided for @wqClaimable.
  ///
  /// In en, this message translates to:
  /// **'{count} claimable'**
  String wqClaimable(Object count);

  /// No description provided for @wqClaimToast.
  ///
  /// In en, this message translates to:
  /// **'+{coins} coins, +{xp} BP XP'**
  String wqClaimToast(Object coins, Object xp);

  /// No description provided for @insPoints10.
  ///
  /// In en, this message translates to:
  /// **'10 points'**
  String get insPoints10;

  /// No description provided for @insPoints25.
  ///
  /// In en, this message translates to:
  /// **'25 points'**
  String get insPoints25;

  /// No description provided for @insPoints50.
  ///
  /// In en, this message translates to:
  /// **'50 points'**
  String get insPoints50;

  /// No description provided for @unRules.
  ///
  /// In en, this message translates to:
  /// **'• 3-20 characters\n• Must start with a letter\n• Letters, numbers, and underscores only'**
  String get unRules;

  /// No description provided for @dcTitleScoreEasy.
  ///
  /// In en, this message translates to:
  /// **'Beginner Score'**
  String get dcTitleScoreEasy;

  /// No description provided for @dcTitleScoreMedium.
  ///
  /// In en, this message translates to:
  /// **'Skilled Player'**
  String get dcTitleScoreMedium;

  /// No description provided for @dcTitleScoreHard.
  ///
  /// In en, this message translates to:
  /// **'Score Master'**
  String get dcTitleScoreHard;

  /// No description provided for @dcTitleFoodEasy.
  ///
  /// In en, this message translates to:
  /// **'Hungry Snake'**
  String get dcTitleFoodEasy;

  /// No description provided for @dcTitleFoodMedium.
  ///
  /// In en, this message translates to:
  /// **'Feast Mode'**
  String get dcTitleFoodMedium;

  /// No description provided for @dcTitleFoodHard.
  ///
  /// In en, this message translates to:
  /// **'Insatiable'**
  String get dcTitleFoodHard;

  /// No description provided for @dcTitleSurvivalEasy.
  ///
  /// In en, this message translates to:
  /// **'Survivor'**
  String get dcTitleSurvivalEasy;

  /// No description provided for @dcTitleSurvivalMedium.
  ///
  /// In en, this message translates to:
  /// **'Endurance'**
  String get dcTitleSurvivalMedium;

  /// No description provided for @dcTitleSurvivalHard.
  ///
  /// In en, this message translates to:
  /// **'Immortal'**
  String get dcTitleSurvivalHard;

  /// No description provided for @dcTitleGamesEasy.
  ///
  /// In en, this message translates to:
  /// **'Casual Player'**
  String get dcTitleGamesEasy;

  /// No description provided for @dcTitleGamesMedium.
  ///
  /// In en, this message translates to:
  /// **'Dedicated'**
  String get dcTitleGamesMedium;

  /// No description provided for @dcTitleGamesHard.
  ///
  /// In en, this message translates to:
  /// **'Snake Addict'**
  String get dcTitleGamesHard;

  /// No description provided for @dcTitleModeEasy.
  ///
  /// In en, this message translates to:
  /// **'Classic Lover'**
  String get dcTitleModeEasy;

  /// No description provided for @dcTitleModeMedium.
  ///
  /// In en, this message translates to:
  /// **'Zen Master'**
  String get dcTitleModeMedium;

  /// No description provided for @dcTitleModeHard.
  ///
  /// In en, this message translates to:
  /// **'Speed Demon'**
  String get dcTitleModeHard;

  /// No description provided for @dcDescScore.
  ///
  /// In en, this message translates to:
  /// **'Score at least {target} points in a single game'**
  String dcDescScore(Object target);

  /// No description provided for @dcDescFood.
  ///
  /// In en, this message translates to:
  /// **'Eat {target} foods today'**
  String dcDescFood(Object target);

  /// No description provided for @dcDescSurvival.
  ///
  /// In en, this message translates to:
  /// **'Survive for {target} seconds in a single game'**
  String dcDescSurvival(Object target);

  /// No description provided for @dcDescGames.
  ///
  /// In en, this message translates to:
  /// **'{target, plural, one{Play 1 game today} other{Play {target} games today}}'**
  String dcDescGames(num target);

  /// Game over rewards block: the run earned coins (already added to the balance) but no challenge reward is claimable
  ///
  /// In en, this message translates to:
  /// **'added to your coins · keep playing'**
  String get lbGoCoinsBanked;

  /// Home Daily tile subtitle, short form that fits a 360dp tile: time until reset, then coins left to earn; ¢ = coins
  ///
  /// In en, this message translates to:
  /// **'{time} · +{coins}¢'**
  String lbHomeDailySubShort(String time, String coins);

  /// Daily challenge: play N games of a mode. {mode} is the full localized mode name ('Zen Mode', 'Classic'), so do not add a word for 'mode' around it
  ///
  /// In en, this message translates to:
  /// **'{target, plural, one{Play 1 game in {mode}} other{Play {target} games in {mode}}}'**
  String dcDescMode(num target, Object mode);

  /// No description provided for @wqTitleScoreEasy.
  ///
  /// In en, this message translates to:
  /// **'Weekly Warmup'**
  String get wqTitleScoreEasy;

  /// No description provided for @wqTitleScoreMedium.
  ///
  /// In en, this message translates to:
  /// **'Sharper Reflexes'**
  String get wqTitleScoreMedium;

  /// No description provided for @wqTitleScoreHard.
  ///
  /// In en, this message translates to:
  /// **'Score Champion'**
  String get wqTitleScoreHard;

  /// No description provided for @wqTitleFoodEasy.
  ///
  /// In en, this message translates to:
  /// **'Weekly Snacker'**
  String get wqTitleFoodEasy;

  /// No description provided for @wqTitleFoodMedium.
  ///
  /// In en, this message translates to:
  /// **'Voracious'**
  String get wqTitleFoodMedium;

  /// No description provided for @wqTitleFoodHard.
  ///
  /// In en, this message translates to:
  /// **'Bottomless'**
  String get wqTitleFoodHard;

  /// No description provided for @wqTitleGamesEasy.
  ///
  /// In en, this message translates to:
  /// **'Five-a-Week'**
  String get wqTitleGamesEasy;

  /// No description provided for @wqTitleGamesMedium.
  ///
  /// In en, this message translates to:
  /// **'Routine Hatched'**
  String get wqTitleGamesMedium;

  /// No description provided for @wqTitleGamesHard.
  ///
  /// In en, this message translates to:
  /// **'Marathon Hatcher'**
  String get wqTitleGamesHard;

  /// No description provided for @wqTitleSurvivalEasy.
  ///
  /// In en, this message translates to:
  /// **'Two-Minute Slither'**
  String get wqTitleSurvivalEasy;

  /// No description provided for @wqTitleSurvivalMedium.
  ///
  /// In en, this message translates to:
  /// **'Five-Minute Slither'**
  String get wqTitleSurvivalMedium;

  /// No description provided for @wqTitleSurvivalHard.
  ///
  /// In en, this message translates to:
  /// **'Ten-Minute Slither'**
  String get wqTitleSurvivalHard;

  /// No description provided for @wqTitleTournament.
  ///
  /// In en, this message translates to:
  /// **'Tournament Regular'**
  String get wqTitleTournament;

  /// No description provided for @wqTitleDailyEasy.
  ///
  /// In en, this message translates to:
  /// **'Daily Doer'**
  String get wqTitleDailyEasy;

  /// No description provided for @wqTitleDailyMedium.
  ///
  /// In en, this message translates to:
  /// **'Daily Adept'**
  String get wqTitleDailyMedium;

  /// No description provided for @wqDescScore.
  ///
  /// In en, this message translates to:
  /// **'Score {target} in a single game'**
  String wqDescScore(Object target);

  /// No description provided for @wqDescFood.
  ///
  /// In en, this message translates to:
  /// **'Eat {target} foods this week'**
  String wqDescFood(Object target);

  /// No description provided for @wqDescGames.
  ///
  /// In en, this message translates to:
  /// **'Play {target} games this week'**
  String wqDescGames(Object target);

  /// No description provided for @wqDescSurvival.
  ///
  /// In en, this message translates to:
  /// **'Survive {target}s in a single game'**
  String wqDescSurvival(Object target);

  /// No description provided for @wqDescTournament.
  ///
  /// In en, this message translates to:
  /// **'{target, plural, one{Play 1 tournament game} other{Play {target} tournament games}}'**
  String wqDescTournament(num target);

  /// No description provided for @wqDescDaily.
  ///
  /// In en, this message translates to:
  /// **'Complete {target} daily challenges this week'**
  String wqDescDaily(Object target);

  /// No description provided for @tnNameDaily.
  ///
  /// In en, this message translates to:
  /// **'Daily Challenge - {date}'**
  String tnNameDaily(Object date);

  /// No description provided for @tnNameWeekly.
  ///
  /// In en, this message translates to:
  /// **'Weekly Championship - Week {week}'**
  String tnNameWeekly(Object week);

  /// No description provided for @tnNameMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly Grand Prix - {monthYear}'**
  String tnNameMonthly(Object monthYear);

  /// No description provided for @tnDescDaily.
  ///
  /// In en, this message translates to:
  /// **'Compete for the highest score in today\'s 24-hour challenge! Top players win coins and glory.'**
  String get tnDescDaily;

  /// No description provided for @tnDescWeekly.
  ///
  /// In en, this message translates to:
  /// **'The ultimate weekly showdown! Compete against the best players for massive rewards.'**
  String get tnDescWeekly;

  /// No description provided for @tnDescMonthly.
  ///
  /// In en, this message translates to:
  /// **'The biggest tournament of the month! Prove you\'re the ultimate Snake master.'**
  String get tnDescMonthly;

  /// No description provided for @tnRewardRank.
  ///
  /// In en, this message translates to:
  /// **'Rank {rank}'**
  String tnRewardRank(Object rank);

  /// No description provided for @tnRewardCoinDesc.
  ///
  /// In en, this message translates to:
  /// **'Coin reward for rank {rank}'**
  String tnRewardCoinDesc(Object rank);

  /// No description provided for @achTitleScore1500.
  ///
  /// In en, this message translates to:
  /// **'Momentum'**
  String get achTitleScore1500;

  /// No description provided for @achDescScore1500.
  ///
  /// In en, this message translates to:
  /// **'Score 1,500 points in a single game'**
  String get achDescScore1500;

  /// No description provided for @achTitleScore3000.
  ///
  /// In en, this message translates to:
  /// **'On a Tear'**
  String get achTitleScore3000;

  /// No description provided for @achDescScore3000.
  ///
  /// In en, this message translates to:
  /// **'Score 3,000 points in a single game'**
  String get achDescScore3000;

  /// No description provided for @achTitleScore7500.
  ///
  /// In en, this message translates to:
  /// **'Unrelenting'**
  String get achTitleScore7500;

  /// No description provided for @achDescScore7500.
  ///
  /// In en, this message translates to:
  /// **'Score 7,500 points in a single game'**
  String get achDescScore7500;

  /// No description provided for @achTitleScore15000.
  ///
  /// In en, this message translates to:
  /// **'Apex Hunter'**
  String get achTitleScore15000;

  /// No description provided for @achDescScore15000.
  ///
  /// In en, this message translates to:
  /// **'Score 15,000 points in a single game'**
  String get achDescScore15000;

  /// No description provided for @achTitleScore35000.
  ///
  /// In en, this message translates to:
  /// **'Machine Mind'**
  String get achTitleScore35000;

  /// No description provided for @achDescScore35000.
  ///
  /// In en, this message translates to:
  /// **'Score 35,000 points in a single game'**
  String get achDescScore35000;

  /// No description provided for @achTitleScore75000.
  ///
  /// In en, this message translates to:
  /// **'Beyond Mortal'**
  String get achTitleScore75000;

  /// No description provided for @achDescScore75000.
  ///
  /// In en, this message translates to:
  /// **'Score 75,000 points in a single game'**
  String get achDescScore75000;

  /// No description provided for @achTitleScore250000.
  ///
  /// In en, this message translates to:
  /// **'Quarter Million'**
  String get achTitleScore250000;

  /// No description provided for @achDescScore250000.
  ///
  /// In en, this message translates to:
  /// **'Score 250,000 points in a single game'**
  String get achDescScore250000;

  /// No description provided for @achTitleBeyondTime.
  ///
  /// In en, this message translates to:
  /// **'Beyond Time'**
  String get achTitleBeyondTime;

  /// No description provided for @achDescBeyondTime.
  ///
  /// In en, this message translates to:
  /// **'Survive 45 minutes in a single game'**
  String get achDescBeyondTime;

  /// No description provided for @achTitleHourbound.
  ///
  /// In en, this message translates to:
  /// **'Hourbound'**
  String get achTitleHourbound;

  /// No description provided for @achDescHourbound.
  ///
  /// In en, this message translates to:
  /// **'Survive a full hour in a single game'**
  String get achDescHourbound;

  /// No description provided for @achTitleSnakeDevotee.
  ///
  /// In en, this message translates to:
  /// **'Snake Devotee'**
  String get achTitleSnakeDevotee;

  /// No description provided for @achDescSnakeDevotee.
  ///
  /// In en, this message translates to:
  /// **'Play 2,500 games'**
  String get achDescSnakeDevotee;

  /// No description provided for @achTitleTenThousandClub.
  ///
  /// In en, this message translates to:
  /// **'Ten Thousand Club'**
  String get achTitleTenThousandClub;

  /// No description provided for @achDescTenThousandClub.
  ///
  /// In en, this message translates to:
  /// **'Play 10,000 games'**
  String get achDescTenThousandClub;

  /// No description provided for @achTitleZenVeteran.
  ///
  /// In en, this message translates to:
  /// **'Zen Veteran'**
  String get achTitleZenVeteran;

  /// No description provided for @achDescZenVeteran.
  ///
  /// In en, this message translates to:
  /// **'Finish 100 Zen games'**
  String get achDescZenVeteran;

  /// No description provided for @achTitleSpeedVeteran.
  ///
  /// In en, this message translates to:
  /// **'Speed Veteran'**
  String get achTitleSpeedVeteran;

  /// No description provided for @achDescSpeedVeteran.
  ///
  /// In en, this message translates to:
  /// **'Finish 100 Speed Challenge games'**
  String get achDescSpeedVeteran;

  /// No description provided for @achTitleMultifoodVeteran.
  ///
  /// In en, this message translates to:
  /// **'MultiFood Veteran'**
  String get achTitleMultifoodVeteran;

  /// No description provided for @achDescMultifoodVeteran.
  ///
  /// In en, this message translates to:
  /// **'Finish 100 MultiFood games'**
  String get achDescMultifoodVeteran;

  /// No description provided for @achTitleTimeattackVeteran.
  ///
  /// In en, this message translates to:
  /// **'TimeAttack Veteran'**
  String get achTitleTimeattackVeteran;

  /// No description provided for @achDescTimeattackVeteran.
  ///
  /// In en, this message translates to:
  /// **'Finish 100 TimeAttack games'**
  String get achDescTimeattackVeteran;

  /// No description provided for @achTitleSurvivalVeteran.
  ///
  /// In en, this message translates to:
  /// **'Survival Veteran'**
  String get achTitleSurvivalVeteran;

  /// No description provided for @achDescSurvivalVeteran.
  ///
  /// In en, this message translates to:
  /// **'Finish 100 Survival games'**
  String get achDescSurvivalVeteran;

  /// No description provided for @achTitlePumInitiate.
  ///
  /// In en, this message translates to:
  /// **'Madness Initiate'**
  String get achTitlePumInitiate;

  /// No description provided for @achDescPumInitiate.
  ///
  /// In en, this message translates to:
  /// **'Finish 10 Power-Up Madness games'**
  String get achDescPumInitiate;

  /// No description provided for @achTitlePumVeteran.
  ///
  /// In en, this message translates to:
  /// **'Madness Veteran'**
  String get achTitlePumVeteran;

  /// No description provided for @achDescPumVeteran.
  ///
  /// In en, this message translates to:
  /// **'Finish 100 Power-Up Madness games'**
  String get achDescPumVeteran;

  /// No description provided for @achTitlePerfectInitiate.
  ///
  /// In en, this message translates to:
  /// **'Purist'**
  String get achTitlePerfectInitiate;

  /// No description provided for @achDescPerfectInitiate.
  ///
  /// In en, this message translates to:
  /// **'Finish 10 Perfect Game runs'**
  String get achDescPerfectInitiate;

  /// No description provided for @achTitlePerfectVeteran.
  ///
  /// In en, this message translates to:
  /// **'Discipline'**
  String get achTitlePerfectVeteran;

  /// No description provided for @achDescPerfectVeteran.
  ///
  /// In en, this message translates to:
  /// **'Finish 100 Perfect Game runs'**
  String get achDescPerfectVeteran;

  /// No description provided for @achTitleZen10000.
  ///
  /// In en, this message translates to:
  /// **'Zen Overflow'**
  String get achTitleZen10000;

  /// No description provided for @achDescZen10000.
  ///
  /// In en, this message translates to:
  /// **'Score 10,000 in Zen mode'**
  String get achDescZen10000;

  /// No description provided for @achTitleSpeed5000.
  ///
  /// In en, this message translates to:
  /// **'Blur'**
  String get achTitleSpeed5000;

  /// No description provided for @achDescSpeed5000.
  ///
  /// In en, this message translates to:
  /// **'Score 5,000 in Speed Challenge'**
  String get achDescSpeed5000;

  /// No description provided for @achTitleMultifood10000.
  ///
  /// In en, this message translates to:
  /// **'Endless Buffet'**
  String get achTitleMultifood10000;

  /// No description provided for @achDescMultifood10000.
  ///
  /// In en, this message translates to:
  /// **'Score 10,000 in MultiFood'**
  String get achDescMultifood10000;

  /// No description provided for @achTitleTimeattack5000.
  ///
  /// In en, this message translates to:
  /// **'Race the Clock'**
  String get achTitleTimeattack5000;

  /// No description provided for @achDescTimeattack5000.
  ///
  /// In en, this message translates to:
  /// **'Score 5,000 in TimeAttack'**
  String get achDescTimeattack5000;

  /// No description provided for @achTitlePum2000.
  ///
  /// In en, this message translates to:
  /// **'Charged Up'**
  String get achTitlePum2000;

  /// No description provided for @achDescPum2000.
  ///
  /// In en, this message translates to:
  /// **'Score 2,000 in Power-Up Madness'**
  String get achDescPum2000;

  /// No description provided for @achTitlePerfect1000.
  ///
  /// In en, this message translates to:
  /// **'Flawless Run'**
  String get achTitlePerfect1000;

  /// No description provided for @achDescPerfect1000.
  ///
  /// In en, this message translates to:
  /// **'Score 1,000 in Perfect Game mode'**
  String get achDescPerfect1000;

  /// No description provided for @achTitleComboSingularity.
  ///
  /// In en, this message translates to:
  /// **'Combo Singularity'**
  String get achTitleComboSingularity;

  /// No description provided for @achDescComboSingularity.
  ///
  /// In en, this message translates to:
  /// **'Hit a 200x combo in a single game'**
  String get achDescComboSingularity;

  /// No description provided for @achTitleWorldSerpent.
  ///
  /// In en, this message translates to:
  /// **'World Serpent'**
  String get achTitleWorldSerpent;

  /// No description provided for @achDescWorldSerpent.
  ///
  /// In en, this message translates to:
  /// **'Grow snake to length 750'**
  String get achDescWorldSerpent;

  /// No description provided for @achTitleLightspeed.
  ///
  /// In en, this message translates to:
  /// **'Lightspeed'**
  String get achTitleLightspeed;

  /// No description provided for @achDescLightspeed.
  ///
  /// In en, this message translates to:
  /// **'Reach in-game level 30 in one game'**
  String get achDescLightspeed;

  /// No description provided for @achTitlePowerOverwhelming.
  ///
  /// In en, this message translates to:
  /// **'Power Overwhelming'**
  String get achTitlePowerOverwhelming;

  /// No description provided for @achDescPowerOverwhelming.
  ///
  /// In en, this message translates to:
  /// **'Collect 5,000 power-ups lifetime'**
  String get achDescPowerOverwhelming;

  /// No description provided for @achTitleGreedIsGood.
  ///
  /// In en, this message translates to:
  /// **'Greed Is Good'**
  String get achTitleGreedIsGood;

  /// No description provided for @achDescGreedIsGood.
  ///
  /// In en, this message translates to:
  /// **'Collect 25 Score Multiplier power-ups'**
  String get achDescGreedIsGood;

  /// No description provided for @achTitleTimeBender.
  ///
  /// In en, this message translates to:
  /// **'Time Bender'**
  String get achTitleTimeBender;

  /// No description provided for @achDescTimeBender.
  ///
  /// In en, this message translates to:
  /// **'Collect 25 Slow Motion power-ups'**
  String get achDescTimeBender;

  /// No description provided for @achTitleGastronome.
  ///
  /// In en, this message translates to:
  /// **'Gastronome'**
  String get achTitleGastronome;

  /// No description provided for @achDescGastronome.
  ///
  /// In en, this message translates to:
  /// **'Eat 100,000 foods lifetime'**
  String get achDescGastronome;

  /// No description provided for @achTitleLivingLegend.
  ///
  /// In en, this message translates to:
  /// **'Living Legend'**
  String get achTitleLivingLegend;

  /// No description provided for @achDescLivingLegend.
  ///
  /// In en, this message translates to:
  /// **'Accumulate 50,000,000 points lifetime'**
  String get achDescLivingLegend;

  /// No description provided for @achTitlePerpetualMotion.
  ///
  /// In en, this message translates to:
  /// **'Perpetual Motion'**
  String get achTitlePerpetualMotion;

  /// No description provided for @achDescPerpetualMotion.
  ///
  /// In en, this message translates to:
  /// **'50-game streak (30s+ each)'**
  String get achDescPerpetualMotion;

  /// No description provided for @achTitleImmaculate.
  ///
  /// In en, this message translates to:
  /// **'Immaculate'**
  String get achTitleImmaculate;

  /// No description provided for @achDescImmaculate.
  ///
  /// In en, this message translates to:
  /// **'Complete 100 perfect games'**
  String get achDescImmaculate;

  /// No description provided for @achTitleFortnightFaithful.
  ///
  /// In en, this message translates to:
  /// **'Fortnight Faithful'**
  String get achTitleFortnightFaithful;

  /// No description provided for @achDescFortnightFaithful.
  ///
  /// In en, this message translates to:
  /// **'Play on 14 consecutive days'**
  String get achDescFortnightFaithful;

  /// No description provided for @achTitleSteadySnake.
  ///
  /// In en, this message translates to:
  /// **'Steady Snake'**
  String get achTitleSteadySnake;

  /// No description provided for @achDescSteadySnake.
  ///
  /// In en, this message translates to:
  /// **'Survive 30+ seconds in 100 games'**
  String get achDescSteadySnake;

  /// No description provided for @achTitleMarathonMonth.
  ///
  /// In en, this message translates to:
  /// **'Marathon Spirit'**
  String get achTitleMarathonMonth;

  /// No description provided for @achDescMarathonMonth.
  ///
  /// In en, this message translates to:
  /// **'Survive 30+ seconds in 1,000 games'**
  String get achDescMarathonMonth;

  /// No description provided for @achTitleLunchtimeLegend.
  ///
  /// In en, this message translates to:
  /// **'Lunchtime Legend'**
  String get achTitleLunchtimeLegend;

  /// No description provided for @achDescLunchtimeLegend.
  ///
  /// In en, this message translates to:
  /// **'Finish a game between noon and 2 PM'**
  String get achDescLunchtimeLegend;

  /// No description provided for @achTitleVersusFirstWin.
  ///
  /// In en, this message translates to:
  /// **'Rival Rattled'**
  String get achTitleVersusFirstWin;

  /// No description provided for @achDescVersusFirstWin.
  ///
  /// In en, this message translates to:
  /// **'Win your first Versus match'**
  String get achDescVersusFirstWin;

  /// No description provided for @achTitleVersusWins10.
  ///
  /// In en, this message translates to:
  /// **'Duel Regular'**
  String get achTitleVersusWins10;

  /// No description provided for @achDescVersusWins10.
  ///
  /// In en, this message translates to:
  /// **'Win 10 Versus matches'**
  String get achDescVersusWins10;

  /// No description provided for @achTitleVersusWins50.
  ///
  /// In en, this message translates to:
  /// **'Arena Champion'**
  String get achTitleVersusWins50;

  /// No description provided for @achDescVersusWins50.
  ///
  /// In en, this message translates to:
  /// **'Win 50 Versus matches'**
  String get achDescVersusWins50;

  /// No description provided for @achTitleVersusHouse5.
  ///
  /// In en, this message translates to:
  /// **'House Guest'**
  String get achTitleVersusHouse5;

  /// No description provided for @achDescVersusHouse5.
  ///
  /// In en, this message translates to:
  /// **'Beat the house snake 5 times'**
  String get achDescVersusHouse5;

  /// No description provided for @achTitleVersusBeatExpert.
  ///
  /// In en, this message translates to:
  /// **'House Rules'**
  String get achTitleVersusBeatExpert;

  /// No description provided for @achDescVersusBeatExpert.
  ///
  /// In en, this message translates to:
  /// **'Beat the house snake at full strength'**
  String get achDescVersusBeatExpert;

  /// No description provided for @achTitleVersusHumanWin.
  ///
  /// In en, this message translates to:
  /// **'Worthy Opponent'**
  String get achTitleVersusHumanWin;

  /// No description provided for @achDescVersusHumanWin.
  ///
  /// In en, this message translates to:
  /// **'Beat a real player in Versus'**
  String get achDescVersusHumanWin;

  /// No description provided for @achTitleVersusBlowout.
  ///
  /// In en, this message translates to:
  /// **'Blowout'**
  String get achTitleVersusBlowout;

  /// No description provided for @achDescVersusBlowout.
  ///
  /// In en, this message translates to:
  /// **'Win a Versus match by 50 points or more'**
  String get achDescVersusBlowout;

  /// No description provided for @achTitleCloseCall.
  ///
  /// In en, this message translates to:
  /// **'Close Call'**
  String get achTitleCloseCall;

  /// No description provided for @achDescCloseCall.
  ///
  /// In en, this message translates to:
  /// **'Turn away from a crash at the last moment'**
  String get achDescCloseCall;

  /// No description provided for @achTitleCloseCall25.
  ///
  /// In en, this message translates to:
  /// **'Cat Reflexes'**
  String get achTitleCloseCall25;

  /// No description provided for @achDescCloseCall25.
  ///
  /// In en, this message translates to:
  /// **'Escape 25 crashes at the last moment'**
  String get achDescCloseCall25;

  /// No description provided for @achTitleCloseCall100.
  ///
  /// In en, this message translates to:
  /// **'Nine Lives'**
  String get achTitleCloseCall100;

  /// No description provided for @achDescCloseCall100.
  ///
  /// In en, this message translates to:
  /// **'Escape 100 crashes at the last moment'**
  String get achDescCloseCall100;

  /// No description provided for @achTitleDoubleEscape.
  ///
  /// In en, this message translates to:
  /// **'Double Escape'**
  String get achTitleDoubleEscape;

  /// No description provided for @achDescDoubleEscape.
  ///
  /// In en, this message translates to:
  /// **'Escape 2 crashes at the last moment in one game'**
  String get achDescDoubleEscape;

  /// No description provided for @achTitleThemeCollector3.
  ///
  /// In en, this message translates to:
  /// **'Interior Designer'**
  String get achTitleThemeCollector3;

  /// No description provided for @achDescThemeCollector3.
  ///
  /// In en, this message translates to:
  /// **'Own 3 premium themes'**
  String get achDescThemeCollector3;

  /// No description provided for @achTitleThemeCollector6.
  ///
  /// In en, this message translates to:
  /// **'Gallery Owner'**
  String get achTitleThemeCollector6;

  /// No description provided for @achDescThemeCollector6.
  ///
  /// In en, this message translates to:
  /// **'Own 6 premium themes'**
  String get achDescThemeCollector6;

  /// No description provided for @achTitleDressedUp.
  ///
  /// In en, this message translates to:
  /// **'Dressed Up'**
  String get achTitleDressedUp;

  /// No description provided for @achDescDressedUp.
  ///
  /// In en, this message translates to:
  /// **'Finish a game wearing a skin and a trail'**
  String get achDescDressedUp;

  /// No description provided for @achTitleSeasonalStyle.
  ///
  /// In en, this message translates to:
  /// **'Seasonal Style'**
  String get achTitleSeasonalStyle;

  /// No description provided for @achDescSeasonalStyle.
  ///
  /// In en, this message translates to:
  /// **'Finish a game in a limited-time theme'**
  String get achDescSeasonalStyle;

  /// No description provided for @achTitleSeasonTier10.
  ///
  /// In en, this message translates to:
  /// **'Season Climber'**
  String get achTitleSeasonTier10;

  /// No description provided for @achDescSeasonTier10.
  ///
  /// In en, this message translates to:
  /// **'Reach Season tier 10'**
  String get achDescSeasonTier10;

  /// No description provided for @achTitleSeasonTier30.
  ///
  /// In en, this message translates to:
  /// **'Season Summit'**
  String get achTitleSeasonTier30;

  /// No description provided for @achDescSeasonTier30.
  ///
  /// In en, this message translates to:
  /// **'Reach Season tier 30'**
  String get achDescSeasonTier30;

  /// No description provided for @achTitleQuestSweep.
  ///
  /// In en, this message translates to:
  /// **'Clean Sweep'**
  String get achTitleQuestSweep;

  /// No description provided for @achDescQuestSweep.
  ///
  /// In en, this message translates to:
  /// **'Complete every weekly quest in one week'**
  String get achDescQuestSweep;

  /// No description provided for @achTitleChristmasRun.
  ///
  /// In en, this message translates to:
  /// **'Snow Day'**
  String get achTitleChristmasRun;

  /// No description provided for @achDescChristmasRun.
  ///
  /// In en, this message translates to:
  /// **'Finish a game on Christmas Day'**
  String get achDescChristmasRun;

  /// No description provided for @achTitleNewYearRun.
  ///
  /// In en, this message translates to:
  /// **'Fresh Start'**
  String get achTitleNewYearRun;

  /// No description provided for @achDescNewYearRun.
  ///
  /// In en, this message translates to:
  /// **'Finish a game on New Year\'s Day'**
  String get achDescNewYearRun;

  /// Leading text of the non-blocking first-run legal strip on Home. Followed immediately by the Terms of Use link, so keep any trailing space.
  ///
  /// In en, this message translates to:
  /// **'By playing, you agree to our '**
  String get legalNoticePrefix;

  /// Conjunction between the Terms of Use and Privacy Policy links in the first-run legal strip. Keep surrounding spaces.
  ///
  /// In en, this message translates to:
  /// **' and '**
  String get legalNoticeAnd;

  /// Title of the one-shot local Day-1 comeback notification.
  ///
  /// In en, this message translates to:
  /// **'Your snake misses you 🐍'**
  String get dayOneReminderTitle;

  /// Body of the Day-1 comeback notification for a player who has a high score.
  ///
  /// In en, this message translates to:
  /// **'Your best is {score}. Think you can beat it?'**
  String dayOneReminderBodyScore(int score);

  /// Body of the Day-1 comeback notification for a player with no score yet.
  ///
  /// In en, this message translates to:
  /// **'One quick run? Your first high score is waiting.'**
  String get dayOneReminderBodyNoScore;

  /// Replay event caption when the recorded food type is missing (older recordings stored null). Deliberately omits the type.
  ///
  /// In en, this message translates to:
  /// **'🍎 Ate food'**
  String get rvAteFoodUnknown;

  /// Replay event caption when the recorded power-up type is missing (older recordings stored null). Deliberately omits the type.
  ///
  /// In en, this message translates to:
  /// **'⚡ Collected a power-up'**
  String get rvCollectedPowerUpUnknown;

  /// Name of the tall (non-square) board size, 18x32.
  ///
  /// In en, this message translates to:
  /// **'Tall'**
  String get boardTall;

  /// Description of the 18x32 tall board.
  ///
  /// In en, this message translates to:
  /// **'Fills a phone screen — more room to run'**
  String get boardTallDesc;

  /// Name of the larger tall board size, 24x42.
  ///
  /// In en, this message translates to:
  /// **'Tall Plus'**
  String get boardTallPlus;

  /// Description of the 24x42 tall board.
  ///
  /// In en, this message translates to:
  /// **'A bigger phone-shaped arena'**
  String get boardTallPlusDesc;

  /// Shown when a matchmade lobby expires because a player did not confirm READY in time. The app does NOT search again by itself; 'Find match' is the lobby's FIND MATCH button (lbFindMatch).
  ///
  /// In en, this message translates to:
  /// **'Your match didn\'t start — not everyone was ready. Tap Find match to try again.'**
  String get mpErrReadyTimeout;

  /// Shown when a lobby is abandoned because every player was ready but the host never started the match. 'Find match' is the lobby's FIND MATCH button (lbFindMatch).
  ///
  /// In en, this message translates to:
  /// **'The host never started the match. Tap Find match to try again.'**
  String get mpErrHostDidNotStart;

  /// Snackbar when a Versus match finished but the final result never arrived, so the app returns to the lobby without a result screen.
  ///
  /// In en, this message translates to:
  /// **'The match ended, but its result didn\'t reach this device.'**
  String get mpErrNoResult;

  /// Countdown chip on a matchmade lobby showing seconds left to confirm READY.
  ///
  /// In en, this message translates to:
  /// **'Ready check · {seconds}s'**
  String mpLobbyReadyDeadline(int seconds);

  /// Shown to a player who has pressed READY while the opponent has not.
  ///
  /// In en, this message translates to:
  /// **'Waiting for your opponent to get ready…'**
  String get mpLobbyWaitingOpponentReady;

  /// No description provided for @gameDirectionalPad.
  ///
  /// In en, this message translates to:
  /// **'Directional pad'**
  String get gameDirectionalPad;

  /// No description provided for @gamePauseGame.
  ///
  /// In en, this message translates to:
  /// **'Pause game'**
  String get gamePauseGame;

  /// No description provided for @gameResumeGame.
  ///
  /// In en, this message translates to:
  /// **'Resume game'**
  String get gameResumeGame;

  /// No description provided for @gameLeaveMatch.
  ///
  /// In en, this message translates to:
  /// **'Leave match'**
  String get gameLeaveMatch;

  /// No description provided for @gameSteerUp.
  ///
  /// In en, this message translates to:
  /// **'Steer up'**
  String get gameSteerUp;

  /// No description provided for @gameSteerDown.
  ///
  /// In en, this message translates to:
  /// **'Steer down'**
  String get gameSteerDown;

  /// No description provided for @gameSteerLeft.
  ///
  /// In en, this message translates to:
  /// **'Steer left'**
  String get gameSteerLeft;

  /// No description provided for @gameSteerRight.
  ///
  /// In en, this message translates to:
  /// **'Steer right'**
  String get gameSteerRight;

  /// No description provided for @mpTurnBlocked.
  ///
  /// In en, this message translates to:
  /// **'Blocked'**
  String get mpTurnBlocked;

  /// No description provided for @insHudPause.
  ///
  /// In en, this message translates to:
  /// **'Pause Button'**
  String get insHudPause;

  /// No description provided for @insHudPauseDesc.
  ///
  /// In en, this message translates to:
  /// **'Pause or resume — top right of the game screen'**
  String get insHudPauseDesc;

  /// No description provided for @insDpad.
  ///
  /// In en, this message translates to:
  /// **'On-Screen D-Pad'**
  String get insDpad;

  /// No description provided for @insDpadDesc.
  ///
  /// In en, this message translates to:
  /// **'Four arrow buttons, one per direction'**
  String get insDpadDesc;

  /// No description provided for @insControlsNote.
  ///
  /// In en, this message translates to:
  /// **'Pick your controls and their size in Settings → Controls, or from the pause menu mid-run.'**
  String get insControlsNote;

  /// No description provided for @insVersus.
  ///
  /// In en, this message translates to:
  /// **'Versus'**
  String get insVersus;

  /// No description provided for @insVersusOnline.
  ///
  /// In en, this message translates to:
  /// **'Online 1v1'**
  String get insVersusOnline;

  /// No description provided for @insVersusOnlineDesc.
  ///
  /// In en, this message translates to:
  /// **'Classic rules, two snakes, one board, in real time'**
  String get insVersusOnlineDesc;

  /// No description provided for @insVersusQuick.
  ///
  /// In en, this message translates to:
  /// **'Quick Match'**
  String get insVersusQuick;

  /// No description provided for @insVersusQuickDesc.
  ///
  /// In en, this message translates to:
  /// **'Finds you an opponent automatically'**
  String get insVersusQuickDesc;

  /// No description provided for @insVersusRoom.
  ///
  /// In en, this message translates to:
  /// **'Private Room'**
  String get insVersusRoom;

  /// No description provided for @insVersusRoomDesc.
  ///
  /// In en, this message translates to:
  /// **'Create a room and share the code, or join a friend’s'**
  String get insVersusRoomDesc;

  /// No description provided for @homeVersusCta.
  ///
  /// In en, this message translates to:
  /// **'VERSUS'**
  String get homeVersusCta;

  /// No description provided for @homeVersusSubtitle.
  ///
  /// In en, this message translates to:
  /// **'1v1 Classic · Quick match or invite a friend'**
  String get homeVersusSubtitle;

  /// No description provided for @hwVersusTitle.
  ///
  /// In en, this message translates to:
  /// **'Play someone else'**
  String get hwVersusTitle;

  /// No description provided for @hwVersusMsg.
  ///
  /// In en, this message translates to:
  /// **'Versus is online 1v1 Classic. Quick Match finds you an opponent, or create a private room and invite a friend.'**
  String get hwVersusMsg;

  /// No description provided for @hwHelpTitle.
  ///
  /// In en, this message translates to:
  /// **'Anything else?'**
  String get hwHelpTitle;

  /// No description provided for @hwHelpMsg.
  ///
  /// In en, this message translates to:
  /// **'Settings, plus trophies, replays, tournaments, friends and the rules: all behind this gear.'**
  String get hwHelpMsg;

  /// No description provided for @insOnPhone.
  ///
  /// In en, this message translates to:
  /// **'On this device'**
  String get insOnPhone;

  /// No description provided for @insOnKeyboard.
  ///
  /// In en, this message translates to:
  /// **'On a keyboard'**
  String get insOnKeyboard;

  /// No description provided for @insSwipe.
  ///
  /// In en, this message translates to:
  /// **'Swipe'**
  String get insSwipe;

  /// No description provided for @insSwipeDesc.
  ///
  /// In en, this message translates to:
  /// **'Swipe anywhere on the screen: up, down, left or right'**
  String get insSwipeDesc;

  /// No description provided for @insFoodNote.
  ///
  /// In en, this message translates to:
  /// **'Food appears at random. The rarer it is, the more it\'s worth.'**
  String get insFoodNote;

  /// No description provided for @insGoldenApple.
  ///
  /// In en, this message translates to:
  /// **'Golden Apple'**
  String get insGoldenApple;

  /// No description provided for @insGoldenAppleDesc.
  ///
  /// In en, this message translates to:
  /// **'100 points · gone in seconds'**
  String get insGoldenAppleDesc;

  /// No description provided for @insDietBerry.
  ///
  /// In en, this message translates to:
  /// **'Diet Berry'**
  String get insDietBerry;

  /// No description provided for @insDietBerryDesc.
  ///
  /// In en, this message translates to:
  /// **'5 points · makes you 3 shorter'**
  String get insDietBerryDesc;

  /// No description provided for @rvAteGoldenApple.
  ///
  /// In en, this message translates to:
  /// **'✨ Golden apple!'**
  String get rvAteGoldenApple;

  /// No description provided for @rvAteDietBerry.
  ///
  /// In en, this message translates to:
  /// **'🫐 Diet berry: 3 shorter'**
  String get rvAteDietBerry;

  /// No description provided for @insCombos.
  ///
  /// In en, this message translates to:
  /// **'COMBOS'**
  String get insCombos;

  /// No description provided for @insCombosBody.
  ///
  /// In en, this message translates to:
  /// **'Keep eating to build a combo: 5 bites in a row score ×1.5, 10 score ×2, 20 score ×3. Six seconds without food resets it (never in Zen Mode).'**
  String get insCombosBody;

  /// No description provided for @insPowerUps.
  ///
  /// In en, this message translates to:
  /// **'POWER-UPS'**
  String get insPowerUps;

  /// No description provided for @insPowerUpsBody.
  ///
  /// In en, this message translates to:
  /// **'One shows up on the board now and then. Run over it and it works right away.'**
  String get insPowerUpsBody;

  /// No description provided for @insModes.
  ///
  /// In en, this message translates to:
  /// **'GAME MODES'**
  String get insModes;

  /// No description provided for @insModesNote.
  ///
  /// In en, this message translates to:
  /// **'All free. Change mode with ◀ ▶ on the home screen.'**
  String get insModesNote;

  /// No description provided for @settingsSectionYourGame.
  ///
  /// In en, this message translates to:
  /// **'YOUR GAME'**
  String get settingsSectionYourGame;

  /// No description provided for @settingsStatisticsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Every run you have played, counted up'**
  String get settingsStatisticsSubtitle;

  /// No description provided for @settingsReplaysSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Watch your saved runs back'**
  String get settingsReplaysSubtitle;

  /// No description provided for @updateAvailableTitle.
  ///
  /// In en, this message translates to:
  /// **'Update available'**
  String get updateAvailableTitle;

  /// Body of the dismissible iOS update prompt. {version} is the store version, e.g. 6.4.3.
  ///
  /// In en, this message translates to:
  /// **'Snake Classic {version} is on the App Store. Update for the latest features and fixes.'**
  String updateAvailableBody(String version);

  /// No description provided for @updateRequiredTitle.
  ///
  /// In en, this message translates to:
  /// **'Update required'**
  String get updateRequiredTitle;

  /// No description provided for @updateRequiredBody.
  ///
  /// In en, this message translates to:
  /// **'This version of Snake Classic is no longer supported. Please update from the App Store to keep playing.'**
  String get updateRequiredBody;

  /// No description provided for @updateActionUpdate.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get updateActionUpdate;

  /// No description provided for @updateActionLater.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get updateActionLater;

  /// No description provided for @updateOpenStoreFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open the App Store'**
  String get updateOpenStoreFailed;

  /// No description provided for @updateRequiredBodyPlay.
  ///
  /// In en, this message translates to:
  /// **'This version of Snake Classic is no longer supported. Please update from Google Play to keep playing.'**
  String get updateRequiredBodyPlay;

  /// No description provided for @updateOpenPlayFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open Google Play'**
  String get updateOpenPlayFailed;

  /// Home footer hint: the idle snake can be steered into a menu block, or the block tapped
  ///
  /// In en, this message translates to:
  /// **'STEER INTO A BLOCK. OR TAP. WE DON\'T JUDGE.'**
  String get lbHomeHint;

  /// All daily challenges done and claimed
  ///
  /// In en, this message translates to:
  /// **'ALL FED. COME BACK TOMORROW.'**
  String get lbDailyAllFed;

  /// Home mode cycler, e.g. MODE 1/8 · CLASSIC
  ///
  /// In en, this message translates to:
  /// **'MODE {index}/{count} · {mode}'**
  String lbModeRow(String index, String count, String mode);

  /// Label above the best score on Home
  ///
  /// In en, this message translates to:
  /// **'YOUR BEST'**
  String get lbYourBest;

  /// Primary play button
  ///
  /// In en, this message translates to:
  /// **'PLAY'**
  String get lbPlay;

  /// Mode and board size under PLAY/AGAIN, e.g. CLASSIC · 20×20
  ///
  /// In en, this message translates to:
  /// **'{mode} · {board}'**
  String lbModeBoard(String mode, String board);

  /// Home block
  ///
  /// In en, this message translates to:
  /// **'VERSUS'**
  String get lbHomeVersus;

  /// Home Versus block subtitle
  ///
  /// In en, this message translates to:
  /// **'1v1 · rating {rating}'**
  String lbHomeVersusSub(String rating);

  /// Home Daily block title
  ///
  /// In en, this message translates to:
  /// **'DAILY {done}/{total}'**
  String lbHomeDaily(String done, String total);

  /// Home Daily block subtitle; ¢ = coins
  ///
  /// In en, this message translates to:
  /// **'resets in {time} · +{coins}¢'**
  String lbHomeDailySub(String time, String coins);

  /// Home block (battle pass)
  ///
  /// In en, this message translates to:
  /// **'SEASON'**
  String get lbHomeSeason;

  /// Home Season block subtitle
  ///
  /// In en, this message translates to:
  /// **'Tier {tier} · {days, plural, =1{1 day left} other{{days} days left}}'**
  String lbHomeSeasonSub(String tier, int days);

  /// Home block (leaderboard)
  ///
  /// In en, this message translates to:
  /// **'RANKS'**
  String get lbHomeRanks;

  /// Home Ranks block subtitle with the player's global rank
  ///
  /// In en, this message translates to:
  /// **'#{rank} · climbing'**
  String lbHomeRanksSub(String rank);

  /// Home Ranks subtitle when the rank is unknown
  ///
  /// In en, this message translates to:
  /// **'Best run: {score}'**
  String lbHomeRanksSubNone(String score);

  /// Home block
  ///
  /// In en, this message translates to:
  /// **'STORE'**
  String get lbHomeStore;

  /// Home Store block subtitle
  ///
  /// In en, this message translates to:
  /// **'Skins, themes, trails'**
  String get lbHomeStoreSub;

  /// Home block
  ///
  /// In en, this message translates to:
  /// **'PROFILE'**
  String get lbHomeProfile;

  /// Home menu button and sheet title
  ///
  /// In en, this message translates to:
  /// **'MENU'**
  String get lbHomeMenu;

  /// Splash tip prefix
  ///
  /// In en, this message translates to:
  /// **'TIP'**
  String get lbTipLabel;

  /// Splash tip
  ///
  /// In en, this message translates to:
  /// **'The wall doesn\'t move. You do.'**
  String get lbTip1;

  /// Splash tip
  ///
  /// In en, this message translates to:
  /// **'Combos decay after 6 seconds. Keep chewing.'**
  String get lbTip2;

  /// Splash tip
  ///
  /// In en, this message translates to:
  /// **'Zen mode has no walls. It still has you.'**
  String get lbTip3;

  /// Splash tip
  ///
  /// In en, this message translates to:
  /// **'Easy runs stay off the leaderboard. No shame.'**
  String get lbTip4;

  /// Splash tip
  ///
  /// In en, this message translates to:
  /// **'Bonus food is worth 25. Special is 50. Greed is free.'**
  String get lbTip5;

  /// Splash tip
  ///
  /// In en, this message translates to:
  /// **'Swipe early. The snake doesn\'t do sudden.'**
  String get lbTip6;

  /// Splash tip
  ///
  /// In en, this message translates to:
  /// **'Perfect Game: never step on the same cell twice. Good luck.'**
  String get lbTip7;

  /// Splash tip
  ///
  /// In en, this message translates to:
  /// **'Pro players revive free. Just saying.'**
  String get lbTip8;

  /// Splash loading status
  ///
  /// In en, this message translates to:
  /// **'WARMING UP THE APPLES… {pct}%'**
  String lbSplashStatus(String pct);

  /// Splash footer with app version
  ///
  /// In en, this message translates to:
  /// **'v{version} · NO SNAKES WERE HARMED'**
  String lbSplashFooter(String version);

  /// Run setup screen title
  ///
  /// In en, this message translates to:
  /// **'SETUP'**
  String get lbSetupTitle;

  /// Run setup subtitle
  ///
  /// In en, this message translates to:
  /// **'Pick your poison. Every mode is free. Forever.'**
  String get lbSetupSubtitle;

  /// Section label
  ///
  /// In en, this message translates to:
  /// **'MODE'**
  String get lbSetupMode;

  /// Aside next to the mode section label
  ///
  /// In en, this message translates to:
  /// **'{count} MODES · 0 PAYWALLS'**
  String lbSetupModesAside(String count);

  /// Section label
  ///
  /// In en, this message translates to:
  /// **'BOARD'**
  String get lbSetupBoard;

  /// Section label
  ///
  /// In en, this message translates to:
  /// **'DIFFICULTY'**
  String get lbSetupDifficulty;

  /// Section label: power-ups armed for the next run
  ///
  /// In en, this message translates to:
  /// **'LOADOUT'**
  String get lbSetupLoadout;

  /// Loadout slot with none owned: opens the store
  ///
  /// In en, this message translates to:
  /// **'GET'**
  String get lbSetupGet;

  /// Short label for the tall (portrait) board size
  ///
  /// In en, this message translates to:
  /// **'TALL'**
  String get lbBoardTall;

  /// Classic mode one-liner
  ///
  /// In en, this message translates to:
  /// **'Walls bite.'**
  String get lbModeLineClassic;

  /// Zen mode one-liner
  ///
  /// In en, this message translates to:
  /// **'No walls. Just vibes.'**
  String get lbModeLineZen;

  /// Speed Challenge one-liner
  ///
  /// In en, this message translates to:
  /// **'Fast. Then faster.'**
  String get lbModeLineSpeed;

  /// Multi-Food one-liner
  ///
  /// In en, this message translates to:
  /// **'The buffet is open.'**
  String get lbModeLineMultiFood;

  /// Survival one-liner
  ///
  /// In en, this message translates to:
  /// **'3 lives. Spend wisely.'**
  String get lbModeLineSurvival;

  /// Time Attack one-liner
  ///
  /// In en, this message translates to:
  /// **'3 minutes. Eat it all.'**
  String get lbModeLineTimeAttack;

  /// Power-Up Madness one-liner
  ///
  /// In en, this message translates to:
  /// **'Power-ups. So many.'**
  String get lbModeLinePowerUp;

  /// Perfect Game one-liner
  ///
  /// In en, this message translates to:
  /// **'Never step twice.'**
  String get lbModeLinePerfect;

  /// Easy difficulty line
  ///
  /// In en, this message translates to:
  /// **'practice · unranked'**
  String get lbDiffEasyLine;

  /// Normal difficulty line
  ///
  /// In en, this message translates to:
  /// **'the classic pace'**
  String get lbDiffNormalLine;

  /// Hard difficulty line
  ///
  /// In en, this message translates to:
  /// **'for show-offs'**
  String get lbDiffHardLine;

  /// Combo chip, multiplier 2
  ///
  /// In en, this message translates to:
  /// **'×{mult} WARM'**
  String lbComboWarm(String mult);

  /// Combo chip, multiplier 3-4
  ///
  /// In en, this message translates to:
  /// **'×{mult} HOT · KEEP EATING'**
  String lbComboHot(String mult);

  /// Combo chip, multiplier 5+
  ///
  /// In en, this message translates to:
  /// **'×{mult} ON FIRE'**
  String lbComboFire(String mult);

  /// Combo about to decay (last 1.5 s)
  ///
  /// In en, this message translates to:
  /// **'EAT SOMETHING. NOW.'**
  String get lbComboDecay;

  /// Combo broken toast
  ///
  /// In en, this message translates to:
  /// **'combo dropped. it happens.'**
  String get lbComboBroken;

  /// Level up toast
  ///
  /// In en, this message translates to:
  /// **'LV {level} · FASTER NOW'**
  String lbLevelUp(String level);

  /// HUD level label
  ///
  /// In en, this message translates to:
  /// **'LV {level}'**
  String lbLevelShort(String level);

  /// Power-up chip
  ///
  /// In en, this message translates to:
  /// **'INVINCIBLE · {secs}s'**
  String lbPowerInvincible(String secs);

  /// Power-up chip joke
  ///
  /// In en, this message translates to:
  /// **'walls are more of a suggestion'**
  String get lbPowerInvincibleLine;

  /// Power-up chip
  ///
  /// In en, this message translates to:
  /// **'SPEED · {secs}s'**
  String lbPowerSpeed(String secs);

  /// Power-up chip joke
  ///
  /// In en, this message translates to:
  /// **'hold on'**
  String get lbPowerSpeedLine;

  /// Power-up chip
  ///
  /// In en, this message translates to:
  /// **'SLOW-MO · {secs}s'**
  String lbPowerSlow(String secs);

  /// Power-up chip joke
  ///
  /// In en, this message translates to:
  /// **'savor it'**
  String get lbPowerSlowLine;

  /// Power-up chip
  ///
  /// In en, this message translates to:
  /// **'2× SCORE · {secs}s'**
  String lbPowerScore(String secs);

  /// Power-up chip
  ///
  /// In en, this message translates to:
  /// **'MAGNET · {secs}s'**
  String lbPowerMagnet(String secs);

  /// HUD: a Rewind is held and will undo the next crash
  ///
  /// In en, this message translates to:
  /// **'REWIND READY'**
  String get lbRewindReady;

  /// Perk draft: the level that opened it
  ///
  /// In en, this message translates to:
  /// **'Level {level} reached'**
  String perkLevelReached(int level);

  /// No description provided for @perkPickTitle.
  ///
  /// In en, this message translates to:
  /// **'PICK ONE'**
  String get perkPickTitle;

  /// No description provided for @perkShield.
  ///
  /// In en, this message translates to:
  /// **'Second wind'**
  String get perkShield;

  /// No description provided for @perkShieldDesc.
  ///
  /// In en, this message translates to:
  /// **'Your next crash goes back 2 seconds instead'**
  String get perkShieldDesc;

  /// No description provided for @perkSlow.
  ///
  /// In en, this message translates to:
  /// **'Slow down'**
  String get perkSlow;

  /// No description provided for @perkSlowDesc.
  ///
  /// In en, this message translates to:
  /// **'Slow motion for 20 seconds'**
  String get perkSlowDesc;

  /// No description provided for @perkDouble.
  ///
  /// In en, this message translates to:
  /// **'Double points'**
  String get perkDouble;

  /// No description provided for @perkDoubleDesc.
  ///
  /// In en, this message translates to:
  /// **'2× points for 20 seconds'**
  String get perkDoubleDesc;

  /// No description provided for @perkMagnetDesc.
  ///
  /// In en, this message translates to:
  /// **'Pulls nearby food into your mouth for 20 seconds'**
  String get perkMagnetDesc;

  /// Power-up about to expire (last 5 s)
  ///
  /// In en, this message translates to:
  /// **'{name} ENDING · {secs}'**
  String lbPowerEnding(String name, String secs);

  /// Time Attack last 10 seconds
  ///
  /// In en, this message translates to:
  /// **'10 SECONDS. PANIC RESPONSIBLY.'**
  String get lbTimeAttackPanic;

  /// Survival mode life lost
  ///
  /// In en, this message translates to:
  /// **'1 LIFE DOWN · {left} TO GO'**
  String lbLifeLost(String left);

  /// HUD snake length
  ///
  /// In en, this message translates to:
  /// **'LEN {len}'**
  String lbHudLen(String len);

  /// Score label
  ///
  /// In en, this message translates to:
  /// **'SCORE'**
  String get lbScoreLabel;

  /// Turn control button
  ///
  /// In en, this message translates to:
  /// **'TURN LEFT'**
  String get lbTurnLeft;

  /// Turn control button
  ///
  /// In en, this message translates to:
  /// **'TURN RIGHT'**
  String get lbTurnRight;

  /// Control hint
  ///
  /// In en, this message translates to:
  /// **'SWIPE TO STEER'**
  String get lbSwipeToSteer;

  /// Pause overlay title
  ///
  /// In en, this message translates to:
  /// **'PAUSED'**
  String get lbPauseTitle;

  /// Pause overlay subtitle
  ///
  /// In en, this message translates to:
  /// **'The apple will wait. Probably.'**
  String get lbPauseLine;

  /// Pause: resume button
  ///
  /// In en, this message translates to:
  /// **'RESUME'**
  String get lbResume;

  /// Resume button subline: a countdown runs first
  ///
  /// In en, this message translates to:
  /// **'3 · 2 · 1, THEN GO'**
  String get lbResumeSub;

  /// Pause: restart button
  ///
  /// In en, this message translates to:
  /// **'RESTART'**
  String get lbRestart;

  /// Restart subline
  ///
  /// In en, this message translates to:
  /// **'same mode'**
  String get lbRestartSub;

  /// Pause: settings button
  ///
  /// In en, this message translates to:
  /// **'SETTINGS'**
  String get lbPauseSettings;

  /// Settings subline
  ///
  /// In en, this message translates to:
  /// **'controls · sound'**
  String get lbPauseSettingsSub;

  /// Pause: quit button
  ///
  /// In en, this message translates to:
  /// **'QUIT TO MENU'**
  String get lbQuit;

  /// Quit subline
  ///
  /// In en, this message translates to:
  /// **'run ends here'**
  String get lbQuitSub;

  /// Pause footer run summary
  ///
  /// In en, this message translates to:
  /// **'SO FAR · {score} PTS · LEN {len} · {time}'**
  String lbPauseSoFar(String score, String len, String time);

  /// Crash title: hit a wall
  ///
  /// In en, this message translates to:
  /// **'BONK!'**
  String get lbCrashWallTitle;

  /// Crash line: wall
  ///
  /// In en, this message translates to:
  /// **'You kissed the wall at length {len}.'**
  String lbCrashWall1(String len);

  /// Crash line: wall
  ///
  /// In en, this message translates to:
  /// **'The wall was there first.'**
  String get lbCrashWall2;

  /// Crash line: wall
  ///
  /// In en, this message translates to:
  /// **'Walls: undefeated since forever.'**
  String get lbCrashWall3;

  /// Crash tagline: wall
  ///
  /// In en, this message translates to:
  /// **'THE WALL: 1 · YOU: 0'**
  String get lbCrashWallScore;

  /// Crash title: bit itself
  ///
  /// In en, this message translates to:
  /// **'OUCH.'**
  String get lbCrashSelfTitle;

  /// Crash line: self
  ///
  /// In en, this message translates to:
  /// **'You bit yourself. Why?'**
  String get lbCrashSelf1;

  /// Crash line: self
  ///
  /// In en, this message translates to:
  /// **'Tail: delicious, apparently.'**
  String get lbCrashSelf2;

  /// Crash line: self
  ///
  /// In en, this message translates to:
  /// **'Self-snack detected.'**
  String get lbCrashSelf3;

  /// Crash title: Time Attack ran out
  ///
  /// In en, this message translates to:
  /// **'TIME!'**
  String get lbCrashTimeTitle;

  /// Crash line: timeout
  ///
  /// In en, this message translates to:
  /// **'Out of time. The apples got away.'**
  String get lbCrashTime1;

  /// Crash line: timeout
  ///
  /// In en, this message translates to:
  /// **'Three minutes, {food} apples. Respect.'**
  String lbCrashTime2(String food);

  /// Crash title: Perfect Game revisit
  ///
  /// In en, this message translates to:
  /// **'STEPPED.'**
  String get lbCrashStepTitle;

  /// Crash line: Perfect Game revisit
  ///
  /// In en, this message translates to:
  /// **'You walked on your own path. Perfect Game is not forgiving.'**
  String get lbCrashStep1;

  /// Game over title: player quit
  ///
  /// In en, this message translates to:
  /// **'BAILED.'**
  String get lbCrashQuitTitle;

  /// Game over line: quit
  ///
  /// In en, this message translates to:
  /// **'Run ended by you. We saw nothing.'**
  String get lbCrashQuit1;

  /// Fallback crash line
  ///
  /// In en, this message translates to:
  /// **'Game over.'**
  String get lbCrashGeneric;

  /// Game over header: × and the crash line in caps
  ///
  /// In en, this message translates to:
  /// **'× {line}'**
  String lbGameOverHeadline(String line);

  /// Revive offer title
  ///
  /// In en, this message translates to:
  /// **'SECOND CHANCE?'**
  String get lbReviveTitle;

  /// Seconds countdown
  ///
  /// In en, this message translates to:
  /// **'{secs}s'**
  String lbSeconds(String secs);

  /// Revive offer line
  ///
  /// In en, this message translates to:
  /// **'Keep length {len} and all {score} points.'**
  String lbReviveLine(String len, String score);

  /// Revive by watching a rewarded ad
  ///
  /// In en, this message translates to:
  /// **'WATCH AD · FREE'**
  String get lbReviveWatch;

  /// Revive by paying coins; ¢ = coins
  ///
  /// In en, this message translates to:
  /// **'PAY {cost}¢'**
  String lbRevivePay(String cost);

  /// Coin balance next to the pay button
  ///
  /// In en, this message translates to:
  /// **'you have {coins}'**
  String lbReviveYouHave(String coins);

  /// Decline revive
  ///
  /// In en, this message translates to:
  /// **'NAH, SHOW ME MY SCORE'**
  String get lbReviveDecline;

  /// Pro free revive button
  ///
  /// In en, this message translates to:
  /// **'REVIVE · FREE WITH PRO'**
  String get lbRevivePro;

  /// Upsell line under the revive offer
  ///
  /// In en, this message translates to:
  /// **'Pro players revive free. Just saying.'**
  String get lbReviveProHint;

  /// Game over: best score label
  ///
  /// In en, this message translates to:
  /// **'BEST'**
  String get lbGoBest;

  /// Points behind the best score
  ///
  /// In en, this message translates to:
  /// **'−{gap}'**
  String lbGoBehind(String gap);

  /// Under the gap to best
  ///
  /// In en, this message translates to:
  /// **'so close. (not really.)'**
  String get lbGoBehindLine;

  /// New high score
  ///
  /// In en, this message translates to:
  /// **'NEW BEST!'**
  String get lbGoNewBest;

  /// Under NEW BEST
  ///
  /// In en, this message translates to:
  /// **'Frame this one.'**
  String get lbGoNewBestLine;

  /// Game over: run number (total games played)
  ///
  /// In en, this message translates to:
  /// **'RUN {run}'**
  String lbGoRun(String run);

  /// Title of the per-food points chart
  ///
  /// In en, this message translates to:
  /// **'YOUR RUN, UNCOILED'**
  String get lbGoChartTitle;

  /// Chart aside
  ///
  /// In en, this message translates to:
  /// **'{food} FOOD · PEAK ×{combo}'**
  String lbGoChartStats(String food, String combo);

  /// Chart caption
  ///
  /// In en, this message translates to:
  /// **'1 COLUMN = 1 FOOD · TALLER = TASTIER'**
  String get lbGoChartCaption;

  /// Game over: replaces the run chart when no food was eaten
  ///
  /// In en, this message translates to:
  /// **'No food this run. The chart starts at the first bite.'**
  String get lbGoNoBites;

  /// Play again button
  ///
  /// In en, this message translates to:
  /// **'AGAIN'**
  String get lbAgain;

  /// Revive from the game over screen
  ///
  /// In en, this message translates to:
  /// **'CONTINUE'**
  String get lbGoContinue;

  /// Continue block subline
  ///
  /// In en, this message translates to:
  /// **'{cost}¢ or ad · keep len {len}'**
  String lbGoContinueSub(String cost, String len);

  /// Continue block subline for Pro
  ///
  /// In en, this message translates to:
  /// **'free with Pro · keep len {len}'**
  String lbGoContinueProSub(String len);

  /// Game-over revive block title (replaces CONTINUE)
  ///
  /// In en, this message translates to:
  /// **'REVIVE'**
  String get lbGoRevive;

  /// Game-over revive block: the rewarded-ad option, shown with a TV icon
  ///
  /// In en, this message translates to:
  /// **'WATCH AD'**
  String get lbGoReviveWatchAd;

  /// Game-over revive block: the coin alternative
  ///
  /// In en, this message translates to:
  /// **'or {cost}¢'**
  String lbGoReviveOrCoins(String cost);

  /// Game-over revive block for Pro players (revive is free)
  ///
  /// In en, this message translates to:
  /// **'FREE · PRO'**
  String get lbGoReviveFreePro;

  /// Game-over revive block once its countdown ran out (greyed, no longer tappable)
  ///
  /// In en, this message translates to:
  /// **'TIMED OUT'**
  String get lbGoReviveTimedOut;

  /// Coins earned this run
  ///
  /// In en, this message translates to:
  /// **'+{coins}¢ EARNED'**
  String lbGoEarned(String coins);

  /// Claimable rewards summary
  ///
  /// In en, this message translates to:
  /// **'{ready} daily ready · +{coins}¢ · +{xp} XP'**
  String lbGoRewardsLine(String ready, String coins, String xp);

  /// Rewards block when nothing is claimable
  ///
  /// In en, this message translates to:
  /// **'nothing to claim yet · keep playing'**
  String get lbGoNothingToClaim;

  /// Claim a reward
  ///
  /// In en, this message translates to:
  /// **'CLAIM'**
  String get lbClaim;

  /// Double the run's coins with a rewarded ad
  ///
  /// In en, this message translates to:
  /// **'2× COINS · AD'**
  String get lbGoDoubleCoins;

  /// Open this run's replay
  ///
  /// In en, this message translates to:
  /// **'WATCH REPLAY'**
  String get lbGoWatchReplay;

  /// Back to the home screen
  ///
  /// In en, this message translates to:
  /// **'HOME'**
  String get lbHome;

  /// Daily challenges screen title
  ///
  /// In en, this message translates to:
  /// **'DAILY'**
  String get lbDailyTitle;

  /// Daily subtitle
  ///
  /// In en, this message translates to:
  /// **'Three snacks a day. Doctor\'s orders.'**
  String get lbDailySubtitle;

  /// Daily progress
  ///
  /// In en, this message translates to:
  /// **'{done} OF {total} DONE'**
  String lbDailyProgress(String done, String total);

  /// Daily streak and reset countdown
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{streak: 1 day} other{streak: {days} days}} · resets in {time}'**
  String lbDailyStreak(int days, String time);

  /// Reset countdown
  ///
  /// In en, this message translates to:
  /// **'resets in {time}'**
  String lbResetsIn(String time);

  /// Claim every completed challenge
  ///
  /// In en, this message translates to:
  /// **'CLAIM ALL'**
  String get lbClaimAll;

  /// Claim all, doubled by a rewarded ad
  ///
  /// In en, this message translates to:
  /// **'CLAIM ALL ×2'**
  String get lbClaimAllDouble;

  /// Claim all ×2 subline
  ///
  /// In en, this message translates to:
  /// **'one short ad, double the loot'**
  String get lbClaimAllDoubleLine;

  /// Link to weekly quests
  ///
  /// In en, this message translates to:
  /// **'WEEKLY QUESTS · {done}/{total}'**
  String lbWeeklyTeaser(String done, String total);

  /// Weekly teaser subline
  ///
  /// In en, this message translates to:
  /// **'the big loot drops Sunday'**
  String get lbWeeklyTeaserLine;

  /// Weekly quests screen title
  ///
  /// In en, this message translates to:
  /// **'WEEKLY'**
  String get lbWeeklyTitle;

  /// Weekly quests subtitle
  ///
  /// In en, this message translates to:
  /// **'Bigger snacks. Seven days to finish them.'**
  String get lbWeeklySubtitle;

  /// Reward summary
  ///
  /// In en, this message translates to:
  /// **'{coins}¢ · {xp} XP'**
  String lbRewardCoinsXp(String coins, String xp);

  /// Start a run in the named mode
  ///
  /// In en, this message translates to:
  /// **'PLAY {mode}'**
  String lbPlayMode(String mode);

  /// Achievements screen title
  ///
  /// In en, this message translates to:
  /// **'TROPHIES'**
  String get lbTrophiesTitle;

  /// Achievements subtitle
  ///
  /// In en, this message translates to:
  /// **'{unlocked} of {total}. The other {locked} are judging you.'**
  String lbTrophiesSubtitle(String unlocked, String total, String locked);

  /// Filter tab
  ///
  /// In en, this message translates to:
  /// **'ALL'**
  String get lbFilterAll;

  /// Filter tab
  ///
  /// In en, this message translates to:
  /// **'UNLOCKED {count}'**
  String lbFilterUnlocked(String count);

  /// Filter tab
  ///
  /// In en, this message translates to:
  /// **'LOCKED {count}'**
  String lbFilterLocked(String count);

  /// Achievements progress line
  ///
  /// In en, this message translates to:
  /// **'{pct}% COMPLETE · {claimed} CLAIMED · {waiting} WAITING'**
  String lbTrophiesSummary(String pct, String claimed, String waiting);

  /// Reward already claimed
  ///
  /// In en, this message translates to:
  /// **'CLAIMED'**
  String get lbClaimed;

  /// Coin reward button
  ///
  /// In en, this message translates to:
  /// **'+{coins}¢'**
  String lbCoinsReward(String coins);

  /// Battle pass screen title
  ///
  /// In en, this message translates to:
  /// **'SEASON'**
  String get lbSeasonTitle;

  /// Battle pass subtitle
  ///
  /// In en, this message translates to:
  /// **'{season} · {days, plural, =1{1 day left} other{{days} days left}}. Make them count.'**
  String lbSeasonSubtitle(String season, int days);

  /// Battle pass subtitle after the season ends
  ///
  /// In en, this message translates to:
  /// **'{season} · season over. A new one is coming.'**
  String lbSeasonEnded(String season);

  /// Tier label
  ///
  /// In en, this message translates to:
  /// **'TIER'**
  String get lbTier;

  /// Out of max tier
  ///
  /// In en, this message translates to:
  /// **'/ {max}'**
  String lbTierOf(String max);

  /// Premium battle pass track
  ///
  /// In en, this message translates to:
  /// **'PRO TRACK'**
  String get lbProTrack;

  /// XP progress to next tier
  ///
  /// In en, this message translates to:
  /// **'{xp} / {need} XP TO TIER {tier}'**
  String lbXpToTier(String xp, String need, String tier);

  /// Next reward header; track is FREE or PRO
  ///
  /// In en, this message translates to:
  /// **'NEXT UP · TIER {tier} · {track}'**
  String lbNextUp(String tier, String track);

  /// Distance to next reward
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 tier away. Eat faster.} other{{n} tiers away. Eat faster.}}'**
  String lbTiersAwayLine(int n);

  /// Short distance to a tier
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 TIER} other{{n} TIERS}}'**
  String lbTiersAway(int n);

  /// Rewarded ad for battle pass XP
  ///
  /// In en, this message translates to:
  /// **'+{xp} XP · WATCH AD'**
  String lbXpAd(String xp);

  /// Current tier marker
  ///
  /// In en, this message translates to:
  /// **'YOU ARE HERE'**
  String get lbYouAreHere;

  /// Free track label
  ///
  /// In en, this message translates to:
  /// **'FREE'**
  String get lbFree;

  /// Pro track label
  ///
  /// In en, this message translates to:
  /// **'PRO'**
  String get lbPro;

  /// Leaderboard screen title
  ///
  /// In en, this message translates to:
  /// **'RANKS'**
  String get lbRanksTitle;

  /// Leaderboard subtitle
  ///
  /// In en, this message translates to:
  /// **'Ranked by your best single run. No pressure.'**
  String get lbRanksSubtitle;

  /// Leaderboard tab
  ///
  /// In en, this message translates to:
  /// **'GLOBAL'**
  String get lbTabGlobal;

  /// Leaderboard tab
  ///
  /// In en, this message translates to:
  /// **'WEEKLY'**
  String get lbTabWeekly;

  /// Leaderboard tab
  ///
  /// In en, this message translates to:
  /// **'FRIENDS'**
  String get lbTabFriends;

  /// Pinned row with the player's rank
  ///
  /// In en, this message translates to:
  /// **'#{rank} · YOU · {name}'**
  String lbRanksYouRow(String rank, String name);

  /// Pinned row when the player has no rank yet
  ///
  /// In en, this message translates to:
  /// **'YOU · {name}'**
  String lbRanksYouUnranked(String name);

  /// Gap to #1
  ///
  /// In en, this message translates to:
  /// **'{gap} behind {leader}. Snack harder.'**
  String lbRanksGap(String gap, String leader);

  /// Pinned row when the player is first
  ///
  /// In en, this message translates to:
  /// **'You\'re #1. Everyone\'s chasing you.'**
  String get lbRanksLeader;

  /// Player only has easy runs
  ///
  /// In en, this message translates to:
  /// **'Easy runs don\'t rank. Normal is waiting.'**
  String get lbRanksEasyOnly;

  /// Leaderboard offline state
  ///
  /// In en, this message translates to:
  /// **'Ranks need the internet. Your snake doesn\'t.'**
  String get lbRanksOffline;

  /// Empty leaderboard
  ///
  /// In en, this message translates to:
  /// **'Nobody here yet. Be the first.'**
  String get lbRanksEmpty;

  /// Number of games played
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 run} other{{n} runs}}'**
  String lbRunsCount(int n);

  /// Profile screen title
  ///
  /// In en, this message translates to:
  /// **'PROFILE'**
  String get lbProfileTitle;

  /// Profile subtitle
  ///
  /// In en, this message translates to:
  /// **'Your snake, by the numbers.'**
  String get lbProfileSubtitle;

  /// Fun fact label
  ///
  /// In en, this message translates to:
  /// **'FUN FACT'**
  String get lbFunFact;

  /// Profile fun fact; pies = apples / 10, shown from 10 apples up
  ///
  /// In en, this message translates to:
  /// **'{apples} apples eaten. That\'s about {pies, plural, =1{1 pie} other{{pies} pies}}.'**
  String lbFunApples(String apples, int pies);

  /// Profile fun fact: total play time
  ///
  /// In en, this message translates to:
  /// **'{minutes, plural, =1{1 minute} other{{minutes} minutes}} of slithering. Hydrate.'**
  String lbFunMinutes(int minutes);

  /// Profile fun fact: power-ups collected
  ///
  /// In en, this message translates to:
  /// **'{powerups, plural, =1{1 power-up} other{{powerups} power-ups}} grabbed. Greedy, love it.'**
  String lbFunPowerups(int powerups);

  /// Sync status
  ///
  /// In en, this message translates to:
  /// **'PROGRESS SYNCED'**
  String get lbSynced;

  /// Sync status line
  ///
  /// In en, this message translates to:
  /// **'Offline? Play anyway. We\'ll catch up later.'**
  String get lbSyncedLine;

  /// Sync status with unsent changes
  ///
  /// In en, this message translates to:
  /// **'SYNC PENDING'**
  String get lbSyncPending;

  /// Guest account status
  ///
  /// In en, this message translates to:
  /// **'PLAYING AS GUEST'**
  String get lbGuest;

  /// Guest account line
  ///
  /// In en, this message translates to:
  /// **'Link an account to keep this snake forever.'**
  String get lbGuestLine;

  /// Sign-in provider chip
  ///
  /// In en, this message translates to:
  /// **'SIGNED IN · {provider}'**
  String lbSignedInWith(String provider);

  /// Stat tile
  ///
  /// In en, this message translates to:
  /// **'BEST'**
  String get lbStatBest;

  /// Stat tile
  ///
  /// In en, this message translates to:
  /// **'GAMES'**
  String get lbStatGames;

  /// Stat tile
  ///
  /// In en, this message translates to:
  /// **'PLAY TIME'**
  String get lbStatPlayTime;

  /// Stat tile
  ///
  /// In en, this message translates to:
  /// **'AVERAGE'**
  String get lbStatAverage;

  /// Stat tile
  ///
  /// In en, this message translates to:
  /// **'FOOD EATEN'**
  String get lbStatFood;

  /// Stat tile
  ///
  /// In en, this message translates to:
  /// **'POWER-UPS'**
  String get lbStatPowerups;

  /// Link to statistics
  ///
  /// In en, this message translates to:
  /// **'STATS'**
  String get lbStats;

  /// Link to replays
  ///
  /// In en, this message translates to:
  /// **'REPLAYS'**
  String get lbReplays;

  /// Link to friends
  ///
  /// In en, this message translates to:
  /// **'FRIENDS'**
  String get lbFriends;

  /// Link to achievements
  ///
  /// In en, this message translates to:
  /// **'TROPHIES'**
  String get lbTrophies;

  /// Friends online count
  ///
  /// In en, this message translates to:
  /// **'{count} ON'**
  String lbFriendsOn(String count);

  /// Store screen title
  ///
  /// In en, this message translates to:
  /// **'STORE'**
  String get lbStoreTitle;

  /// Store subtitle, Pro tab
  ///
  /// In en, this message translates to:
  /// **'No ads. All the drip. Your call.'**
  String get lbStoreSubPro;

  /// Store subtitle, Coins tab
  ///
  /// In en, this message translates to:
  /// **'Coins for the impatient.'**
  String get lbStoreSubCoins;

  /// Store subtitle, Themes tab
  ///
  /// In en, this message translates to:
  /// **'New board, same bad habits.'**
  String get lbStoreSubThemes;

  /// Store subtitle, Skins tab
  ///
  /// In en, this message translates to:
  /// **'Same snake. Way more drip.'**
  String get lbStoreSubSkins;

  /// Store subtitle, Trails tab
  ///
  /// In en, this message translates to:
  /// **'Leave a mark.'**
  String get lbStoreSubTrails;

  /// Store subtitle, Power-ups tab
  ///
  /// In en, this message translates to:
  /// **'Tiny cheats. Fully legal.'**
  String get lbStoreSubPowerups;

  /// Coin balance label
  ///
  /// In en, this message translates to:
  /// **'SNAKE COINS'**
  String get lbSnakeCoins;

  /// Free coins for a rewarded ad
  ///
  /// In en, this message translates to:
  /// **'+{coins}¢ FREE'**
  String lbFreeCoins(String coins);

  /// Free coins subline
  ///
  /// In en, this message translates to:
  /// **'watch a short ad'**
  String get lbFreeCoinsLine;

  /// Subscription product name
  ///
  /// In en, this message translates to:
  /// **'SNAKE CLASSIC PRO'**
  String get lbProName;

  /// Pro perk
  ///
  /// In en, this message translates to:
  /// **'No ads. Not one. Ever.'**
  String get lbProPerkNoAds;

  /// Pro perk
  ///
  /// In en, this message translates to:
  /// **'A free revive, every single run'**
  String get lbProPerkRevive;

  /// Pro perk
  ///
  /// In en, this message translates to:
  /// **'Play in all {count} painted worlds'**
  String lbProPerkThemes(String count);

  /// Pro perk
  ///
  /// In en, this message translates to:
  /// **'Wear any of {skins} skins and {trails} trails'**
  String lbProPerkCosmetics(String skins, String trails);

  /// Pro perk
  ///
  /// In en, this message translates to:
  /// **'Reach coin-shop goals twice as fast'**
  String get lbProPerkCoins;

  /// Subscription period
  ///
  /// In en, this message translates to:
  /// **'MONTHLY'**
  String get lbMonthly;

  /// Subscription period
  ///
  /// In en, this message translates to:
  /// **'YEARLY'**
  String get lbYearly;

  /// Under the monthly price
  ///
  /// In en, this message translates to:
  /// **'per month'**
  String get lbPerMonth;

  /// Subscribe button
  ///
  /// In en, this message translates to:
  /// **'GO PRO'**
  String get lbGoPro;

  /// Shown instead of GO PRO for subscribers
  ///
  /// In en, this message translates to:
  /// **'PRO IS ON'**
  String get lbProActive;

  /// Under PRO IS ON
  ///
  /// In en, this message translates to:
  /// **'Thanks for backing the snake.'**
  String get lbProActiveLine;

  /// Store legal footer
  ///
  /// In en, this message translates to:
  /// **'Prices come from your app store. Cancel anytime.'**
  String get lbStoreFooter;

  /// Restore purchases link
  ///
  /// In en, this message translates to:
  /// **'RESTORE PURCHASES'**
  String get lbRestorePurchases;

  /// Store footer, under RESTORE PURCHASES: purchases belong to the account that bought them
  ///
  /// In en, this message translates to:
  /// **'Have more than one account? Purchases stay with the account you bought them on. Sign in with that one to restore them.'**
  String get lbRestoreAccountHint;

  /// Settings, under Restore Purchases
  ///
  /// In en, this message translates to:
  /// **'Sign in with the account you bought on'**
  String get settingsRestoreSubtitle;

  /// Dialog title: a purchase belongs to a different Snake Classic account
  ///
  /// In en, this message translates to:
  /// **'Bought on another account'**
  String get purchaseOtherAccountTitle;

  /// Dialog body: a purchase belongs to a different Snake Classic account
  ///
  /// In en, this message translates to:
  /// **'This purchase was made while you were signed in to a different Snake Classic account, and it stays with that account. If you have more than one account, sign in with the one you used to buy it.'**
  String get purchaseOtherAccountBody;

  /// Buy button with the store price
  ///
  /// In en, this message translates to:
  /// **'BUY · {price}'**
  String lbBuyPrice(String price);

  /// Buy with coins
  ///
  /// In en, this message translates to:
  /// **'BUY · {coins}¢'**
  String lbBuyCoins(String coins);

  /// Under a buy button for Pro-included items
  ///
  /// In en, this message translates to:
  /// **'or free with Pro'**
  String get lbOrFreeWithPro;

  /// Item in use
  ///
  /// In en, this message translates to:
  /// **'EQUIPPED'**
  String get lbEquipped;

  /// Equip an owned item
  ///
  /// In en, this message translates to:
  /// **'EQUIP'**
  String get lbEquip;

  /// Skin tagline
  ///
  /// In en, this message translates to:
  /// **'Rich. Famous. A little smug.'**
  String get lbSkinTagGolden;

  /// Skin tagline
  ///
  /// In en, this message translates to:
  /// **'Hot to the touch.'**
  String get lbSkinTagFire;

  /// Skin tagline
  ///
  /// In en, this message translates to:
  /// **'Cool under pressure.'**
  String get lbSkinTagIce;

  /// Skin tagline
  ///
  /// In en, this message translates to:
  /// **'Shockingly fast.'**
  String get lbSkinTagElectric;

  /// Skin tagline
  ///
  /// In en, this message translates to:
  /// **'All of them. At once.'**
  String get lbSkinTagRainbow;

  /// Skin tagline
  ///
  /// In en, this message translates to:
  /// **'Visible from space.'**
  String get lbSkinTagNeon;

  /// Skin tagline
  ///
  /// In en, this message translates to:
  /// **'Now you see it.'**
  String get lbSkinTagShadow;

  /// Skin tagline
  ///
  /// In en, this message translates to:
  /// **'Contains multitudes.'**
  String get lbSkinTagGalaxy;

  /// Skin tagline
  ///
  /// In en, this message translates to:
  /// **'Handle with care.'**
  String get lbSkinTagCrystal;

  /// Skin tagline
  ///
  /// In en, this message translates to:
  /// **'Big universe energy.'**
  String get lbSkinTagCosmic;

  /// Skin tagline
  ///
  /// In en, this message translates to:
  /// **'Legally not a dragon.'**
  String get lbSkinTagDragon;

  /// Settings screen title
  ///
  /// In en, this message translates to:
  /// **'SETTINGS'**
  String get lbSettingsTitle;

  /// Settings subtitle
  ///
  /// In en, this message translates to:
  /// **'Tweak it till it feels right.'**
  String get lbSettingsSubtitle;

  /// Section label
  ///
  /// In en, this message translates to:
  /// **'CONTROLS'**
  String get lbControls;

  /// Control layout
  ///
  /// In en, this message translates to:
  /// **'SWIPE'**
  String get lbCtrlSwipe;

  /// Control layout subline
  ///
  /// In en, this message translates to:
  /// **'anywhere'**
  String get lbCtrlSwipeSub;

  /// Control layout
  ///
  /// In en, this message translates to:
  /// **'D-PAD'**
  String get lbCtrlDpad;

  /// Control layout subline
  ///
  /// In en, this message translates to:
  /// **'4 arrows'**
  String get lbCtrlDpadSub;

  /// Control layout
  ///
  /// In en, this message translates to:
  /// **'TURN'**
  String get lbCtrlTurn;

  /// Control layout subline
  ///
  /// In en, this message translates to:
  /// **'left · right'**
  String get lbCtrlTurnSub;

  /// Control layout
  ///
  /// In en, this message translates to:
  /// **'STICK'**
  String get lbCtrlStick;

  /// Control layout subline
  ///
  /// In en, this message translates to:
  /// **'floating'**
  String get lbCtrlStickSub;

  /// Tag on the Swipe control choice
  ///
  /// In en, this message translates to:
  /// **'Classic'**
  String get lbCtrlTagSwipe;

  /// Tag on the D-pad control choice
  ///
  /// In en, this message translates to:
  /// **'Precise'**
  String get lbCtrlTagDpad;

  /// Tag on the Turn buttons control choice
  ///
  /// In en, this message translates to:
  /// **'Relaxed'**
  String get lbCtrlTagTurn;

  /// Tag on the floating stick control choice (the developer's own pick)
  ///
  /// In en, this message translates to:
  /// **'Creator\'s favorite'**
  String get lbCtrlTagStick;

  /// Second line under 'Push to steer' on the floating stick: the four directions
  ///
  /// In en, this message translates to:
  /// **'Slide up, down, left or right'**
  String get gameJoystickHintDetail;

  /// Section label
  ///
  /// In en, this message translates to:
  /// **'GAMEPLAY'**
  String get lbGameplay;

  /// Setting row
  ///
  /// In en, this message translates to:
  /// **'MODE'**
  String get lbMode;

  /// Setting row
  ///
  /// In en, this message translates to:
  /// **'BOARD'**
  String get lbBoard;

  /// Setting row
  ///
  /// In en, this message translates to:
  /// **'DIFFICULTY'**
  String get lbDifficulty;

  /// Setting: crash replay length
  ///
  /// In en, this message translates to:
  /// **'CRASH REPLAY'**
  String get lbCrashReplay;

  /// Crash replay subline
  ///
  /// In en, this message translates to:
  /// **'how long we rub it in'**
  String get lbCrashReplaySub;

  /// High refresh rate toggle title: the screen's real top refresh rate, e.g. 90 HZ
  ///
  /// In en, this message translates to:
  /// **'{rate} HZ'**
  String lbHighRefreshRate(String rate);

  /// High refresh rate toggle title when the screen's top rate is unknown or 60 Hz
  ///
  /// In en, this message translates to:
  /// **'HIGH REFRESH RATE'**
  String get lbHighRefreshRateGeneric;

  /// Subline of the disabled high refresh rate toggle on a single-rate screen
  ///
  /// In en, this message translates to:
  /// **'not available on this screen'**
  String get settingsHighRefreshUnavailable;

  /// Section label
  ///
  /// In en, this message translates to:
  /// **'THEME'**
  String get lbTheme;

  /// Theme section aside
  ///
  /// In en, this message translates to:
  /// **'{theme} · {free} FREE · {premium} PREMIUM'**
  String lbThemeAside(String theme, String free, String premium);

  /// Section label
  ///
  /// In en, this message translates to:
  /// **'SOUND & FEEL'**
  String get lbSoundFeel;

  /// Setting row
  ///
  /// In en, this message translates to:
  /// **'SOUND FX'**
  String get lbSoundFx;

  /// Sound subline
  ///
  /// In en, this message translates to:
  /// **'crunchy, as intended'**
  String get lbSoundFxSub;

  /// Setting row
  ///
  /// In en, this message translates to:
  /// **'MUSIC'**
  String get lbMusic;

  /// Setting row
  ///
  /// In en, this message translates to:
  /// **'HAPTICS'**
  String get lbHaptics;

  /// Haptics subline
  ///
  /// In en, this message translates to:
  /// **'tiny buzz on every bite'**
  String get lbHapticsSub;

  /// High refresh rate setting
  ///
  /// In en, this message translates to:
  /// **'120 HZ'**
  String get lb120Hz;

  /// High refresh rate subline
  ///
  /// In en, this message translates to:
  /// **'smooth like butter (if your phone is)'**
  String get lb120HzSub;

  /// Footer link
  ///
  /// In en, this message translates to:
  /// **'REPLAY TUTORIAL'**
  String get lbReplayTutorial;

  /// Footer link
  ///
  /// In en, this message translates to:
  /// **'PRIVACY'**
  String get lbPrivacy;

  /// Multiplayer lobby title
  ///
  /// In en, this message translates to:
  /// **'VERSUS'**
  String get lbVersusTitle;

  /// Multiplayer subtitle
  ///
  /// In en, this message translates to:
  /// **'Real people. Real snakes. Real beef.'**
  String get lbVersusSubtitle;

  /// Stat
  ///
  /// In en, this message translates to:
  /// **'WINS'**
  String get lbWins;

  /// Stat
  ///
  /// In en, this message translates to:
  /// **'LOSSES'**
  String get lbLosses;

  /// Stat
  ///
  /// In en, this message translates to:
  /// **'DRAWS'**
  String get lbDraws;

  /// Stat
  ///
  /// In en, this message translates to:
  /// **'RATING'**
  String get lbRating;

  /// Section label
  ///
  /// In en, this message translates to:
  /// **'QUICK MATCH'**
  String get lbQuickMatch;

  /// Quick match line
  ///
  /// In en, this message translates to:
  /// **'1v1 Classic. We find you a rival in seconds.'**
  String get lbQuickMatchLine;

  /// Start matchmaking
  ///
  /// In en, this message translates to:
  /// **'FIND MATCH'**
  String get lbFindMatch;

  /// Matchmaking in progress
  ///
  /// In en, this message translates to:
  /// **'SNIFFING OUT A RIVAL… {secs}s'**
  String lbSearching(String secs);

  /// Cancel
  ///
  /// In en, this message translates to:
  /// **'CANCEL'**
  String get lbCancel;

  /// Join by room code
  ///
  /// In en, this message translates to:
  /// **'GOT A CODE?'**
  String get lbGotCode;

  /// Room code hint
  ///
  /// In en, this message translates to:
  /// **'Six letters. Case doesn\'t matter. Friendship might.'**
  String get lbGotCodeLine;

  /// Create a private room
  ///
  /// In en, this message translates to:
  /// **'CREATE ROOM'**
  String get lbCreateRoom;

  /// Create room line
  ///
  /// In en, this message translates to:
  /// **'Invite a friend. Or a frenemy.'**
  String get lbCreateRoomLine;

  /// Bot opponent note
  ///
  /// In en, this message translates to:
  /// **'Nobody brave online? The house snake joins after 15s. It doesn\'t trash talk.'**
  String get lbHouseSnake;

  /// Tournaments link
  ///
  /// In en, this message translates to:
  /// **'TOURNAMENTS · LIVE'**
  String get lbTournamentsLive;

  /// Tournaments link subline
  ///
  /// In en, this message translates to:
  /// **'Bronze free · Silver & Gold entries'**
  String get lbTournamentsLine;

  /// Multiplayer room title
  ///
  /// In en, this message translates to:
  /// **'ROOM'**
  String get lbRoomTitle;

  /// Room subtitle
  ///
  /// In en, this message translates to:
  /// **'Share the code. Wait nervously.'**
  String get lbRoomSubtitle;

  /// Players in the room
  ///
  /// In en, this message translates to:
  /// **'PLAYERS {count}/{max}'**
  String lbPlayersCount(String count, String max);

  /// The player
  ///
  /// In en, this message translates to:
  /// **'YOU'**
  String get lbYou;

  /// The opponent
  ///
  /// In en, this message translates to:
  /// **'RIVAL'**
  String get lbRival;

  /// Player not ready yet
  ///
  /// In en, this message translates to:
  /// **'WAITING · tap ready, hero'**
  String get lbWaitingYou;

  /// Opponent not ready yet
  ///
  /// In en, this message translates to:
  /// **'WAITING'**
  String get lbWaiting;

  /// Opponent is ready
  ///
  /// In en, this message translates to:
  /// **'READY · stretching menacingly'**
  String get lbReadyThem;

  /// Player is ready
  ///
  /// In en, this message translates to:
  /// **'READY · nerves of steel'**
  String get lbReadyYou;

  /// Ready countdown label
  ///
  /// In en, this message translates to:
  /// **'READY CHECK'**
  String get lbReadyCheck;

  /// Ready button
  ///
  /// In en, this message translates to:
  /// **'READY'**
  String get lbReady;

  /// Leave the room
  ///
  /// In en, this message translates to:
  /// **'LEAVE ROOM'**
  String get lbLeaveRoom;

  /// Versus divider
  ///
  /// In en, this message translates to:
  /// **'VS'**
  String get lbVs;

  /// Match in progress
  ///
  /// In en, this message translates to:
  /// **'LIVE'**
  String get lbLive;

  /// Opponent leads
  ///
  /// In en, this message translates to:
  /// **'{rival} is {gap} points ahead. Rude.'**
  String lbMatchBehind(String rival, String gap);

  /// Player leads
  ///
  /// In en, this message translates to:
  /// **'You\'re {gap} ahead. Don\'t get cocky.'**
  String lbMatchAhead(String gap);

  /// Scores tied
  ///
  /// In en, this message translates to:
  /// **'Dead even. Eat something.'**
  String get lbMatchTied;

  /// Match result
  ///
  /// In en, this message translates to:
  /// **'VICTORY'**
  String get lbVictory;

  /// Victory line
  ///
  /// In en, this message translates to:
  /// **'You out-snaked {rival}.'**
  String lbVictoryLine(String rival);

  /// Match result
  ///
  /// In en, this message translates to:
  /// **'DEFEAT'**
  String get lbDefeat;

  /// Defeat line
  ///
  /// In en, this message translates to:
  /// **'{rival} took this one.'**
  String lbDefeatLine(String rival);

  /// Defeat when both crashed
  ///
  /// In en, this message translates to:
  /// **'Both snakes crashed. Their score decided it.'**
  String get lbDefeatBothCrashed;

  /// Defeat joke line
  ///
  /// In en, this message translates to:
  /// **'{rival} will be insufferable now.'**
  String lbDefeatLine2(String rival);

  /// Match result
  ///
  /// In en, this message translates to:
  /// **'DRAW'**
  String get lbDraw;

  /// Draw line
  ///
  /// In en, this message translates to:
  /// **'Perfectly balanced. Rematch?'**
  String get lbDrawLine;

  /// Versus result footer under a VICTORY
  ///
  /// In en, this message translates to:
  /// **'Every win is just a title defense waiting to happen.'**
  String get lbVersusFooterVictory;

  /// Versus result footer under a DRAW
  ///
  /// In en, this message translates to:
  /// **'Every draw is just a tiebreaker waiting to happen.'**
  String get lbVersusFooterDraw;

  /// Versus result footer under a DEFEAT
  ///
  /// In en, this message translates to:
  /// **'Every loss is just a rematch waiting to happen.'**
  String get lbVersusFooterDefeat;

  /// Versus match header badge once the match is over (replaces LIVE). Keep it one short word.
  ///
  /// In en, this message translates to:
  /// **'FINAL'**
  String get lbFinal;

  /// Versus status line under the board once the match has ended (replaces the live 'X is N points ahead' taunts).
  ///
  /// In en, this message translates to:
  /// **'Match over.'**
  String get lbMatchOver;

  /// Stat
  ///
  /// In en, this message translates to:
  /// **'LENGTH'**
  String get lbLength;

  /// Time survived
  ///
  /// In en, this message translates to:
  /// **'SURVIVED'**
  String get lbSurvived;

  /// Play the same rival again
  ///
  /// In en, this message translates to:
  /// **'REMATCH'**
  String get lbRematch;

  /// Return to the lobby
  ///
  /// In en, this message translates to:
  /// **'BACK TO LOBBY'**
  String get lbBackToLobby;

  /// Rewarded interstitial intro title
  ///
  /// In en, this message translates to:
  /// **'AD BREAK'**
  String get lbAdBreak;

  /// Intro: states the reward plainly
  ///
  /// In en, this message translates to:
  /// **'An ad plays next. Watch it all for {coins} coins?'**
  String lbAdBreakLine(String coins);

  /// Intro: secondary line
  ///
  /// In en, this message translates to:
  /// **'Or take a short one with no coins.'**
  String get lbAdBreakLine2;

  /// Intro countdown with skip notice
  ///
  /// In en, this message translates to:
  /// **'STARTS IN {secs} · OR PICK THE SHORT AD'**
  String lbAdStartsIn(String secs);

  /// Reward chip
  ///
  /// In en, this message translates to:
  /// **'+{coins}¢ WHEN IT ENDS'**
  String lbAdRewardWhenEnds(String coins);

  /// Start the ad now
  ///
  /// In en, this message translates to:
  /// **'WATCH NOW'**
  String get lbWatchNow;

  /// Decline the rewarded ad; a short plain interstitial plays instead, with no coins
  ///
  /// In en, this message translates to:
  /// **'SHORT AD'**
  String get lbShortAd;

  /// Back gesture picks the short ad
  ///
  /// In en, this message translates to:
  /// **'The back gesture picks the short ad, too.'**
  String get lbAdBackHint;

  /// Tap-absorbing curtain before a full-screen ad
  ///
  /// In en, this message translates to:
  /// **'AD STARTING…'**
  String get lbAdStarting;

  /// Rewarded ad not filled
  ///
  /// In en, this message translates to:
  /// **'No ad right now. Try again in a sec.'**
  String get lbNoAdNow;

  /// Server error
  ///
  /// In en, this message translates to:
  /// **'Our servers bonked. Your progress is safe on this phone.'**
  String get lbServerDown;

  /// Home Versus block subtitle when the rating is unknown
  ///
  /// In en, this message translates to:
  /// **'1v1 · real rivals'**
  String get lbHomeVersusSubOffline;

  /// Home Season block subtitle when unlocked Season rewards are waiting to be claimed
  ///
  /// In en, this message translates to:
  /// **'Tier {tier} · {count, plural, =1{1 reward to claim} other{{count} rewards to claim}}'**
  String lbHomeSeasonClaim(String tier, int count);

  /// Home Season block subtitle when no season is active
  ///
  /// In en, this message translates to:
  /// **'Earn XP every run'**
  String get lbHomeSeasonSubNone;

  /// Menu item
  ///
  /// In en, this message translates to:
  /// **'HOW TO PLAY'**
  String get lbMenuHowToPlay;

  /// Menu item
  ///
  /// In en, this message translates to:
  /// **'TOURNAMENTS'**
  String get lbMenuTournaments;

  /// Menu item: version and credits
  ///
  /// In en, this message translates to:
  /// **'ABOUT'**
  String get lbMenuAbout;

  /// Menu item subline
  ///
  /// In en, this message translates to:
  /// **'Swipes, modes, power-ups'**
  String get lbMenuHowToPlaySub;

  /// Menu item subline
  ///
  /// In en, this message translates to:
  /// **'version, credits, legal'**
  String get lbMenuAboutSub;

  /// Home menu tile hint under Friends
  ///
  /// In en, this message translates to:
  /// **'Add rivals, see who\'s on'**
  String get lbMenuFriendsSub;

  /// Home menu tile hint under Trophies
  ///
  /// In en, this message translates to:
  /// **'Milestones to unlock'**
  String get lbMenuTrophiesSub;

  /// Empty state when a list could not be fetched (offline / server unreachable). Not 'nothing here'.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load'**
  String get lbLoadFailedTitle;

  /// Line under lbLoadFailedTitle; a TRY AGAIN button follows.
  ///
  /// In en, this message translates to:
  /// **'Check your connection, then try again. Your progress is safe on this phone.'**
  String get lbLoadFailedLine;

  /// Aside next to the loadout label when nothing is armed; one power-up can be armed per run
  ///
  /// In en, this message translates to:
  /// **'TAP ONE TO ARM'**
  String get lbSetupLoadoutNone;

  /// Aside next to the loadout label: the armed power-up
  ///
  /// In en, this message translates to:
  /// **'{name} ARMED'**
  String lbSetupLoadoutArmedOne(String name);

  /// Number of a power-up owned
  ///
  /// In en, this message translates to:
  /// **'×{count}'**
  String lbOwnedCount(String count);

  /// Home chip showing the power-up armed for the next run
  ///
  /// In en, this message translates to:
  /// **'ARMED · {name}'**
  String lbArmedChip(String name);

  /// First-time sign-in: note under the guest button on platforms that show Sign in with Apple (iOS, macOS)
  ///
  /// In en, this message translates to:
  /// **'Guests can play and save progress locally, but cannot make purchases. Sign in with Apple, Google or Email when you are ready to subscribe or buy.'**
  String get lbGuestNoteApple;

  /// First-time sign-in: note under the guest button on platforms without Sign in with Apple (Android and others)
  ///
  /// In en, this message translates to:
  /// **'Guests can play and save progress locally, but cannot make purchases. Sign in with Google or Email when you are ready to subscribe or buy.'**
  String get lbGuestNoteNoApple;

  /// First-time sign-in: screen title (cell font) while the Privacy Policy and Terms are shown
  ///
  /// In en, this message translates to:
  /// **'PRIVACY + TERMS'**
  String get lbAuthLegalTitle;

  /// Re-consent screen title (cell font) shown when the Privacy Policy or Terms changed
  ///
  /// In en, this message translates to:
  /// **'TERMS UPDATED'**
  String get lbConsentTitle;

  /// Email sign-in screen title (cell font)
  ///
  /// In en, this message translates to:
  /// **'EMAIL'**
  String get lbEmailTitle;

  /// Email screen title (cell font) when a guest links an email account
  ///
  /// In en, this message translates to:
  /// **'SAVE PROGRESS'**
  String get lbEmailLinkTitle;

  /// Username setup screen title (cell font)
  ///
  /// In en, this message translates to:
  /// **'USERNAME'**
  String get lbUsernameTitle;

  /// Accessibility label for the button that reveals the password
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get lbShowPassword;

  /// Accessibility label for the button that hides the password
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get lbHidePassword;

  /// Account chip when the sign-in provider is unknown
  ///
  /// In en, this message translates to:
  /// **'SIGNED IN'**
  String get lbSignedIn;

  /// Sign-in provider name in the SIGNED IN chip
  ///
  /// In en, this message translates to:
  /// **'GOOGLE'**
  String get lbProviderGoogle;

  /// Sign-in provider name in the SIGNED IN chip
  ///
  /// In en, this message translates to:
  /// **'APPLE'**
  String get lbProviderApple;

  /// Sign-in provider name in the SIGNED IN chip
  ///
  /// In en, this message translates to:
  /// **'EMAIL'**
  String get lbProviderEmail;

  /// Statistics screen subtitle
  ///
  /// In en, this message translates to:
  /// **'Every run, counted. Even the bad ones.'**
  String get lbStatsSubtitle;

  /// Score trend: improving
  ///
  /// In en, this message translates to:
  /// **'CLIMBING'**
  String get lbTrendUp;

  /// Score trend: declining
  ///
  /// In en, this message translates to:
  /// **'SLIPPING'**
  String get lbTrendDown;

  /// Score trend: stable
  ///
  /// In en, this message translates to:
  /// **'STEADY'**
  String get lbTrendFlat;

  /// Replays screen subtitle (replays are device-local)
  ///
  /// In en, this message translates to:
  /// **'Kept on this device. Never uploaded.'**
  String get lbReplaysSubtitle;

  /// Replay viewer title
  ///
  /// In en, this message translates to:
  /// **'REPLAY'**
  String get lbReplayTitle;

  /// Replay outcome when the run did not end in a crash
  ///
  /// In en, this message translates to:
  /// **'ENDED'**
  String get lbReplayEnded;

  /// Playback speed option, e.g. 0.5×
  ///
  /// In en, this message translates to:
  /// **'{speed}×'**
  String lbSpeedX(String speed);

  /// Pause playback button label
  ///
  /// In en, this message translates to:
  /// **'PAUSE'**
  String get lbPause;

  /// Replay viewer: step one frame back
  ///
  /// In en, this message translates to:
  /// **'PREVIOUS FRAME'**
  String get lbReplayPrevFrame;

  /// Replay viewer: step one frame forward
  ///
  /// In en, this message translates to:
  /// **'NEXT FRAME'**
  String get lbReplayNextFrame;

  /// Friends screen subtitle
  ///
  /// In en, this message translates to:
  /// **'Snakes you know. Rivals you\'ll beat.'**
  String get lbFriendsSubtitle;

  /// Compact duration, days and hours (reset countdowns)
  ///
  /// In en, this message translates to:
  /// **'{d}d {h}h'**
  String lbDurDayHour(String d, String h);

  /// Daily bonus popup streak chip
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{1 DAY STREAK} other{{days} DAY STREAK}}'**
  String lbBonusStreak(int days);

  /// Achievement points chip
  ///
  /// In en, this message translates to:
  /// **'{points} PTS'**
  String lbPoints(String points);

  /// Button that reloads a list from the server
  ///
  /// In en, this message translates to:
  /// **'REFRESH'**
  String get lbRefresh;

  /// Route error screen title: the link pointed at a screen this build does not have
  ///
  /// In en, this message translates to:
  /// **'LOST THE TRAIL'**
  String get lbRouteErrorTitle;

  /// Route error screen body
  ///
  /// In en, this message translates to:
  /// **'That screen does not exist in this version of the game.'**
  String get lbRouteErrorBody;

  /// Route error screen button: go to the home screen
  ///
  /// In en, this message translates to:
  /// **'BACK TO HOME'**
  String get lbRouteErrorHome;

  /// Settings footer: app version, e.g. v7.0.0
  ///
  /// In en, this message translates to:
  /// **'v{version}'**
  String lbVersionShort(String version);

  /// Settings row that opens the list of every gesture and key
  ///
  /// In en, this message translates to:
  /// **'GESTURES & KEYS'**
  String get lbCtrlReference;

  /// Subtitle of the gestures and keys row
  ///
  /// In en, this message translates to:
  /// **'what every swipe and key does'**
  String get lbCtrlReferenceSub;

  /// Screen-reader label for a locked premium theme swatch
  ///
  /// In en, this message translates to:
  /// **'{theme}, locked'**
  String lbThemeSwatchLocked(String theme);

  /// Settings row that opens the language picker
  ///
  /// In en, this message translates to:
  /// **'APP LANGUAGE'**
  String get lbLanguageRow;

  /// Store / Pro screen: secondary line under the yearly plan price
  ///
  /// In en, this message translates to:
  /// **'per year · best value'**
  String get lbPerYearBestValue;

  /// Store / Pro screen: line under the yearly plan price, with the yearly price spread over 12 months (store-formatted, e.g. $4.17)
  ///
  /// In en, this message translates to:
  /// **'per year\n{perMonth}/month'**
  String lbPerYearPerMonth(String perMonth);

  /// Strip over the Pro plans while a sale runs
  ///
  /// In en, this message translates to:
  /// **'PRO SALE: {percent}% OFF'**
  String storeSaleTitle(int percent);

  /// Under storeSaleTitle: when the sale ends (date is e.g. 'Jan 3, 9:00 PM', local time) and that renewals keep the sale price
  ///
  /// In en, this message translates to:
  /// **'Ends {date}. Your plan renews at the sale price.'**
  String storeSaleEnds(String date);

  /// Small badge on each Pro plan during a sale; keep it very short
  ///
  /// In en, this message translates to:
  /// **'{percent}% OFF'**
  String storeSaleChip(int percent);

  /// Subtitle of Home's Store tile during a Pro sale; about 22 characters
  ///
  /// In en, this message translates to:
  /// **'Pro is {percent}% off'**
  String lbHomeStoreSale(int percent);

  /// Badge on the yearly plan: how much cheaper it is than 12 monthly payments, rounded down
  ///
  /// In en, this message translates to:
  /// **'SAVE {percent}%'**
  String storeSavePercent(int percent);

  /// Under the Start free trial button. period is storePerMonth / storePerYear (e.g. /year)
  ///
  /// In en, this message translates to:
  /// **'{days} days free, then {price}{period}. Cancel before the trial ends and you won\'t be charged.'**
  String storePlanTermsTrial(int days, String price, String period);

  /// Under the GO PRO button. period is storePerMonth / storePerYear (e.g. /year)
  ///
  /// In en, this message translates to:
  /// **'{price}{period}, renews automatically. Cancel anytime.'**
  String storePlanTermsRenew(String price, String period);

  /// Pro screen: section label above the extra Pro perks (spawn boosts, tournament entries)
  ///
  /// In en, this message translates to:
  /// **'ALSO INCLUDED'**
  String get lbProAlsoIncluded;

  /// Battle pass chip when the player is on the free track only
  ///
  /// In en, this message translates to:
  /// **'FREE TRACK'**
  String get lbFreeTrack;

  /// Battle pass subtitle in the last day; left is e.g. '5h left' or 'Ending soon'
  ///
  /// In en, this message translates to:
  /// **'{season} · {left}. Make them count.'**
  String lbSeasonSubtitleSoon(String season, String left);

  /// Label over a tournament countdown
  ///
  /// In en, this message translates to:
  /// **'ENDS IN'**
  String get lbEndsIn;

  /// Label over an upcoming tournament countdown
  ///
  /// In en, this message translates to:
  /// **'STARTS IN'**
  String get lbStartsIn;

  /// Title of the in-app design feedback sheet. Must stay this neutral question: both UI designs ask it word for word so their answers compare.
  ///
  /// In en, this message translates to:
  /// **'How\'s the game feeling?'**
  String get dfTitle;

  /// One line under the design feedback title
  ///
  /// In en, this message translates to:
  /// **'Rate it from 1 to 5. A comment is optional.'**
  String get dfBody;

  /// Label under the lowest (1) end of the 1–5 rating row
  ///
  /// In en, this message translates to:
  /// **'Not great'**
  String get dfLow;

  /// Label under the highest (5) end of the 1–5 rating row
  ///
  /// In en, this message translates to:
  /// **'Love it'**
  String get dfHigh;

  /// Screen-reader label for one rating block, e.g. '4 out of 5'
  ///
  /// In en, this message translates to:
  /// **'{rating} out of 5'**
  String dfRatingOption(int rating);

  /// Second question on the feedback sheet: one optional tap on a topic. Shown whatever the rating is
  ///
  /// In en, this message translates to:
  /// **'What should we fix first? (optional)'**
  String get dfFixFirst;

  /// Feedback topic: the game is too hard
  ///
  /// In en, this message translates to:
  /// **'Too hard'**
  String get dfTooHard;

  /// Label of the optional comment field on the feedback sheet
  ///
  /// In en, this message translates to:
  /// **'Comment (optional)'**
  String get dfCommentLabel;

  /// Button that sends the feedback answer
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get dfSend;

  /// Button that closes the feedback sheet without answering
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get dfNotNow;

  /// Snackbar shown after feedback is sent
  ///
  /// In en, this message translates to:
  /// **'Thanks — that really helps.'**
  String get dfThanks;

  /// Home tile title: get a free power-up for watching a rewarded ad
  ///
  /// In en, this message translates to:
  /// **'POWER-UP'**
  String get lbHomeFreePowerUp;

  /// Home tile subtitle under FREE POWER-UP
  ///
  /// In en, this message translates to:
  /// **'free · short ad'**
  String get lbHomeFreePowerUpSub;

  /// Home tile title for players without ads (Pro): their power-ups
  ///
  /// In en, this message translates to:
  /// **'POWER-UPS'**
  String get lbHomePowerUps;

  /// Home tile subtitle: how many power-ups the player owns
  ///
  /// In en, this message translates to:
  /// **'{count} ready · arm one'**
  String lbHomePowerUpsSub(String count);

  /// No description provided for @controlsHintSwipe.
  ///
  /// In en, this message translates to:
  /// **'Swipe to turn'**
  String get controlsHintSwipe;

  /// No description provided for @controlsHintButtons.
  ///
  /// In en, this message translates to:
  /// **'Tap the arrows to turn'**
  String get controlsHintButtons;

  /// No description provided for @controlsHintTurn.
  ///
  /// In en, this message translates to:
  /// **'Tap left or right to turn'**
  String get controlsHintTurn;

  /// No description provided for @goNextUp.
  ///
  /// In en, this message translates to:
  /// **'NEXT UP'**
  String get goNextUp;

  /// No description provided for @goNextSeasonTier.
  ///
  /// In en, this message translates to:
  /// **'Season · tier {tier}'**
  String goNextSeasonTier(Object tier);

  /// No description provided for @goNextSeasonXp.
  ///
  /// In en, this message translates to:
  /// **'+{xp} XP'**
  String goNextSeasonXp(Object xp);

  /// No description provided for @goNextTomorrow.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow · day {day} · +{coins}¢'**
  String goNextTomorrow(Object day, Object coins);

  /// No description provided for @goNextBonusReady.
  ///
  /// In en, this message translates to:
  /// **'Today\'s bonus is waiting on Home · +{coins}¢'**
  String goNextBonusReady(Object coins);

  /// No description provided for @goRemindTitle.
  ///
  /// In en, this message translates to:
  /// **'Remind me tomorrow'**
  String get goRemindTitle;

  /// No description provided for @goRemindBody.
  ///
  /// In en, this message translates to:
  /// **'One nudge to beat {score}. That\'s it.'**
  String goRemindBody(Object score);

  /// No description provided for @goRemindSet.
  ///
  /// In en, this message translates to:
  /// **'Reminder set for tomorrow'**
  String get goRemindSet;

  /// No description provided for @settingsSectionMoreGames.
  ///
  /// In en, this message translates to:
  /// **'MORE GAMES FROM US'**
  String get settingsSectionMoreGames;

  /// Title of the screen (and its menu/settings entry) listing the developer's other games.
  ///
  /// In en, this message translates to:
  /// **'MORE GAMES'**
  String get moreGamesTitle;

  /// No description provided for @moreGamesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Other games from the makers of Snake Classic.'**
  String get moreGamesSubtitle;

  /// Home menu: subtitle under MORE GAMES, the kinds of games listed. Lower case, short.
  ///
  /// In en, this message translates to:
  /// **'puzzles, runners, shooters'**
  String get moreGamesMenuSub;

  /// More games: one-line description of each of the developer's other games (moreGames*). Game names are not translated.
  ///
  /// In en, this message translates to:
  /// **'Retro pixel space shooter, like on your old phone'**
  String get moreGamesSpaceShooter;

  /// No description provided for @moreGamesSpaceShooterMore.
  ///
  /// In en, this message translates to:
  /// **'Green screen, chunky pixels and a boss at the end of every level. Steer with a keypad, a joystick or just your finger.'**
  String get moreGamesSpaceShooterMore;

  /// No description provided for @moreGamesOurPick.
  ///
  /// In en, this message translates to:
  /// **'OUR PICK'**
  String get moreGamesOurPick;

  /// No description provided for @moreGamesGet.
  ///
  /// In en, this message translates to:
  /// **'GET IT FREE'**
  String get moreGamesGet;

  /// No description provided for @moreGamesOffline.
  ///
  /// In en, this message translates to:
  /// **'Plays offline'**
  String get moreGamesOffline;

  /// More games: a short fact about a game. count is 150, 160 or 8.
  ///
  /// In en, this message translates to:
  /// **'{count} levels'**
  String moreGamesLevels(int count);

  /// More games: a short fact about a game. count is 150, 160 or 8.
  ///
  /// In en, this message translates to:
  /// **'{count} modes'**
  String moreGamesModes(int count);

  /// No description provided for @moreGamesDaily.
  ///
  /// In en, this message translates to:
  /// **'New challenge daily'**
  String get moreGamesDaily;

  /// No description provided for @moreGamesNoTimers.
  ///
  /// In en, this message translates to:
  /// **'No timers'**
  String get moreGamesNoTimers;

  /// No description provided for @moreGamesSolvable.
  ///
  /// In en, this message translates to:
  /// **'Always solvable'**
  String get moreGamesSolvable;

  /// No description provided for @moreGamesWorldRanks.
  ///
  /// In en, this message translates to:
  /// **'World rankings'**
  String get moreGamesWorldRanks;

  /// No description provided for @moreGamesSunstone.
  ///
  /// In en, this message translates to:
  /// **'Temple runner: swipe, leap and outrun jaguars'**
  String get moreGamesSunstone;

  /// No description provided for @moreGamesPourfect.
  ///
  /// In en, this message translates to:
  /// **'Relaxing ball sort puzzle that plays offline'**
  String get moreGamesPourfect;

  /// No description provided for @moreGamesScrewOut.
  ///
  /// In en, this message translates to:
  /// **'Calm puzzle: unscrew the bolts, free every plate'**
  String get moreGamesScrewOut;

  /// No description provided for @moreGamesGridwell.
  ///
  /// In en, this message translates to:
  /// **'Nonogram logic puzzles: reveal the pixel picture'**
  String get moreGamesGridwell;

  /// No description provided for @moreGamesJadewell.
  ///
  /// In en, this message translates to:
  /// **'Mahjong solitaire: match tiles, clear the board'**
  String get moreGamesJadewell;

  /// No description provided for @moreGamesFeatherwell.
  ///
  /// In en, this message translates to:
  /// **'Cozy bird sort puzzle: every flock adds to the song'**
  String get moreGamesFeatherwell;

  /// No description provided for @updatePlayOfferBody.
  ///
  /// In en, this message translates to:
  /// **'A new version of Snake Classic is ready. Updating takes about a minute, and the game restarts by itself when it\'s done.'**
  String get updatePlayOfferBody;

  /// No description provided for @updateActionUpdateNow.
  ///
  /// In en, this message translates to:
  /// **'Update now'**
  String get updateActionUpdateNow;

  /// No description provided for @ctrlButtonSize.
  ///
  /// In en, this message translates to:
  /// **'Button size'**
  String get ctrlButtonSize;

  /// No description provided for @ctrlSizeSmall.
  ///
  /// In en, this message translates to:
  /// **'Small'**
  String get ctrlSizeSmall;

  /// No description provided for @ctrlSizeNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get ctrlSizeNormal;

  /// No description provided for @ctrlSizeLarge.
  ///
  /// In en, this message translates to:
  /// **'Large'**
  String get ctrlSizeLarge;

  /// No description provided for @ctrlSizeExtraLarge.
  ///
  /// In en, this message translates to:
  /// **'Huge'**
  String get ctrlSizeExtraLarge;

  /// No description provided for @ctrlSwipeSensitivity.
  ///
  /// In en, this message translates to:
  /// **'Swipe sensitivity'**
  String get ctrlSwipeSensitivity;

  /// No description provided for @ctrlSensitivityLow.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get ctrlSensitivityLow;

  /// No description provided for @ctrlSensitivityNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get ctrlSensitivityNormal;

  /// No description provided for @ctrlSensitivityHigh.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get ctrlSensitivityHigh;

  /// No description provided for @ctrlIntroTitle.
  ///
  /// In en, this message translates to:
  /// **'Pick your controls'**
  String get ctrlIntroTitle;

  /// No description provided for @ctrlIntroBody.
  ///
  /// In en, this message translates to:
  /// **'Swipe, a d-pad, turn buttons or a stick: steer however feels best to you. You can switch any time.'**
  String get ctrlIntroBody;

  /// No description provided for @ctrlIntroTune.
  ///
  /// In en, this message translates to:
  /// **'Make the buttons bigger, move the d-pad, or change how far a swipe goes in Settings → Controls, or from the pause menu.'**
  String get ctrlIntroTune;

  /// No description provided for @ctrlIntroPlay.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get ctrlIntroPlay;

  /// No description provided for @abTitle.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get abTitle;

  /// No description provided for @abSubtitle.
  ///
  /// In en, this message translates to:
  /// **'The game, and the person who makes it.'**
  String get abSubtitle;

  /// No description provided for @abTheGame.
  ///
  /// In en, this message translates to:
  /// **'The game'**
  String get abTheGame;

  /// No description provided for @abGameStory.
  ///
  /// In en, this message translates to:
  /// **'Snake Classic is the snake you grew up with, rebuilt for today. One tap and you\'re playing: 8 modes, 11 painted worlds, a fresh daily challenge, and live 1v1 Versus. No clutter, no rush. Just you, the snake and the next apple.'**
  String get abGameStory;

  /// No description provided for @abInside.
  ///
  /// In en, this message translates to:
  /// **'What\'s inside'**
  String get abInside;

  /// No description provided for @abYourStory.
  ///
  /// In en, this message translates to:
  /// **'Your story so far'**
  String get abYourStory;

  /// No description provided for @abNoGamesYet.
  ///
  /// In en, this message translates to:
  /// **'Your story starts with your first game. Go on, the apple is waiting.'**
  String get abNoGamesYet;

  /// No description provided for @abStatGames.
  ///
  /// In en, this message translates to:
  /// **'Games'**
  String get abStatGames;

  /// No description provided for @abStatBest.
  ///
  /// In en, this message translates to:
  /// **'Best'**
  String get abStatBest;

  /// No description provided for @abStatFood.
  ///
  /// In en, this message translates to:
  /// **'Apples eaten'**
  String get abStatFood;

  /// No description provided for @abStatTime.
  ///
  /// In en, this message translates to:
  /// **'Time played'**
  String get abStatTime;

  /// No description provided for @abPlayingSince.
  ///
  /// In en, this message translates to:
  /// **'Playing since {date}'**
  String abPlayingSince(String date);

  /// No description provided for @abMadeBy.
  ///
  /// In en, this message translates to:
  /// **'Made by'**
  String get abMadeBy;

  /// No description provided for @abDevRole.
  ///
  /// In en, this message translates to:
  /// **'Independent developer'**
  String get abDevRole;

  /// No description provided for @abDevNote.
  ///
  /// In en, this message translates to:
  /// **'Hi, I\'m Pranta. I make Snake Classic on my own, and every update starts with what players tell me. If something feels off, or you have an idea, I\'d love to hear it.'**
  String get abDevNote;

  /// No description provided for @abWebsite.
  ///
  /// In en, this message translates to:
  /// **'Website'**
  String get abWebsite;

  /// No description provided for @abFeedback.
  ///
  /// In en, this message translates to:
  /// **'Send feedback'**
  String get abFeedback;

  /// No description provided for @abFeedbackSub.
  ///
  /// In en, this message translates to:
  /// **'Ideas, bugs, anything'**
  String get abFeedbackSub;

  /// No description provided for @abThanks.
  ///
  /// In en, this message translates to:
  /// **'Thank you'**
  String get abThanks;

  /// No description provided for @abThanksBody.
  ///
  /// In en, this message translates to:
  /// **'To everyone who plays, rates and writes in: thank you. You\'re the reason the snake keeps growing.'**
  String get abThanksBody;

  /// No description provided for @crChipHowToPlay.
  ///
  /// In en, this message translates to:
  /// **'How to play'**
  String get crChipHowToPlay;

  /// Title of the dialog after the day-7 daily bonus lends a premium theme for 24 hours
  ///
  /// In en, this message translates to:
  /// **'New theme unlocked'**
  String get tuTitle;

  /// Day-7 bonus theme offer. {theme} is the localized theme name
  ///
  /// In en, this message translates to:
  /// **'{theme} is yours for the next 24 hours. Try it now, or pick it later in Settings or the Store.'**
  String tuBody(String theme);

  /// Button: put the lent theme on now
  ///
  /// In en, this message translates to:
  /// **'Try it'**
  String get tuTry;

  /// Button: keep the current theme; the lent one stays available for 24 hours
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get tuLater;

  /// Pro tab FAQ line under the plans when the Remove Ads one-time purchase is on sale.
  ///
  /// In en, this message translates to:
  /// **'Rather pay once? Remove Ads is a one-time purchase.'**
  String get storeProOneTime;

  /// Pro card on Android, under the Pro name: the game passed 50,000 downloads on Google Play
  ///
  /// In en, this message translates to:
  /// **'50,000+ downloads. Thank you!'**
  String get storeProDownloads;

  /// Pro tab social proof: the app's Google Play rating, e.g. "4.6 ★ on Google Play". Shown only when the rating is 4.3 or more.
  ///
  /// In en, this message translates to:
  /// **'{rating} ★ on Google Play'**
  String storeProRating(String rating);

  /// Small badge on the board after a diet berry: the snake lost this many segments
  ///
  /// In en, this message translates to:
  /// **'{count} SHORTER'**
  String lbPopShorter(int count);

  /// Under the board, the first few times this pickup is eaten: what it just did (keep it short)
  ///
  /// In en, this message translates to:
  /// **'Gold food: 25 points'**
  String get hintBonus;

  /// Under the board, the first few times this pickup is eaten: what it just did (keep it short)
  ///
  /// In en, this message translates to:
  /// **'Star: 50 points'**
  String get hintSpecial;

  /// Under the board, the first few times this pickup is eaten: what it just did (keep it short)
  ///
  /// In en, this message translates to:
  /// **'Golden apple: 100 points!'**
  String get hintGolden;

  /// Under the board, the first few times this pickup is eaten: what it just did (keep it short)
  ///
  /// In en, this message translates to:
  /// **'Blue berry: you are 3 shorter'**
  String get hintBerry;

  /// Under the board, the first few times this pickup is eaten: what it just did (keep it short)
  ///
  /// In en, this message translates to:
  /// **'Speed: faster, and double points'**
  String get hintSpeed;

  /// Under the board, the first few times this pickup is eaten: what it just did (keep it short)
  ///
  /// In en, this message translates to:
  /// **'Shield: pass through walls and yourself'**
  String get hintShield;

  /// Under the board, the first few times this pickup is eaten: what it just did (keep it short)
  ///
  /// In en, this message translates to:
  /// **'Double points for every bite'**
  String get hintScore;

  /// Under the board, the first few times this pickup is eaten: what it just did (keep it short)
  ///
  /// In en, this message translates to:
  /// **'Slow-mo: time to steer'**
  String get hintSlow;

  /// Under the board, the first few times this pickup is eaten: what it just did (keep it short)
  ///
  /// In en, this message translates to:
  /// **'Magnet: nearby food comes to you'**
  String get hintMagnet;

  /// Under the board, the first few times this pickup is eaten: what it just did (keep it short)
  ///
  /// In en, this message translates to:
  /// **'Rewind: your next crash is undone'**
  String get hintRewind;

  /// Under the board: level up, and a free power-up just appeared on the board
  ///
  /// In en, this message translates to:
  /// **'LV {level} · BONUS POWER-UP'**
  String lbLevelGift(String level);

  /// Speed Boost chip while it also pays double points
  ///
  /// In en, this message translates to:
  /// **'SPEED · 2× · {secs}s'**
  String lbPowerSpeedDouble(String secs);

  /// Game over tip after a short early run: stick players can tap the board to turn
  ///
  /// In en, this message translates to:
  /// **'Tip: tap the board on the side you want to turn to.'**
  String get goTipTap;

  /// Game over tip after a short early run: the run ended at a wall
  ///
  /// In en, this message translates to:
  /// **'Tip: turn a few squares before the wall.'**
  String get goTipWall;

  /// Game over tip after a short early run: the snake hit itself
  ///
  /// In en, this message translates to:
  /// **'Tip: leave some room between your head and your tail.'**
  String get goTipTail;

  /// Game over: suggestion to try another game mode (mode name is upper-cased)
  ///
  /// In en, this message translates to:
  /// **'TRY {mode}'**
  String goTryMode(String mode);

  /// Title of the feedback form, its Settings row and its link on the pause screen
  ///
  /// In en, this message translates to:
  /// **'Tell us what\'s wrong'**
  String get pfTitle;

  /// Settings row under the feedback title
  ///
  /// In en, this message translates to:
  /// **'It goes straight to the developer'**
  String get pfRowSubtitle;

  /// Feedback topic: how the game is steered
  ///
  /// In en, this message translates to:
  /// **'Controls'**
  String get pfControls;

  /// Feedback topic: advertising
  ///
  /// In en, this message translates to:
  /// **'Ads'**
  String get pfAds;

  /// Feedback topic: the game stutters or misbehaves
  ///
  /// In en, this message translates to:
  /// **'Slow or glitchy'**
  String get pfPerformance;

  /// Feedback topic: anything else
  ///
  /// In en, this message translates to:
  /// **'Something else'**
  String get pfOther;

  /// Label of the message field when a message is needed
  ///
  /// In en, this message translates to:
  /// **'What happened?'**
  String get pfMessage;

  /// Label of the message field when it can be left empty
  ///
  /// In en, this message translates to:
  /// **'What happened? (optional)'**
  String get pfMessageOptional;

  /// Tells the player what is sent along with the message
  ///
  /// In en, this message translates to:
  /// **'Sent with your game version, phone model and control settings.'**
  String get pfSentWith;

  /// The message could not be saved
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save that. Please try again.'**
  String get pfFailed;

  /// Asked once on game over after an early game
  ///
  /// In en, this message translates to:
  /// **'How do the controls feel?'**
  String get ccQuestion;

  /// Answer: the controls feel good
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get ccGood;

  /// Answer: the controls do not feel good
  ///
  /// In en, this message translates to:
  /// **'Not great'**
  String get ccNotGreat;

  /// Title of the controls picker opened by "Not great"
  ///
  /// In en, this message translates to:
  /// **'Find a better fit'**
  String get ccPickTitle;

  /// Text under that title
  ///
  /// In en, this message translates to:
  /// **'Tap a control to switch. It\'s saved right away.'**
  String get ccPickBody;

  /// Button that closes the controls picker
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get ccPickDone;

  /// Race mode name: race a see-through replay of your own best run
  ///
  /// In en, this message translates to:
  /// **'Race Your Best'**
  String get raceTitle;

  /// Under the race mode name
  ///
  /// In en, this message translates to:
  /// **'Chase a see-through snake of your best run. Same food, no power-ups.'**
  String get raceLine;

  /// In-game readout of the first race, with no rival yet
  ///
  /// In en, this message translates to:
  /// **'SET THE PACE'**
  String get raceSetPace;

  /// In-game: points ahead of the rival
  ///
  /// In en, this message translates to:
  /// **'{gap} AHEAD'**
  String raceAhead(String gap);

  /// In-game: points behind the rival
  ///
  /// In en, this message translates to:
  /// **'{gap} BEHIND'**
  String raceBehind(String gap);

  /// In-game: level with the rival
  ///
  /// In en, this message translates to:
  /// **'NECK AND NECK'**
  String get raceEven;

  /// Play the race again button
  ///
  /// In en, this message translates to:
  /// **'Race again'**
  String get raceAgain;

  /// Heading: which of the three race courses
  ///
  /// In en, this message translates to:
  /// **'Course'**
  String get raceCourse;

  /// Heading: who to race against
  ///
  /// In en, this message translates to:
  /// **'Race against'**
  String get raceRival;

  /// Rival choice: your best race
  ///
  /// In en, this message translates to:
  /// **'Your best'**
  String get raceRivalBest;

  /// Rival choice: your most recent race
  ///
  /// In en, this message translates to:
  /// **'Last race'**
  String get raceRivalLast;

  /// Under a course or rival that has no race yet, very short
  ///
  /// In en, this message translates to:
  /// **'no race yet'**
  String get raceNoRun;

  /// Link: replace this course's food order
  ///
  /// In en, this message translates to:
  /// **'New food order for this course'**
  String get raceNewFood;

  /// Second tap warning: this erases the best on the course
  ///
  /// In en, this message translates to:
  /// **'This erases your best here. Tap again to do it.'**
  String get raceNewFoodConfirm;

  /// Button: start the race
  ///
  /// In en, this message translates to:
  /// **'Race'**
  String get raceStart;

  /// In-race line: passed the rival
  ///
  /// In en, this message translates to:
  /// **'YOU TOOK THE LEAD'**
  String get raceTookLead;

  /// In-race line: the old run crashed here, you are still going
  ///
  /// In en, this message translates to:
  /// **'YOUR OLD RUN ENDED HERE'**
  String get raceRivalDone;

  /// In-race line: beat the course best
  ///
  /// In en, this message translates to:
  /// **'NEW BEST! KEEP GOING'**
  String get raceNewBest;

  /// Result: points ahead at the end
  ///
  /// In en, this message translates to:
  /// **'YOU WON BY {n}'**
  String raceWonBy(String n);

  /// Result: points behind at the end
  ///
  /// In en, this message translates to:
  /// **'YOU LOST BY {n}'**
  String raceLostBy(String n);

  /// Result: same score
  ///
  /// In en, this message translates to:
  /// **'A TIE'**
  String get raceTied;

  /// Consecutive race wins
  ///
  /// In en, this message translates to:
  /// **'WIN STREAK: {n}'**
  String raceStreak(String n);

  /// Chart legend: the player's own line
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get raceYou;

  /// Settings / About row that opens the share sheet
  ///
  /// In en, this message translates to:
  /// **'Share Snake Classic'**
  String get shareAppTitle;

  /// Under that title
  ///
  /// In en, this message translates to:
  /// **'Send the game to a friend'**
  String get shareAppSub;

  /// Message sent to a friend; the link is added on the next line
  ///
  /// In en, this message translates to:
  /// **'I\'m playing Snake Classic. Come and beat my score!'**
  String get shareAppText;

  /// Screen reader label of the share button on game over
  ///
  /// In en, this message translates to:
  /// **'Share my score'**
  String get shareScoreLabel;

  /// Message sent to a friend; the link is added on the next line
  ///
  /// In en, this message translates to:
  /// **'I scored {score} in Snake Classic. Can you beat it?'**
  String shareScoreText(String score);

  /// Screen reader label of the share button in a Versus room
  ///
  /// In en, this message translates to:
  /// **'Share the room code'**
  String get shareRoomLabel;

  /// Message sent to a friend; the link is added on the next line
  ///
  /// In en, this message translates to:
  /// **'Play me in Snake Classic! My room code is {code}'**
  String shareRoomText(String code);

  /// Settings / About row that asks the store for a newer version
  ///
  /// In en, this message translates to:
  /// **'Check for updates'**
  String get updCheckTitle;

  /// Under that title before a check
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String updCheckVersion(String version);

  /// Under that title while asking the store
  ///
  /// In en, this message translates to:
  /// **'Checking…'**
  String get updCheckChecking;

  /// Under that title when nothing newer exists
  ///
  /// In en, this message translates to:
  /// **'You have the newest version'**
  String get updCheckUpToDate;

  /// Under that title when the store could not be asked
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t check. Try again later.'**
  String get updCheckFailed;

  /// Settings row shown when the phone blocks our notifications
  ///
  /// In en, this message translates to:
  /// **'Notifications are off'**
  String get notifBlockedTitle;

  /// Under that title; a tap opens the phone settings
  ///
  /// In en, this message translates to:
  /// **'Your phone is blocking them. Tap to turn them on.'**
  String get notifBlockedSub;

  /// Android dialog after an update that did not go in
  ///
  /// In en, this message translates to:
  /// **'The update didn\'t finish'**
  String get updateFailedTitle;

  /// Under that title. Buttons: Try again, Open Google Play, Later
  ///
  /// In en, this message translates to:
  /// **'Your progress is safe and you can keep playing. Try again, or update from Google Play.'**
  String get updateFailedBody;

  /// Button that opens the game page in the Google Play app
  ///
  /// In en, this message translates to:
  /// **'Open Google Play'**
  String get updateOpenPlay;

  /// No description provided for @continueRunTitle.
  ///
  /// In en, this message translates to:
  /// **'Continue your game?'**
  String get continueRunTitle;

  /// No description provided for @continueRunBody.
  ///
  /// In en, this message translates to:
  /// **'Score {score}, level {level}. Your snake is right where you left it.'**
  String continueRunBody(String score, String level);

  /// No description provided for @continueRunNew.
  ///
  /// In en, this message translates to:
  /// **'NEW GAME'**
  String get continueRunNew;

  /// Maze mode name and screen title
  ///
  /// In en, this message translates to:
  /// **'Mazes'**
  String get mazesTitle;

  /// One line under the title: the rules
  ///
  /// In en, this message translates to:
  /// **'20 mazes, 3 lives each. Keep all 3 for 3 stars.'**
  String get mazesHow;

  /// A maze by its number
  ///
  /// In en, this message translates to:
  /// **'MAZE {n}'**
  String mazeName(String n);

  /// Shown as a maze starts: how much food clears it
  ///
  /// In en, this message translates to:
  /// **'EAT {n} TO CLEAR IT'**
  String mazeGoal(String n);

  /// Shown when the last food is eaten
  ///
  /// In en, this message translates to:
  /// **'MAZE CLEARED'**
  String get mazeCleared;

  /// Game over button after a cleared maze: play the next one
  ///
  /// In en, this message translates to:
  /// **'NEXT'**
  String get mazeNext;

  /// Game over link to the maze list
  ///
  /// In en, this message translates to:
  /// **'ALL MAZES'**
  String get mazeAll;

  /// Screen reader: stars earned in a maze
  ///
  /// In en, this message translates to:
  /// **'{n} of 3 stars'**
  String mazeStars(String n);

  /// Screen reader: a maze that is not open yet
  ///
  /// In en, this message translates to:
  /// **'Clear the maze before it first'**
  String get mazeLocked;

  /// Mode name: the snake moves one square per swipe, like a puzzle
  ///
  /// In en, this message translates to:
  /// **'Step Mode'**
  String get stepTitle;

  /// One line under the title: the rules
  ///
  /// In en, this message translates to:
  /// **'The snake moves only when you do. Reach the apple before your moves run out.'**
  String get stepHow;

  /// Shown as a Step Mode game starts
  ///
  /// In en, this message translates to:
  /// **'ONE SWIPE OR TAP = ONE MOVE'**
  String get stepStart;

  /// Moves left to reach the apple; top corner of the game, keep it short
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 MOVE} other{{n} MOVES}}'**
  String stepMoves(int n);

  /// Big game over word: the moves ran out
  ///
  /// In en, this message translates to:
  /// **'NO MOVES'**
  String get stepOutTitle;

  /// Under that word
  ///
  /// In en, this message translates to:
  /// **'Out of moves. The apple waited.'**
  String get stepOutLine;

  /// Big game over word: the snake has no free square around its head
  ///
  /// In en, this message translates to:
  /// **'STUCK'**
  String get stepBoxedTitle;

  /// Under that word
  ///
  /// In en, this message translates to:
  /// **'Snake on every side. All of it yours.'**
  String get stepBoxedLine;

  /// Label on game over: a new player's first small goals
  ///
  /// In en, this message translates to:
  /// **'FIRST GOALS'**
  String get goalsTitle;

  /// A goal, across all runs
  ///
  /// In en, this message translates to:
  /// **'Eat {n} apples'**
  String goalEat(int n);

  /// A goal
  ///
  /// In en, this message translates to:
  /// **'Score {n} in one game'**
  String goalScore(int n);

  /// A goal
  ///
  /// In en, this message translates to:
  /// **'Grab a power-up'**
  String get goalPowerUp;

  /// A goal
  ///
  /// In en, this message translates to:
  /// **'Play {n} games'**
  String goalPlay(int n);

  /// Goals not done yet, counting the one shown
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{Last one} other{{n} to go}}'**
  String goalsLeft(int n);

  /// The run just finished a goal; this is the next one
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{Goal done! Last one} other{Goal done! {n} to go}}'**
  String goalDoneNext(int n);

  /// What the first goals pay; also in the store under that skin
  ///
  /// In en, this message translates to:
  /// **'Finish all 6 first goals for the Sprout snake'**
  String get goalsReward;

  /// Title once the last one is finished
  ///
  /// In en, this message translates to:
  /// **'All first goals done'**
  String get goalsAllDone;

  /// Under that title
  ///
  /// In en, this message translates to:
  /// **'The Sprout snake is yours'**
  String get goalsEarned;

  /// Skin name: a young green snake with two leaves
  ///
  /// In en, this message translates to:
  /// **'Sprout Snake'**
  String get skinSprout;

  /// Skin description
  ///
  /// In en, this message translates to:
  /// **'A young green snake with two leaves on its head'**
  String get skinSproutDesc;

  /// After the number of days played in a row
  ///
  /// In en, this message translates to:
  /// **'One missed day is forgiven'**
  String get streakForgiven;

  /// On game over after a new best; mode is a game mode name in capitals
  ///
  /// In en, this message translates to:
  /// **'New best! Now try {mode}'**
  String goBestThenMode(String mode);

  /// Button on game over and screen title: replay the last seconds before the crash as practice
  ///
  /// In en, this message translates to:
  /// **'TRY THAT AGAIN'**
  String get practiceTitle;

  /// Under that title
  ///
  /// In en, this message translates to:
  /// **'Practice. Nothing counts here.'**
  String get practiceHow;

  /// Big word: the player got past the crash
  ///
  /// In en, this message translates to:
  /// **'YOU MADE IT'**
  String get practiceMadeIt;

  /// Button: the same seconds once more
  ///
  /// In en, this message translates to:
  /// **'TRY AGAIN'**
  String get practiceAgain;

  /// Button: back to the game over screen
  ///
  /// In en, this message translates to:
  /// **'BACK'**
  String get practiceBack;

  /// Name of the shared board of the day: everyone plays the same one, ranked against each other
  ///
  /// In en, this message translates to:
  /// **'Daily Board'**
  String get dailyBoardTitle;

  /// One line under that name: the rules
  ///
  /// In en, this message translates to:
  /// **'Same board and same food for everyone. Your best run counts.'**
  String get dailyBoardHow;

  /// Tab: today's ranking (the other tab is yesterday's)
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get dailyBoardToday;

  /// How many played the board
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 player} other{{n} players}}'**
  String dailyBoardPlayers(int n);

  /// In-game readout: the player's best score on today's board
  ///
  /// In en, this message translates to:
  /// **'BEST TODAY: {n}'**
  String dailyBoardBest(String n);

  /// The player's place on the board
  ///
  /// In en, this message translates to:
  /// **'#{rank} of {total}'**
  String dailyBoardPlace(String rank, String total);

  /// Row on game over that opens the ranking
  ///
  /// In en, this message translates to:
  /// **'See the ranking'**
  String get dailyBoardSee;

  /// Under the player's own name when they have not played this day's board
  ///
  /// In en, this message translates to:
  /// **'No run of yours here'**
  String get dailyBoardNotPlayed;

  /// Under the player's own name while the run waits for a connection
  ///
  /// In en, this message translates to:
  /// **'Your best run hasn\'t been sent yet'**
  String get dailyBoardWaiting;

  /// Empty ranking
  ///
  /// In en, this message translates to:
  /// **'Nobody has played this board'**
  String get dailyBoardEmpty;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'cs',
    'de',
    'en',
    'es',
    'fa',
    'fr',
    'hi',
    'hu',
    'id',
    'it',
    'nl',
    'pl',
    'pt',
    'ro',
    'ru',
    'tr',
    'uk',
    'uz',
    'vi',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'cs':
      return AppLocalizationsCs();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fa':
      return AppLocalizationsFa();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'hu':
      return AppLocalizationsHu();
    case 'id':
      return AppLocalizationsId();
    case 'it':
      return AppLocalizationsIt();
    case 'nl':
      return AppLocalizationsNl();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ro':
      return AppLocalizationsRo();
    case 'ru':
      return AppLocalizationsRu();
    case 'tr':
      return AppLocalizationsTr();
    case 'uk':
      return AppLocalizationsUk();
    case 'uz':
      return AppLocalizationsUz();
    case 'vi':
      return AppLocalizationsVi();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
