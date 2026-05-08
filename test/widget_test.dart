import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:notesphere/features/auth/presentation/pages/splash_page.dart';

void main() {
  testWidgets('splash page renders app title', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: SplashPage()));
    expect(find.text('NoteSphere'), findsOneWidget);
  });
}
