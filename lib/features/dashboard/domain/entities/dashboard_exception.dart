enum DashboardErrorType { unauthenticated, loadFailed, unknown }

class DashboardException implements Exception {
  final DashboardErrorType type;
  final String? message;

  const DashboardException(this.type, {this.message});

  @override
  String toString() {
    if (message == null || message!.isEmpty) {
      return 'DashboardException($type)';
    }
    return 'DashboardException($type, $message)';
  }
}
