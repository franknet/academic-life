enum SubscriptionErrorType {
  storeUnavailable,
  productsNotFound,
  purchaseFailed,
  purchaseCanceled,
  restoreFailed,
  unauthenticated,
  persistenceFailed,
  unknown,
}

class SubscriptionException implements Exception {
  final SubscriptionErrorType type;
  final String? message;

  const SubscriptionException(this.type, {this.message});

  @override
  String toString() {
    if (message == null || message!.isEmpty) {
      return 'SubscriptionException($type)';
    }
    return 'SubscriptionException($type, $message)';
  }
}
