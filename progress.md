# 第6课进度报告：基础组件与布局系统（profile_card）

> 课程：移动应用软件开发实训 · 2026秋　姓名：姚文婷　日期：2026-10-25
> 项目：`lecture6`（profile_card 个人名片页案例复现）
> 说明：本次案例复现按作业要求全程使用 TraeCode（AI）辅助，本人完成运行验证、调试与核对（AI 使用详情见第七节）。自主实践部分另行完成，不在本报告范围。

## 一、任务理解

按《学生实践指南六》复现课堂案例 profile_card「个人名片页」，分三步、每步一次 git 提交：

| 步骤 | 动作 | 提交信息 |
|------|------|----------|
| 步骤一 | Scaffold＋Column 骨架：头像（CircleAvatar）、姓名与签名（两行 Text）、统计条（三个 Expanded 数字块）、标签云（Wrap），只管结构与对齐 | `feat: profile skeleton with alignment` |
| 步骤二 | 容器美化：卡片与统计条加 BoxDecoration（圆角/阴影/留白），头像右下加 Stack+Positioned 在线状态点 | `feat: card decoration & status badge` |
| 步骤三 | 对照验收：零 RenderFlex 溢出告警；故意去掉 Expanded 观察挤压现象后恢复 | `feat: match design spec, zero overflow warnings` |

检查点：与设计稿一致；运行无 RenderFlex 溢出告警；能口头解释统计条为什么用 Expanded。

## 二、环境与工具

- Windows 11 + Flutter 3.35.5（stable）+ Dart 3.9.2；编辑器 TraeCode
- 运行目标：Chrome 147（`flutter run -d web-server`）；镜像 `storage.flutter-io.cn`
- 验证手段：`flutter analyze`、`flutter test`（widget 测试）、真实浏览器复测

## 三、过程记录

1. `flutter create lecture6` 建工程，`git init` 并提交脚手架与 README（`f3ec3fe`）；
2. **步骤一**：编写骨架——Column 依次放 CircleAvatar、姓名、签名、统计条 Row（三个 Expanded 各包一个「数字+标签」Column）、Wrap 标签云；同步把模板测试改为指向 ProfileCardApp（`40992ab` / `cdb7289`）；
3. **步骤二**：整体套白色圆角卡片 Container（radius 12、黑色 12% 阴影、24 外边距），统计条套浅色底圆角条，头像外包 Stack 用 `Positioned(right: 2, bottom: 2)` 压 18px 绿色圆点（白边 2.5），标签改为圆角小胶囊（`da3f14b`）；
4. **步骤三**：写两个 widget 测试做对照验收——360×800 竖屏断言无溢出且关键内容齐全；断言三个数字块间距相等（验证 Expanded 均分）。随后做指南要求的**故意实验**：临时去掉三个 Expanded 重跑，均分测试如期失败，实测间距变为 gap1=60.75 / gap2=70.875（按内容宽度挤在左侧、间距不等）；加回 Expanded 后 3/3 全绿（`ccd84ea`）；
5. **真实排障**（详见第六节）：浏览器复测抓到真实溢出（BOTTOM OVERFLOWED BY 23 PIXELS），改为可滚动卡片并补矮视口回归测试，复测零溢出（`449586b`）。

## 四、关键代码

**(1) 卡片套路 + 统计条 Expanded 均分**（AI 生成 + 本人验证）：

```dart
Container(
  margin: const EdgeInsets.all(24),
  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
  decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(12),
    boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 2))],
  ),
  child: Column(mainAxisSize: MainAxisSize.min, children: [ /* 头像/姓名/统计条/标签云 */ ]),
)

// 统计条：三个 Expanded 数字块，吃掉 Row 的全部剩余宽度并三等分
Row(children: [
  Expanded(child: _StatItem(value: '128', label: '帖子')),
  Expanded(child: _StatItem(value: '256', label: '关注')),
  Expanded(child: _StatItem(value: '1024', label: '粉丝')),
])
```

**(2) 层叠角标（Stack + Positioned）**：

```dart
Stack(children: [
  const CircleAvatar(radius: 48, /* … */ child: Text('姚')),
  Positioned(right: 2, bottom: 2,
    child: Container(width: 18, height: 18,
      decoration: BoxDecoration(color: Colors.green, shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 2.5)))),
])
```

**(3) 溢出修复：视口够高居中、不够高可滚动**（AI 建议 + 本人验证）：

```dart
body: LayoutBuilder(
  builder: (context, constraints) => SingleChildScrollView(
    child: ConstrainedBox(
      constraints: BoxConstraints(minHeight: constraints.maxHeight),
      child: Center(child: /* 卡片 */),
    ),
  ),
)
```

## 五、检查点结果

- [x] 三步各一次提交，提交信息与指南指定文案一致（另有脚手架、测试修复、溢出修复各一次，共 6 次提交）
- [x] `flutter analyze` → No issues found!
- [x] `flutter test` → 3/3 All tests passed!（含 360×800 零溢出断言、Expanded 均分断言、360×500 矮视口回归）
- [x] 真实浏览器（Chrome，视口 994×459）复测：无任何 RenderFlex 溢出/黄黑条纹
- [x] 页面与设计稿结构一致：头像+在线点、姓名、签名、三等分统计条、六枚标签云

## 六、问题与调试记录

**问题 1（故意实验）：去掉 Expanded 后统计条不再均分。**
现象：三个数字块按自身内容宽度挤在统计条左侧。用 widget 测试量化了这个现象：加 Expanded 时间距相等（各约 90.67px），去掉后变为 60.75 / 70.875（不等，随文字宽度走）。解释（约束三句话）：Row 把主轴剩余空间给 Expanded 按比例强制分配；没有 Expanded 时子组件只报自己的内容尺寸，Row 主轴上剩余空间无人认领。这就是统计条必须用 Expanded 的原因。

**问题 2（真实缺陷）：矮视口底部溢出 23px。**
现象：`flutter run -d chrome` 后浏览器窗口（实测 innerHeight=459）底部出现黄黑条纹「BOTTOM OVERFLOWED BY 23 PIXELS」，标签行被遮挡——但此前 360×800 的 widget 测试是绿的。定位：卡片 Column 总高约 520px，视口只有 459px，Center 给的松约束装不下内容，Column 底部越界——正是课上讲的「约束装不下内容就溢出」。测试漏报的原因：测试表面设的 800 高，卡片装得下。修复：`LayoutBuilder` 读视口高度，外套 `SingleChildScrollView`，内部 `ConstrainedBox(minHeight: 视口高)` + `Center`，实现「够高居中、不够滚」；同时补一条 360×500 矮视口回归测试（滚动后断言标签可见）。验证：重启服务换端口（避开浏览器旧缓存）复测，矮视口下滚动正常、控制台无任何 overflow 报错。

**问题 3：模板测试引用失效。**
`flutter create` 的 widget_test.dart 引用 MyApp，重写 main.dart 后编译报错；替换为针对 ProfileCardApp 的冒烟测试后通过。

## 七、AI 使用记录

| # | 使用点 | 指令摘要 | 验证方式 |
|---|--------|----------|----------|
| 1 | 工程脚手架与 README | 创建 lecture6 工程、初始化独立 git 仓库 | flutter analyze 零问题；git log 核对 |
| 2 | 名片页三步代码 | 按指南生成骨架→装饰→验收三步代码 | 每步 flutter analyze + widget 测试；真实浏览器渲染核对 |
| 3 | 故意实验设计 | 用测试量化「去 Expanded」现象 | 实测间距 60.75/70.875 ≠ 均分，恢复后 3/3 绿 |
| 4 | 溢出修复 | 矮视口溢出的根因分析与可滚动方案 | 新增 360×500 回归测试；换端口复测零溢出 |

**声明**：以上代码均由 AI 辅助生成、本人逐行核对并运行验证，对提交内容负责。

## 八、证据截图

（源文件在仓库 `shots/` 目录）
- 截图 1：`shots/修前-底部溢出23px.png`——浏览器实拍黄黑条纹「BOTTOM OVERFLOWED BY 23 PIXELS」
- 截图 2：`shots/修后-零溢出.png`——修复后完整页面（头像+在线点、统计条、标签云），无警告
- 截图 3：`shots/git-log.txt`——六次提交记录
- 截图 4：`shots/flutter-test.txt`——flutter test 3/3 通过输出

## 九、自评

- ①骨架与对齐：完成（Column 纵向五区，统计条 Expanded 三等分，Wrap 标签云）
- ②容器美化：完成（卡片与统计条两处 BoxDecoration 圆角/阴影/留白，标签胶囊）
- ③层叠角标：完成（Stack + Positioned 在线状态点，白边压头像）
- ④零溢出检查点：完成（故意实验 + 真实溢出修复，测试与浏览器双重验证）
- ⑤Git 规范：完成（6 次提交，三步主提交信息与指南一致）

## 十、一句话收获与下一步计划

收获：约束三句话（父给约束、子报尺寸、Expanded 强制分配）不是口号——这次亲手用它解释了「统计条挤成一团」（剩余空间无人认领）和「底部黄黑条纹」（约束装不下内容）两个真实现象；还学到测试表面尺寸选不对，溢出问题会漏网。
下一步计划：完成自主实践四项（对齐任务卡、弹性分配、层叠角标、容器美化），并尝试扩展练习修复演示站 EX1~EX5。
