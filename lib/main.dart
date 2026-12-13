import 'package:academic_life/core/firebase/firebase_emulator_config.dart';
import 'package:academic_life/di/dependecies_manager.dart';
import 'package:academic_life/firebase_options.dart';
import 'package:academic_life/l10n/app_localizations.dart';
import 'package:academic_life/main_navigation.dart';
import 'package:academic_life/ui/main_theme.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await FirebaseEmulatorConfig.connectIfEnabled();
  DependenciesManager.instance.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: const [Locale('pt', 'BR'), Locale('en')],
      theme: mainTheme,
      routerConfig: mainRouter,
    );
  }
}
