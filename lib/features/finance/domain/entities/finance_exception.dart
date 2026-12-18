enum FinanceErrorType {
  unauthenticated,
  loadFailed,
  saveFailed,
  updateFailed,
  deleteFailed,
  unknown,
}

class FinanceException implements Exception {
  final FinanceErrorType type;
  final String? message;

  const FinanceException(this.type, {this.message});

  @override
  String toString() {
    if (message == null || message!.isEmpty) {
      return 'FinanceException($type)';
    }
    return 'FinanceException($type, $message)';
  }
}
