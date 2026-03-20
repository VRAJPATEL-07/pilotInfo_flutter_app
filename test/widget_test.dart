// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_data_pass_app/main.dart';

void main() {
  testWidgets('Screen A shows form fields and action button', (WidgetTester tester) async {
    await tester.pumpWidget(const AviationDataPassApp());

    expect(find.text('Screen A - Enter Pilot Data'), findsOneWidget);
    expect(find.text('Pilot Name'), findsOneWidget);
    expect(find.text('Flight Number'), findsOneWidget);
    expect(find.text('Aircraft Type'), findsOneWidget);
    expect(find.text('Pilot License Number'), findsOneWidget);
    expect(find.text('Base Airport'), findsOneWidget);
    expect(find.text('Years of Experience'), findsOneWidget);
    expect(find.text('Show My Data Entry'), findsOneWidget);
  });
}
