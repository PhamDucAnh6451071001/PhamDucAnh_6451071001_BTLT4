// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:bai4/apps/scheduler_app.dart';

void main() {
  testWidgets('Scheduler app displays MSSV', (WidgetTester tester) async {
    await tester.pumpWidget(const SchedulerApp());

    expect(find.text('ĐẶT LỊCH HẸN'), findsOneWidget);
    expect(find.text('MSSV: 6451071001'), findsOneWidget);
  });
}
