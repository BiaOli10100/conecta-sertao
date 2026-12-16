
import 'package:flutter_test/flutter_test.dart';
import 'package:conecta_sertao/app.dart';

void main() {
  testWidgets('O aplicativo inicia corretamente', (WidgetTester tester) async {
    await tester.pumpWidget(const ConectaSertaoApp());

    expect(find.text('ConectaSertão'), findsOneWidget);
  });
}
