import 'package:academic_life/features/disciplines_add/domain/entities/discipline_entity.dart';
import 'package:equatable/equatable.dart';

abstract class DisciplinesEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class DisciplinesSaveEvent extends DisciplinesEvent {
  final DisciplineEntity disciplineEntity;

  new({required this.disciplineEntity});
}
