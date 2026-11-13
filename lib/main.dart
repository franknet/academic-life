import 'package:academic_life/di/dependecies_manager.dart';
import 'package:academic_life/main_navigation.dart';
import 'package:academic_life/ui/main_theme.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  DependenciesManager.instance.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Vida Acadêmica',
      theme: mainTheme,
      routerConfig: mainRouter,
    );
  }
}
