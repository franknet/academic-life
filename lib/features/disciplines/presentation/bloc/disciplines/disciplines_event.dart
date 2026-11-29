import 'package:equatable/equatable.dart';

abstract class DisciplinesEvent extends Equatable {
  const DisciplinesEvent();

  @override
  List<Object?> get props => [];
}

class DisciplinesFetchEvent extends DisciplinesEvent {
  final bool forceRefresh;
  const DisciplinesFetchEvent({this.forceRefresh = false});

  @override
  List<Object?> get props => [forceRefresh];
}

class DisciplinesFilterChangedEvent extends DisciplinesEvent {
  final String filter; // 'all', 'atencao', 'aprovadas', 'andamento'
  const DisciplinesFilterChangedEvent(this.filter);

  @override
  List<Object?> get props => [filter];
}

class DisciplinesSearchChangedEvent extends DisciplinesEvent {
  final String query;
  const DisciplinesSearchChangedEvent(this.query);

  @override
  List<Object?> get props => [query];
}
