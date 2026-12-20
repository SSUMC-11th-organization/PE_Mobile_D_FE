import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'package:movielog/app/movie_log_app.dart';
import 'package:movielog/screens/login_screen.dart';
import 'package:movielog/screens/sign_up_screen.dart';

void main() {
  setUp(() {
    FlutterSecureStorage.setMockInitialValues(<String, String>{});
  });

  testWidgets('저장된 토큰이 없으면 로그인 화면이 표시된다', (WidgetTester tester) async {
    await tester.pumpWidget(const MovieLogApp());
    await tester.pumpAndSettle();

    expect(find.byType(LoginScreen), findsOneWidget);
    expect(find.text('MovieLog에 로그인'), findsOneWidget);
  });

  testWidgets('회원가입 버튼을 누르면 회원가입 화면으로 이동한다', (WidgetTester tester) async {
    await tester.pumpWidget(const MovieLogApp());
    await tester.pumpAndSettle();

    final signUpButton = find.widgetWithText(TextButton, '회원가입');

    await tester.ensureVisible(signUpButton);
    await tester.pumpAndSettle();

    await tester.tap(signUpButton);
    await tester.pumpAndSettle();

    expect(find.byType(SignUpScreen), findsOneWidget);
    expect(find.text('닉네임'), findsOneWidget);
  });
}
