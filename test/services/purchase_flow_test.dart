import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_inapp_purchase/flutter_inapp_purchase.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:snake_classic/services/purchase_service.dart';

/// What a purchase ends as, from the tap to the store's answer.
///
/// The plugin's own call ends normally when the player backs out, a second
/// tap is refused while the first purchase is open, and Google's billing
/// service can drop between two purchases. None of these may be shown as
/// bought, or as failed when it has not.

/// A store that answers only when told to.
class _FakeStore implements FlutterInappPurchase {
  final updates = StreamController<Purchase>.broadcast();
  final errors = StreamController<PurchaseError>.broadcast();

  bool connected = true;
  bool canConnect = true;
  int connects = 0;
  int requests = 0;
  Completer<void> call = Completer<void>();
  Object? refusal;

  @override
  Stream<Purchase> get purchaseUpdatedListener => updates.stream;

  @override
  Stream<PurchaseError> get purchaseErrorListener => errors.stream;

  @override
  MutationInitConnectionHandler get initConnection =>
      ({billingChoiceScreenTypeAndroid, enableBillingProgramAndroid}) async {
        if (connected) return true;
        connects++;
        if (!canConnect) {
          throw PurchaseError(
            code: ErrorCode.BillingUnavailable,
            message: 'no billing',
          );
        }
        return connected = true;
      };

  @override
  MutationRequestPurchaseHandler get requestPurchase => (params) async {
        if (!connected) {
          throw PurchaseError(code: ErrorCode.NotPrepared, message: 'dropped');
        }
        requests++;
        final refused = refusal;
        if (refused != null) throw refused;
        await call.future;
        return null;
      };

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnsupportedError('${invocation.memberName}');
}

ProductAndroid _product(String id) => ProductAndroid(
      currency: 'USD',
      description: '',
      displayPrice: r'$0.99',
      id: id,
      nameAndroid: id,
      title: id,
    );

PurchaseAndroid _purchase(String id, PurchaseState state) => PurchaseAndroid(
      id: 'GPA.$id',
      isAutoRenewing: false,
      productId: id,
      purchaseState: state,
      purchaseToken: 'tok_$id',
      quantity: 1,
      store: IapStore.Google,
      storeId: IapStore.Google.value,
      transactionDate: 0,
      transactionId: 'GPA.$id',
    );

PurchaseError _error(ErrorCode code, {String? productId}) =>
    PurchaseError(code: code, message: code.value, productId: productId);

void main() {
  const theme = ProductIds.crystalTheme;
  const coins = ProductIds.coinPackSmall;

  late _FakeStore store;
  late PurchaseService service;
  late List<String> statuses;

  /// Runs [body] on a fake clock with the service listening to the store.
  void run(void Function(FakeAsync async) body) => fakeAsync((async) {
        SharedPreferences.setMockInitialValues({});
        store = _FakeStore();
        service = PurchaseService.forTest(store)..listenToStore();
        statuses = [];
        service.purchaseStatusStream.listen(statuses.add);
        body(async);
      });

  List<PurchaseResult> buy(
    String id, {
    SubscriptionReplacementModeAndroid? mode,
  }) {
    final results = <PurchaseResult>[];
    service
        .buyProduct(_product(id), replacementMode: mode)
        .then(results.add);
    return results;
  }

  bool saysFailed() => statuses.any((s) => s.startsWith('purchase_failed'));

  test('backing out of the sheet is a cancel, not a purchase', () {
    run((async) {
      final result = buy(theme);
      async.flushMicrotasks();
      store.errors.add(_error(ErrorCode.UserCancelled));
      store.call.complete();
      async.flushMicrotasks();

      expect(result, [PurchaseResult.canceled]);
      expect(result.single.isAccepted, isFalse);
      expect(statuses, ['purchase_canceled:$theme']);
      expect(service.purchasePending, isFalse);
    });
  });

  test('a second tap leaves the open purchase alone', () {
    run((async) {
      final first = buy(theme);
      async.flushMicrotasks();
      final second = buy(theme);
      async.flushMicrotasks();

      expect(second, [PurchaseResult.busy]);
      expect(store.requests, 1);
      expect(first, isEmpty);
      expect(service.purchasePending, isTrue);
      expect(saysFailed(), isFalse);

      store.updates.add(_purchase(theme, PurchaseState.Pending));
      store.call.complete();
      async.flushMicrotasks();
      expect(first, [PurchaseResult.pending]);
    });
  });

  test("the store's own refusal of a second request clears nothing", () {
    run((async) {
      final result = buy(theme);
      async.flushMicrotasks();
      store.errors.add(_error(ErrorCode.PurchaseInProgress));
      async.flushMicrotasks();

      expect(result, isEmpty);
      expect(service.purchasePending, isTrue);
      expect(statuses, isEmpty);
    });
  });

  test('a request the store refuses as in progress is not a failure', () {
    run((async) {
      store.refusal = _error(ErrorCode.PurchaseInProgress);
      final result = buy(theme);
      async.flushMicrotasks();

      expect(result, [PurchaseResult.busy]);
      expect(statuses, isEmpty);
    });
  });

  test('a lost store connection is opened again before buying', () {
    run((async) {
      store.connected = false;
      buy(theme);
      async.flushMicrotasks();

      expect(store.connects, 1);
      expect(store.requests, 1);
      expect(saysFailed(), isFalse);
    });
  });

  test('no connection at all says so and lets the player try again', () {
    run((async) {
      store
        ..connected = false
        ..canConnect = false;
      final result = buy(theme);
      async.flushMicrotasks();
      expect(result, [PurchaseResult.unavailable]);
      expect(statuses, contains('purchase_failed:$theme'));

      store.canConnect = true;
      buy(theme);
      async.flushMicrotasks();
      expect(store.requests, 1);
    });
  });

  test('one failure is reported once, thrown and sent alike', () {
    run((async) {
      store.refusal = _error(ErrorCode.NetworkError);
      final result = buy(theme);
      async.flushMicrotasks();
      store.errors.add(_error(ErrorCode.NetworkError));
      async.flushMicrotasks();

      expect(result, [PurchaseResult.failed]);
      expect(statuses.where((s) => s.startsWith('purchase_failed')).toList(),
          ['purchase_failed:$theme']);
    });
  });

  test('a silent cancel frees the button after coming back', () {
    run((async) {
      final result = buy(theme);
      async.flushMicrotasks();
      service.notifyAppResumed();
      async.elapse(const Duration(seconds: 4));

      expect(result, [PurchaseResult.canceled]);
      expect(statuses, ['purchase_canceled:$theme']);
      store.call = Completer<void>();
      buy(coins);
      async.flushMicrotasks();
      expect(store.requests, 2);
    });
  });

  test('another payment clearing does not answer the open purchase', () {
    run((async) {
      final result = buy(theme);
      async.flushMicrotasks();
      store.updates.add(_purchase(coins, PurchaseState.Pending));
      async.flushMicrotasks();

      expect(result, isEmpty);
      expect(service.purchasePending, isTrue);
    });
  });

  test('a later plan change that ends without an event is scheduled', () {
    run((async) {
      final result =
          buy(theme, mode: SubscriptionReplacementModeAndroid.Deferred);
      async.flushMicrotasks();
      store.call.complete();
      async.elapse(const Duration(seconds: 4));

      expect(result, [PurchaseResult.scheduled]);
      expect(result.single.isAccepted, isTrue);
      expect(statuses, isEmpty);
    });
  });

  test('any other purchase that ends without an event is not claimed', () {
    run((async) {
      final result = buy(theme);
      async.flushMicrotasks();
      store.call.complete();
      async.elapse(const Duration(seconds: 4));
      expect(result, [PurchaseResult.canceled]);
    });
  });
}
