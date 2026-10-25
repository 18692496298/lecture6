# lecture6 · 个人名片页（profile_card）

移动应用软件开发实训 · 第 6 课「基础组件与布局系统」课堂作业六——案例复现。

## 内容

按《学生实践指南六》复现课堂案例 **profile_card**：个人名片页，包含头像（含在线状态徽标）、姓名与签名、统计条（帖子 / 关注 / 粉丝）、兴趣标签云。

## 涉及知识点

- 布局骨架：`Scaffold` + `Column` 纵向结构
- 对齐：`Row`/`Column` 的 `mainAxisAlignment` / `crossAxisAlignment`
- 弹性分配：统计条三个数字块用 `Expanded` 等分
- 流式排列：`Wrap` 实现标签云
- 层叠定位：`Stack` + `Positioned` 实现头像右下角在线状态点
- 容器美化：`Container` + `BoxDecoration`（圆角 / 阴影 / 留白）

## 运行

```bash
flutter pub get
flutter run -d chrome
```

## 测试

```bash
flutter test
```

widget 测试会断言页面无 RenderFlex 溢出等渲染异常。

## 提交记录

按指南三步骤逐步提交：

1. `feat: profile skeleton with alignment` —— 骨架与对齐
2. `feat: card decoration & status badge` —— 容器美化与状态徽标
3. `feat: match design spec, zero overflow warnings` —— 对照验收，零溢出告警
