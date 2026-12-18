enum DisciplineErrorType {
  unauthenticated,
  loadFailed,
  saveFailed,
  updateFailed,
  deleteFailed,
  unknown,
}

class DisciplineException implements Exception {
  final DisciplineErrorType type;
  final String? message;

  const DisciplineException(this.type, {this.message});

  @override
  String toString() {
    if (message == null || message!.isEmpty) {
      return 'DisciplineException($type)';
    }
    return 'DisciplineException($type, $message)';
  }
}
