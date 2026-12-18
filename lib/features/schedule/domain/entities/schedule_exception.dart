enum ScheduleErrorType {
  unauthenticated,
  loadFailed,
  saveFailed,
  updateFailed,
  deleteFailed,
  unknown,
}

class ScheduleException implements Exception {
  final ScheduleErrorType type;
  final String? message;

  const ScheduleException(this.type, {this.message});

  @override
  String toString() {
    if (message == null || message!.isEmpty) {
      return 'ScheduleException($type)';
    }
    return 'ScheduleException($type, $message)';
  }
}
