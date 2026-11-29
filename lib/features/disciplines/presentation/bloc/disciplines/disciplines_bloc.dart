import 'package:academic_life/features/disciplines/domain/entities/discipline_entity.dart';
import 'package:academic_life/features/disciplines/domain/entities/grade_entity.dart';
import 'package:academic_life/features/disciplines/domain/usecases/get_disciplines_use_case.dart';
import 'package:academic_life/features/disciplines/presentation/bloc/disciplines/disciplines_event.dart';
import 'package:academic_life/features/disciplines/presentation/bloc/disciplines/disciplines_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DisciplinesBloc extends Bloc<DisciplinesEvent, DisciplinesState> {
  final GetDisciplinesUseCase useCase;

  DisciplinesBloc({required this.useCase})
    : super(const DisciplinesInitialState()) {
    on<DisciplinesFetchEvent>(_onFetchDisciplines);
    on<DisciplinesFilterChangedEvent>(_onFilterChanged);
    on<DisciplinesSearchChangedEvent>(_onSearchChanged);
  }

  static final List<DisciplineEntity> defaultMockDisciplines = [
    DisciplineEntity(
      code: 'MAT-302',
      name: 'Cálculo Numérico e Dif. III',
      professor: 'Prof. Dr. Carlos Mendes',
      semester: '2024.2',
      color: 'amber',
      workloadHours: '72h',
      attendancePercentage: 86,
      currentGrade: 6.2,
      status: DisciplineStatus.attention,
      statusDescription: 'Em atenção (Necessita 6.8 na P2)',
      nextEvaluation: 'P2 em 12/Jul (Meta: 6.8)',
      grades: [
        GradeEntity(code: 'g1', label: 'P1', grade: '5.8', weight: 40),
        GradeEntity(code: 'g2', label: 'T1', grade: '6.6', weight: 20),
        GradeEntity(code: 'g3', label: 'P2', grade: '', weight: 40),
      ],
    ),
    DisciplineEntity(
      code: 'DCC-415',
      name: 'IA & Machine Learning',
      professor: 'Profa. Dra. Helena S.',
      semester: '2024.2',
      color: 'emerald',
      workloadHours: '60h',
      attendancePercentage: 96,
      currentGrade: 9.4,
      status: DisciplineStatus.approved,
      statusDescription: 'Aprovado por Média com Distinção',
      nextEvaluation: 'Aproveitamento excepcional',
      grades: [
        GradeEntity(code: 'g4', label: 'P1', grade: '9.5', weight: 35),
        GradeEntity(code: 'g5', label: 'T1', grade: '9.2', weight: 25),
        GradeEntity(code: 'g6', label: 'Artigo', grade: '9.5', weight: 40),
      ],
    ),
    DisciplineEntity(
      code: 'DCC-280',
      name: 'Engenharia de Software Mod.',
      professor: 'Prof. Me. Thiago A.',
      semester: '2024.2',
      color: 'emerald',
      workloadHours: '72h',
      attendancePercentage: 92,
      currentGrade: 8.9,
      status: DisciplineStatus.approved,
      statusDescription: 'Aprovado por Média',
      nextEvaluation: 'Projeto integrador aprovado',
      grades: [
        GradeEntity(code: 'g7', label: 'P1', grade: '8.5', weight: 40),
        GradeEntity(
          code: 'g8',
          label: 'Sprint Final',
          grade: '9.3',
          weight: 60,
        ),
      ],
    ),
    DisciplineEntity(
      code: 'DCC-310',
      name: 'Banco de Dados Distribuídos',
      professor: 'Profa. Dra. Mariana R.',
      semester: '2024.2',
      color: 'emerald',
      workloadHours: '60h',
      attendancePercentage: 98,
      currentGrade: 8.8,
      status: DisciplineStatus.approved,
      statusDescription: 'Aprovado por Média',
      nextEvaluation: 'Última nota: 8.8 (Projeto Sharding) • 04/Jul',
      grades: [
        GradeEntity(code: 'g9', label: 'P1', grade: '8.8', weight: 50),
        GradeEntity(
          code: 'g10',
          label: 'Projeto Sharding',
          grade: '8.8',
          weight: 50,
        ),
      ],
    ),
    DisciplineEntity(
      code: 'DCC-340',
      name: 'Redes de Comp. e Segurança',
      professor: 'Prof. Dr. André Prado',
      semester: '2024.2',
      color: 'indigo',
      workloadHours: '72h',
      attendancePercentage: 90,
      currentGrade: 7.8,
      status: DisciplineStatus.inProgress,
      statusDescription: 'Em andamento (Regular)',
      nextEvaluation: 'Aguardando: Lab Packet Tracer (Peso 3.0)',
      grades: [GradeEntity(code: 'g11', label: 'P1', grade: '7.8', weight: 30)],
    ),
    DisciplineEntity(
      code: 'HUM-105',
      name: 'Ética, Soc. & Inovação',
      professor: 'Profa. Camila Fontes',
      semester: '2024.2',
      color: 'emerald',
      workloadHours: '36h',
      attendancePercentage: 95,
      currentGrade: 9.0,
      status: DisciplineStatus.approved,
      statusDescription: 'Aprovado por Média',
      nextEvaluation: 'Nota final concluída: 9.0 • Créditos concluídos',
      grades: [
        GradeEntity(code: 'g12', label: 'Seminário', grade: '9.0', weight: 50),
        GradeEntity(
          code: 'g13',
          label: 'Ensaio Final',
          grade: '9.0',
          weight: 50,
        ),
      ],
    ),
  ];

  Future<void> _onFetchDisciplines(
    DisciplinesFetchEvent event,
    Emitter<DisciplinesState> emit,
  ) async {
    emit(const DisciplinesLoadingState());
    try {
      final disciplines = await useCase();
      final list = disciplines.isNotEmpty
          ? disciplines
          : defaultMockDisciplines;
      _emitLoadedState(emit, list, 'all', '');
    } catch (_) {
      // In development or offline without backend, fallback to the Stitch prototype disciplines
      _emitLoadedState(emit, defaultMockDisciplines, 'all', '');
    }
  }

  void _onFilterChanged(
    DisciplinesFilterChangedEvent event,
    Emitter<DisciplinesState> emit,
  ) {
    if (state is DisciplinesLoadedState) {
      final current = state as DisciplinesLoadedState;
      _emitLoadedState(
        emit,
        current.disciplines,
        event.filter,
        current.searchQuery,
      );
    }
  }

  void _onSearchChanged(
    DisciplinesSearchChangedEvent event,
    Emitter<DisciplinesState> emit,
  ) {
    if (state is DisciplinesLoadedState) {
      final current = state as DisciplinesLoadedState;
      _emitLoadedState(
        emit,
        current.disciplines,
        current.activeFilter,
        event.query,
      );
    }
  }

  void _emitLoadedState(
    Emitter<DisciplinesState> emit,
    List<DisciplineEntity> disciplines,
    String filter,
    String query,
  ) {
    final lowerQuery = query.toLowerCase().trim();

    final filtered = disciplines.where((item) {
      final matchesFilter = switch (filter) {
        'atencao' => item.status == DisciplineStatus.attention,
        'aprovadas' => item.status == DisciplineStatus.approved,
        'andamento' => item.status == DisciplineStatus.inProgress,
        _ => true,
      };

      final matchesQuery =
          lowerQuery.isEmpty ||
          item.name.toLowerCase().contains(lowerQuery) ||
          item.code.toLowerCase().contains(lowerQuery) ||
          item.professor.toLowerCase().contains(lowerQuery);

      return matchesFilter && matchesQuery;
    }).toList();

    int approved = 0;
    int attention = 0;
    int inProgress = 0;
    double sumGrades = 0.0;
    int gradedCount = 0;

    for (final d in disciplines) {
      if (d.status == DisciplineStatus.approved) approved++;
      if (d.status == DisciplineStatus.attention) attention++;
      if (d.status == DisciplineStatus.inProgress) inProgress++;
      if (d.currentGrade != null) {
        sumGrades += d.currentGrade!;
        gradedCount++;
      }
    }

    final average = gradedCount > 0 ? (sumGrades / gradedCount) : 0.0;
    final progress = (average * 10).round().clamp(0, 100);

    emit(
      DisciplinesLoadedState(
        disciplines: disciplines,
        filteredDisciplines: filtered,
        activeFilter: filter,
        searchQuery: query,
        weightedAverage: double.parse(average.toStringAsFixed(1)),
        activeDisciplinesCount: disciplines.length,
        approvedCount: approved,
        attentionCount: attention,
        inProgressCount: inProgress,
        overallProgressPercentage: progress,
      ),
    );
  }
}
