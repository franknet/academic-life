import 'package:equatable/equatable.dart';

abstract class RegisterEvent extends Equatable {
  const RegisterEvent();

  @override
  List<Object?> get props => [];
}

class RegisterPasswordChangedEvent extends RegisterEvent {
  final String password;

  const RegisterPasswordChangedEvent({required this.password});

  @override
  List<Object?> get props => [password];
}

class RegisterPasswordVisibilityToggledEvent extends RegisterEvent {
  const RegisterPasswordVisibilityToggledEvent();
}

class RegisterConfirmPasswordVisibilityToggledEvent extends RegisterEvent {
  const RegisterConfirmPasswordVisibilityToggledEvent();
}

class RegisterTermsToggledEvent extends RegisterEvent {
  final bool accepted;

  const RegisterTermsToggledEvent({required this.accepted});

  @override
  List<Object?> get props => [accepted];
}

class RegisterSubmittedEvent extends RegisterEvent {
  final String fullName;
  final String email;
  final String password;
  final String confirmPassword;

  const RegisterSubmittedEvent({
    required this.fullName,
    required this.email,
    required this.password,
    required this.confirmPassword,
  });

  @override
  List<Object?> get props => [fullName, email, password, confirmPassword];
}
