import 'package:academic_life/features/home/domain/entities/home_tab.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

@immutable
class HomeState extends Equatable {
  final HomeTab selectedTab;

  const HomeState({this.selectedTab = HomeTab.dashboard});

  HomeState copyWith({HomeTab? selectedTab}) {
    return HomeState(selectedTab: selectedTab ?? this.selectedTab);
  }

  @override
  List<Object?> get props => [selectedTab];
}
