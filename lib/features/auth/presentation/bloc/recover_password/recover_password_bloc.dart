import 'package:academic_life/features/auth/domain/entities/auth_exception.dart';
import 'package:academic_life/features/auth/domain/usecases/recover_password_use_case.dart';
import 'package:academic_life/features/auth/presentation/bloc/recover_password/recover_password_event.dart';
import 'package:academic_life/features/auth/presentation/bloc/recover_password/recover_password_state.dart';
import 'package:academic_life/features/auth/presentation/l10n/auth_error_localizer.dart';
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
    final RecoverIdentifierHint hint;
    if (trimmed.contains('@')) {
      hint = RecoverIdentifierHint.emailDetected;
    } else if (RegExp(r'^[\d.]+$').hasMatch(trimmed) && trimmed.isNotEmpty) {
      hint = RecoverIdentifierHint.raDetected;
    } else {
      hint = RecoverIdentifierHint.defaultHint;
    }

    emit(
      state.copyWith(
        identifier: event.identifier,
        identifierHint: hint,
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
        identifierHint: RecoverIdentifierHint.defaultHint,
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
          error: AuthUiError.emptyIdentifier,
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
          error: AuthUiError.fromRecoverError(e.type),
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          status: RecoverPasswordStatus.error,
          error: AuthUiError.recoverFailed,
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
}
