import 'package:flutter_test/flutter_test.dart';
import 'package:lensgo/main.dart';

void main() {
  testWidgets('LensGo app renders home screen', (WidgetTester tester) async {
    await tester.pumpWidget(const LensGoApp());
    expect(find.text('LensGo'), findsOneWidget);
  });
}