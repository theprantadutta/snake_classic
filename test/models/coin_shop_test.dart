import 'package:flutter_test/flutter_test.dart';
import 'package:snake_classic/models/coin_cosmetic.dart';
import 'package:snake_classic/l10n/coin_shop_l10n.dart';
import 'package:snake_classic/models/coin_shop.dart';
import 'package:snake_classic/presentation/bloc/premium/premium_state.dart';
import 'package:snake_classic/services/ads/ad_reward_floor.dart';

CoinCosmeticOffer offer(
  String id,
  int price, {
  String type = 'trail',
  bool owned = false,
  bool featured = false,
  int? basePrice,
}) => CoinCosmeticOffer(
  type: type,
  id: id,
  price: price,
  owned: owned,
  featured: featured,
  basePrice: basePrice,
);

bool ownsNothing(CoinCosmeticOffer _) => false;

void main() {
  group('server offers', () {
    test('parse the weekly shelf fields', () {
      final o = CoinCosmeticOffer.tryParse({
        'cosmetic_type': 'trail',
        'cosmetic_id': 'trail_glow',
        'coin_price': 240,
        'owned': false,
        'base_price': 300,
        'featured': true,
        'featured_until': '2026-12-14T00:00:00Z',
      })!;
      expect(o.price, 240);
      expect(o.basePrice, 300);
      expect(o.featured, isTrue);
      expect(o.isDiscounted, isTrue);
      expect(o.featuredUntil, DateTime.utc(2026, 12, 14));
    });

    test('an older server (no shelf fields) reads as ladder price, unfeatured',
        () {
      final o = CoinCosmeticOffer.tryParse({
        'cosmetic_type': 'skin',
        'cosmetic_id': 'fire',
        'coin_price': 800,
        'owned': true,
      })!;
      expect(o.basePrice, 800);
      expect(o.featured, isFalse);
      expect(o.isDiscounted, isFalse);
      expect(o.featuredUntil, isNull);
      expect(o.copyWith(owned: false).basePrice, 800);
    });

    test('a base price below the price is ignored', () {
      final o = CoinCosmeticOffer.tryParse({
        'cosmetic_type': 'skin',
        'cosmetic_id': 'fire',
        'coin_price': 800,
        'base_price': 100,
      })!;
      expect(o.basePrice, 800);
    });
  });

  group('affordability', () {
    final ladder = [
      offer('trail_glow', 300),
      offer('trail_particle', 400),
      offer('trail_neon', 500),
      offer('fire', 800, type: 'skin'),
      offer('rainbow', 6000, type: 'skin'),
    ];

    test('affordable is unowned items at or under the balance', () {
      expect(
        CoinShop.affordable(ladder, 400, ownsNothing).map((o) => o.id),
        ['trail_glow', 'trail_particle'],
      );
      expect(CoinShop.affordable(ladder, 299, ownsNothing), isEmpty);
    });

    test('owned items never count, by server flag or device ownership', () {
      final withOwned = [offer('trail_glow', 300, owned: true), ...ladder.skip(1)];
      expect(
        CoinShop.affordable(
          withOwned,
          400,
          (o) => o.id == 'trail_particle',
        ),
        isEmpty,
      );
    });

    test('next goal: the cheapest item out of reach, with what is missing',
        () {
      final goal = CoinShop.nextGoal(ladder, 120, ownsNothing)!;
      expect(goal.offer.id, 'trail_glow');
      expect(goal.affordable, isFalse);
      expect(goal.missing, 180);
      expect(goal.progress, closeTo(.4, 1e-9));
    });

    test('next goal: when something is affordable, the best of it', () {
      final goal = CoinShop.nextGoal(ladder, 850, ownsNothing)!;
      expect(goal.offer.id, 'fire');
      expect(goal.affordable, isTrue);
      expect(goal.missing, 0);
      expect(goal.progress, 1);
    });

    test('next goal prefers a weekly pick the player can afford', () {
      final shop = [
        ...ladder,
        offer('trail_star', 240, featured: true, basePrice: 300),
      ];
      expect(CoinShop.nextGoal(shop, 850, ownsNothing)!.offer.id, 'trail_star');
    });

    test('next goal: a featured item wins a price tie out of reach', () {
      final shop = [
        offer('a', 500),
        offer('b', 500, featured: true, basePrice: 600),
      ];
      expect(CoinShop.nextGoal(shop, 0, ownsNothing)!.offer.id, 'b');
    });

    test('nothing left to buy: no goal', () {
      expect(CoinShop.nextGoal(ladder, 99999, (_) => true), isNull);
      expect(CoinShop.nextGoal(const [], 99999, ownsNothing), isNull);
    });

    test('the shelf keeps server order and includes owned picks', () {
      final shop = [
        offer('x', 640, featured: true, owned: true),
        offer('y', 300),
        offer('z', 240, featured: true),
      ];
      expect(CoinShop.featured(shop).map((o) => o.id), ['x', 'z']);
    });

    test('same prices and balance give the same answer for every player', () {
      // No per-player input beyond balance and ownership: two players with
      // the same coins see the same goal.
      expect(
        CoinShop.nextGoal(ladder, 450, ownsNothing),
        CoinShop.nextGoal(List.of(ladder), 450, ownsNothing),
      );
    });
  });

  group('visibility', () {
    test('never in the first three games, signed out or with Pro', () {
      expect(
        CoinShop.goalsVisible(onboardingDone: true, signedIn: true, isPro: false),
        isTrue,
      );
      expect(
        CoinShop.goalsVisible(onboardingDone: false, signedIn: true, isPro: false),
        isFalse,
      );
      expect(
        CoinShop.goalsVisible(onboardingDone: true, signedIn: false, isPro: false),
        isFalse,
      );
      expect(
        CoinShop.goalsVisible(onboardingDone: true, signedIn: true, isPro: true),
        isFalse,
      );
    });
  });

  group('premium state', () {
    test('ownership: store or coin buys and Season rewards, never trials', () {
      const state = PremiumState(
        ownedSkins: {'fire'},
        ownedTrails: {'trail_glow'},
      );
      expect(state.ownsCoinOffer(offer('fire', 800, type: 'skin')), isTrue);
      expect(state.ownsCoinOffer(offer('trail_glow', 300)), isTrue);
      expect(state.ownsCoinOffer(offer('ice', 1200, type: 'skin')), isFalse);
      expect(state.ownsCoinOffer(offer('x', 1, type: 'hat')), isTrue);
    });

    test('offers this build cannot draw are dropped, not shown by id', () {
      final state = PremiumState(
        coinCosmetics: [
          offer('trail_glow', 300),
          offer('trail_future', 300),
          offer('ice', 1200, type: 'skin'),
        ],
      );
      expect(state.knownCoinOffers.map((o) => o.id), ['trail_glow', 'ice']);
      expect(state.coinGoal(350)!.offer.id, 'trail_glow');
      expect(state.canAffordCoinItem(299), isFalse);
      expect(state.canAffordCoinItem(300), isTrue);
    });
  });

  group('2x ad reward floor', () {
    test('raises small bonuses to 25 past onboarding', () {
      expect(AdRewardFloor.coins, 25);
      expect(AdRewardFloor.doubledBonus(3, floorEnabled: true), 25);
      expect(AdRewardFloor.doubledBonus(30, floorEnabled: true), 30);
    });

    test('leaves the first three games untouched', () {
      expect(AdRewardFloor.doubledBonus(3, floorEnabled: false), 3);
    });

    test('nothing to double stays nothing', () {
      expect(AdRewardFloor.doubledBonus(0, floorEnabled: true), 0);
    });
  });
}
