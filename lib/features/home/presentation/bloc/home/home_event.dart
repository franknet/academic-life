import 'package:academic_life/features/home/domain/entities/home_tab.dart';
import 'package:equatable/equatable.dart';

abstract class HomeEvent extends Equatable {
  const HomeEvent();

  @override
  List<Object?> get props => [];
}

class HomeInitializedEvent extends HomeEvent {
  const HomeInitializedEvent();
}

class HomeTabSelectedEvent extends HomeEvent {
  final HomeTab tab;

  const HomeTabSelectedEvent({required this.tab});

  @override
  List<Object?> get props => [tab];
}
