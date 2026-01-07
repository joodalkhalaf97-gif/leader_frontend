import 'package:flutter_test/flutter_test.dart';
import 'package:leader_frontend/main.dart';

void main() {
  testWidgets('App basic load test', (WidgetTester tester) async {
    // بناء التطبيق باستخدام الكلاس LeaderApp
    await tester.pumpWidget(const LeaderApp());

    // التحقق من أن التطبيق موجود في شجرة العناصر
    expect(find.byType(LeaderApp), findsOneWidget);
  });
}