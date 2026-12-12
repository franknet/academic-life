import 'package:academic_life/features/home/domain/usecases/get_initial_home_tab_use_case.dart';
import 'package:academic_life/features/home/presentation/bloc/home/home_event.dart';
import 'package:academic_life/features/home/presentation/bloc/home/home_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final GetInitialHomeTabUseCase getInitialHomeTabUseCase;

  HomeBloc({required this.getInitialHomeTabUseCase})
    : super(const HomeState()) {
    on<HomeInitializedEvent>(_onInitialized);
    on<HomeTabSelectedEvent>(_onTabSelected);
  }

  void _onInitialized(HomeInitializedEvent event, Emitter<HomeState> emit) {
    emit(state.copyWith(selectedTab: getInitialHomeTabUseCase()));
  }

  void _onTabSelected(HomeTabSelectedEvent event, Emitter<HomeState> emit) {
    emit(state.copyWith(selectedTab: event.tab));
  }
}
