import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lecture6/main.dart';

void main() {
  testWidgets('profile card renders without overflow', (tester) async {
    await tester.pumpWidget(const ProfileCardApp());
    expect(find.text('姚文婷'), findsOneWidget);
  });
}
