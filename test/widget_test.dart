import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:rm_field_portal/main.dart';
import 'package:rm_field_portal/screens/dashboard_screen.dart';

void main() {
  testWidgets('LoginScreen renders all required elements and toggles state', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const RmFieldPortalApp());

    expect(find.text('RM Field Portal'), findsOneWidget);
    expect(
      find.text('Sign in to manage daily customer visits'),
      findsOneWidget,
    );
    expect(find.text('Employee ID'), findsOneWidget);
    expect(find.text('e.g., EMP10429'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
    expect(find.text('Keep me signed in'), findsOneWidget);
    expect(find.text('Forgot Password?'), findsOneWidget);
    expect(find.text('Sign In'), findsOneWidget);
    expect(find.text('Internal Use Only • v1.0.0'), findsOneWidget);

    // Password starts obscured.
    EditableText passwordField = tester.widget<EditableText>(
      find.descendant(
        of: find.widgetWithText(TextFormField, 'Password'),
        matching: find.byType(EditableText),
      ),
    );
    expect(passwordField.obscureText, isTrue);

    // Toggle password visibility.
    await tester.tap(find.byIcon(Icons.visibility_outlined));
    await tester.pump();

    passwordField = tester.widget<EditableText>(
      find.descendant(
        of: find.widgetWithText(TextFormField, 'Password'),
        matching: find.byType(EditableText),
      ),
    );
    expect(passwordField.obscureText, isFalse);
    expect(find.byIcon(Icons.visibility_off_outlined), findsOneWidget);

    // Toggle Keep me signed in checkbox.
    Checkbox checkbox = tester.widget<Checkbox>(find.byType(Checkbox));
    expect(checkbox.value, isFalse);
    await tester.tap(find.byType(Checkbox));
    await tester.pump();
    checkbox = tester.widget<Checkbox>(find.byType(Checkbox));
    expect(checkbox.value, isTrue);

    // Tapping Sign In navigates to DashboardScreen.
    await tester.tap(find.widgetWithText(ElevatedButton, 'Sign In'));
    await tester.pumpAndSettle();
    expect(find.byType(DashboardScreen), findsOneWidget);
  });

  testWidgets('LoginScreen renders without overflow on compact 360x640', (
    WidgetTester tester,
  ) async {
    tester.view.devicePixelRatio = 1.0;
    tester.view.physicalSize = const Size(360, 640);
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const RmFieldPortalApp());
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.text('Sign In'), findsOneWidget);
    expect(find.text('Internal Use Only • v1.0.0'), findsOneWidget);
  });

  testWidgets('LoginScreen renders without overflow on standard 412x915', (
    WidgetTester tester,
  ) async {
    tester.view.devicePixelRatio = 1.0;
    tester.view.physicalSize = const Size(412, 915);
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const RmFieldPortalApp());
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.text('Sign In'), findsOneWidget);
    expect(find.text('Internal Use Only • v1.0.0'), findsOneWidget);
  });

  testWidgets(
    'LoginScreen renders without overflow when soft keyboard is open on 360x640',
    (WidgetTester tester) async {
      tester.view.devicePixelRatio = 1.0;
      tester.view.physicalSize = const Size(360, 640);
      tester.view.viewInsets = const FakeViewPadding(bottom: 300);
      addTearDown(tester.view.reset);

      await tester.pumpWidget(const RmFieldPortalApp());
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(find.text('RM Field Portal'), findsOneWidget);
    },
  );
}
