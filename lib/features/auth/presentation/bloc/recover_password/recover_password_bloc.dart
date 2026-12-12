import 'package:academic_life/features/auth/domain/entities/auth_exception.dart';
import 'package:academic_life/features/auth/domain/usecases/recover_password_use_case.dart';
import 'package:academic_life/features/auth/presentation/bloc/recover_password/recover_password_event.dart';
import 'package:academic_life/features/auth/presentation/bloc/recover_password/recover_password_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RecoverPasswordBloc
    extends Bloc<RecoverPasswordEvent, RecoverPasswordState> {
  final RecoverPasswordUseCase recoverPasswordUseCase;

  RecoverPasswordBloc({required this.recoverPasswordUseCase})
    : super(const RecoverPasswordState()) {
    on<RecoverPasswordIdentifierChangedEvent>(_onIdentifierChanged);
    on<RecoverPasswordClearedEvent>(_onCleared);
    on<RecoverPasswordSubmittedEvent>(_onSubmitted);
    on<RecoverPasswordResetEvent>(_onReset);
  }

  void _onIdentifierChanged(
    RecoverPasswordIdentifierChangedEvent event,
    Emitter<RecoverPasswordState> emit,
  ) {
    final trimmed = event.identifier.trim();
    final String hint;
    if (trimmed.contains('@')) {
      hint = 'E-mail detectado';
    } else if (RegExp(r'^[\d.]+$').hasMatch(trimmed) && trimmed.isNotEmpty) {
      hint = 'RA numérico detectado';
    } else {
      hint = 'Ex: 2024.12345';
    }

    emit(
      state.copyWith(
        identifier: event.identifier,
        hintText: hint,
        clearError: true,
      ),
    );
  }

  void _onCleared(
    RecoverPasswordClearedEvent event,
    Emitter<RecoverPasswordState> emit,
  ) {
    emit(
      state.copyWith(
        identifier: '',
        hintText: 'Ex: 2024.12345',
        clearError: true,
      ),
    );
  }

  Future<void> _onSubmitted(
    RecoverPasswordSubmittedEvent event,
    Emitter<RecoverPasswordState> emit,
  ) async {
    final target = event.identifier.trim();
    if (target.isEmpty) {
      emit(
        state.copyWith(
          status: RecoverPasswordStatus.error,
          errorMessage: 'Digite seu e-mail institucional ou RA.',
        ),
      );
      return;
    }

    emit(state.copyWith(status: RecoverPasswordStatus.loading, clearError: true));
    try {
      await recoverPasswordUseCase(identifier: target);
      emit(
        state.copyWith(
          status: RecoverPasswordStatus.success,
          sentTarget: target,
        ),
      );
    } on AuthException catch (e) {
      emit(
        state.copyWith(
          status: RecoverPasswordStatus.error,
          errorMessage: _messageFor(e.type),
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          status: RecoverPasswordStatus.error,
          errorMessage: 'Não foi possível enviar as instruções.',
        ),
      );
    }
  }

  void _onReset(
    RecoverPasswordResetEvent event,
    Emitter<RecoverPasswordState> emit,
  ) {
    emit(
      state.copyWith(
        status: RecoverPasswordStatus.initial,
        clearSentTarget: true,
        clearError: true,
      ),
    );
  }

  String _messageFor(AuthErrorType type) => switch (type) {
    AuthErrorType.invalidEmail =>
      'Informe um e-mail válido para receber as instruções.',
    AuthErrorType.userNotFound =>
      'Nenhuma conta encontrada com este e-mail.',
    AuthErrorType.tooManyRequests =>
      'Muitas tentativas. Aguarde alguns minutos e tente novamente.',
    AuthErrorType.network => 'Sem conexão. Verifique sua internet.',
    _ => 'Não foi possível enviar as instruções.',
  };
}
