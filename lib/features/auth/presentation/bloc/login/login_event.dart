import 'package:academic_life/features/auth/domain/repository.dart';
import 'package:equatable/equatable.dart';

abstract class LoginEvent extends Equatable {
  const LoginEvent();

  @override
  List<Object?> get props => [];
}

class LoginCheckSavedCredentialEvent extends LoginEvent {
  const LoginCheckSavedCredentialEvent();
}

class LoginSubmittedEvent extends LoginEvent {
  final String email;
  final String password;

  const LoginSubmittedEvent({required this.email, required this.password});

  @override
  List<Object?> get props => [email, password];
}

class LoginWithSavedCredentialEvent extends LoginEvent {
  const LoginWithSavedCredentialEvent();
}

class LoginSocialSubmittedEvent extends LoginEvent {
  final SocialAuthProvider provider;

  const LoginSocialSubmittedEvent({required this.provider});

  @override
  List<Object?> get props => [provider];
}

class LoginRememberMeToggledEvent extends LoginEvent {
  final bool rememberMe;

  const LoginRememberMeToggledEvent({required this.rememberMe});

  @override
  List<Object?> get props => [rememberMe];
}

class LoginPasswordVisibilityToggledEvent extends LoginEvent {
  const LoginPasswordVisibilityToggledEvent();
}

class LoginSwitchAccountEvent extends LoginEvent {
  const LoginSwitchAccountEvent();
}
