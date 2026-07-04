import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:login_module/main.dart';

void main() {
  testWidgets('Login screen renders branding and sign-in card', (
    WidgetTester tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(1280, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(const LoginModuleApp());
    await tester.pumpAndSettle();

    expect(find.text('Baliuag'), findsOneWidget);
    expect(find.text('Sign in to your account'), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);
    expect(find.text('Microsoft'), findsOneWidget);
    expect(find.text('Remember me'), findsOneWidget);
    expect(find.text('Forget password'), findsOneWidget);
  });
}
