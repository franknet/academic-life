import 'package:academic_life/features/home/domain/entities/home_tab.dart';
import 'package:academic_life/features/home/domain/repository.dart';

class GetInitialHomeTabUseCase {
  final HomeRepository repository;

  GetInitialHomeTabUseCase({required this.repository});

  HomeTab call() => repository.getInitialTab();
}
