import 'package:academic_life/features/home/domain/entities/home_tab.dart';
import 'package:academic_life/features/home/domain/repository.dart';

class HomeRepositoryImpl implements HomeRepository {
  @override
  HomeTab getInitialTab() => HomeTab.dashboard;
}
