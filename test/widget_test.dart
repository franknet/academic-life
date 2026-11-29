import 'package:academic_life/di/dependecies_manager.dart';
import 'package:academic_life/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  setUp(() {
    DependenciesManager.instance.init();
  });

  testWidgets('App boots and loads Disciplinas page', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('Disciplinas'), findsWidgets);
    expect(find.text('Acompanhe suas disciplinas e notas'), findsOneWidget);
  });
}
