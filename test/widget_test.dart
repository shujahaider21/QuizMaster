import 'package:flutter_test/flutter_test.dart';
import 'package:quiz_master/main.dart';

void main() {
  testWidgets('App loads and shows title', (WidgetTester tester) async {
    await tester.pumpWidget(const QuizMasterApp());
    await tester.pumpAndSettle();
    expect(find.text('QuizMaster'), findsOneWidget);
  });
}
