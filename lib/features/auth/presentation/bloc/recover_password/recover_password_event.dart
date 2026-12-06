import 'package:equatable/equatable.dart';

abstract class RecoverPasswordEvent extends Equatable {
  const RecoverPasswordEvent();

  @override
  List<Object?> get props => [];
}

class RecoverPasswordIdentifierChangedEvent extends RecoverPasswordEvent {
  final String identifier;

  const RecoverPasswordIdentifierChangedEvent({required this.identifier});

  @override
  List<Object?> get props => [identifier];
}

class RecoverPasswordClearedEvent extends RecoverPasswordEvent {
  const RecoverPasswordClearedEvent();
}

class RecoverPasswordSubmittedEvent extends RecoverPasswordEvent {
  final String identifier;

  const RecoverPasswordSubmittedEvent({required this.identifier});

  @override
  List<Object?> get props => [identifier];
}

class RecoverPasswordResetEvent extends RecoverPasswordEvent {
  const RecoverPasswordResetEvent();
}
