import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lecture6/main.dart';

void main() {
  testWidgets('profile card renders without overflow at phone width',
      (tester) async {
    // 模拟手机竖屏尺寸（逻辑像素），窄屏最容易暴露 RenderFlex 溢出
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    // 若有 RenderFlex 溢出，pump 阶段会抛 FlutterError，测试直接失败
    await tester.pumpWidget(const ProfileCardApp());

    // 关键内容逐项核对
    expect(find.text('姚文婷'), findsOneWidget);
    expect(find.text('移动应用开发学习者 · Flutter 在路上'), findsOneWidget);
    expect(find.text('帖子'), findsOneWidget);
    expect(find.text('关注'), findsOneWidget);
    expect(find.text('粉丝'), findsOneWidget);
    expect(find.text('Flutter'), findsOneWidget);
  });

  testWidgets('no overflow on short viewport (scrollable card)',
      (tester) async {
    // 矮视口（如浏览器窗口较矮时）卡片内容比屏幕高，必须可滚动而非溢出
    tester.view.physicalSize = const Size(360, 500);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const ProfileCardApp());

    expect(find.text('姚文婷'), findsOneWidget);
    // 标签 initially 可能在视口外，滚动到底部后应可见
    await tester.drag(find.byType(SingleChildScrollView), const Offset(0, -300));
    await tester.pumpAndSettle();
    expect(find.text('音乐'), findsOneWidget);
  });

  testWidgets('three stat blocks are evenly distributed by Expanded',
      (tester) async {
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const ProfileCardApp());

    // 统计条卡片 = 屏幕宽 360 - 外层卡片 margin 24*2 - padding 20*2 = 272
    // 三个 Expanded 等分后，三个数字块的中心应分别落在 1/6、3/6、5/6 处
    final left = tester.getTopLeft(find.text('帖子'));
    final mid = tester.getTopLeft(find.text('关注'));
    final right = tester.getTopLeft(find.text('粉丝'));
    final gap1 = mid.dx - left.dx;
    final gap2 = right.dx - mid.dx;
    expect((gap1 - gap2).abs() < 1.0, isTrue,
        reason: '三个数字块间距应相等（gap1=$gap1, gap2=$gap2）');
    expect(gap1, greaterThan(50), reason: 'Expanded 应把数字块拉开而不是挤在一起');
  });
}
