import 'package:flutter_test/flutter_test.dart';
import 'package:aula_trivia/app.dart';

void main() {
  testWidgets('La aplicación carga la pantalla inicial', (tester) async {
    await tester.pumpWidget(const TriviaApp());
    expect(find.text('Aula Trivia'), findsOneWidget);
  });
}
