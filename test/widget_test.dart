import 'package:flutter_test/flutter_test.dart';
import 'package:lecture6/main.dart';

void main() {
  testWidgets('main page builds', (tester) async {
    await tester.pumpWidget(const MainApp());
    // 只断言 AppBar 存在即可
    expect(find.byType(Scaffold), findsWidgets);
  });
}
