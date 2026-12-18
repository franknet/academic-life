import 'dart:async';

import 'package:academic_life/features/dashboard/domain/entities/dashboard_exception.dart';
import 'package:academic_life/features/dashboard/domain/entities/dashboard_summary_entity.dart';
import 'package:academic_life/features/dashboard/domain/repository.dart';
import 'package:academic_life/features/dashboard/domain/usecases/get_dashboard_user_name_use_case.dart';
import 'package:academic_life/features/dashboard/domain/usecases/watch_dashboard_summary_use_case.dart';
import 'package:academic_life/features/dashboard/presentation/bloc/dashboard/dashboard_bloc.dart';
import 'package:academic_life/features/dashboard/presentation/bloc/dashboard/dashboard_event.dart';
import 'package:academic_life/features/dashboard/presentation/bloc/dashboard/dashboard_state.dart';
import 'package:academic_life/features/dashboard/presentation/l10n/dashboard_error_localizer.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeDashboardRepository implements DashboardRepository {
  final StreamController<DashboardSummaryEntity?> summaryController =
      StreamController<DashboardSummaryEntity?>.broadcast();
  String? userName = 'Lucas';

  @override
  Stream<DashboardSummaryEntity?> watchSummary() => summaryController.stream;

  @override
  String? getCurrentUserDisplayName() => userName;

  Future<void> dispose() => summaryController.close();
}

void main() {
  late _FakeDashboardRepository repo;
  late DashboardBloc bloc;

  setUp(() {
    repo = _FakeDashboardRepository();
    bloc = DashboardBloc(
      watchDashboardSummaryUseCase: WatchDashboardSummaryUseCase(
        repository: repo,
      ),
      getDashboardUserNameUseCase: GetDashboardUserNameUseCase(
        repository: repo,
      ),
    );
  });

  tearDown(() async {
    await bloc.close();
    await repo.dispose();
  });

  test('emits empty loaded state with auth displayName when summary doc is null', () async {
    bloc.add(const DashboardInitializedEvent());
    await Future<void>.delayed(Duration.zero);
    expect(bloc.state.status, DashboardPageStatus.loading);
    expect(bloc.state.displayName, 'Lucas');

    repo.summaryController.add(null);
    await Future<void>.delayed(Duration.zero);

    expect(bloc.state.status, DashboardPageStatus.loaded);
    expect(bloc.state.isEmpty, isTrue);
    expect(bloc.state.displayName, 'Lucas');
  });

  test('streams populated server dashboard summary', () async {
    bloc.add(const DashboardInitializedEvent());
    await Future<void>.delayed(Duration.zero);

    const summary = DashboardSummaryEntity(
      greetingName: 'Lucas Silva',
      averageLabel: '8.4',
      activeDisciplinesValue: '6 Matrículas',
      approvalRateValue: '83.3%',
    );
    repo.summaryController.add(summary);
    await Future<void>.delayed(Duration.zero);

    expect(bloc.state.status, DashboardPageStatus.loaded);
    expect(bloc.state.isEmpty, isFalse);
    expect(bloc.state.displayName, 'Lucas Silva');
    expect(bloc.state.summary?.averageLabel, '8.4');
  });

  test('propagates backend stream error to state', () async {
    bloc.add(const DashboardInitializedEvent());
    await Future<void>.delayed(Duration.zero);

    repo.summaryController.addError(
      const DashboardException(
        DashboardErrorType.unauthenticated,
        message: 'Usuário não autenticado.',
      ),
    );
    await Future<void>.delayed(Duration.zero);

    expect(bloc.state.status, DashboardPageStatus.error);
    expect(bloc.state.error, DashboardUiError.unauthenticated);
    expect(bloc.state.errorMessage, 'Usuário não autenticado.');
  });
}
