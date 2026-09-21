import 'package:equatable/equatable.dart';

abstract class GradesState extends Equatable {
  @override
  List<Object?> get props => [];
}

class GradesInitialState extends GradesState {}

class GradesSavedState extends GradesState {}
