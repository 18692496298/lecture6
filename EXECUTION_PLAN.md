# 课堂作业六 · 执行步骤清单

> 课程：移动应用软件开发实训 · 2026秋 第8周 · 基础组件与布局系统
> 仓库：`D:\姚文婷\作业文件夹\lecture6`（独立仓库，3 次以上提交）
> 指南依据：《学生实践指南六》+ 《课堂作业六要求单页》+ 课件 m6（口令 DW5F7C）

---

## 0. 全局约定

- 所有自主实践 widget 放在同一 `lecture6` 工程内，新建 `lib/demos/` 目录，每个任务一个独立 `.dart` 文件
- 通过 `MainPage`（用 `ListView` 或 `TabBar`）入口跳转各演示页，避免多次 `flutter create`
- 每项任务完成后 **一次 git 提交**，提交信息按指南格式
- 每项任务至少 **一张截图**，存在 `shots/自主实践-N-描述.png`
- AI 使用标注：在本文件末尾的「AI 使用记录表」中逐条登记

### 工程骨架改造（一次性）

```
lecture6/
├── lib/
│   ├── main.dart              ← MainPage：底部导航/列表跳转到各 demo
│   ├── profile_card.dart      ← 已有的个人名片页（案例复现）
│   └── demos/                 ← 新增：4 项自主实践各一个文件
│       ├── alignment_demo.dart
│       ├── expanded_demo.dart
│       ├── stack_badge_demo.dart
│       └── container_beauty_demo.dart
├── shots/                     ← 截图目录
└── test/
```

提交：`git commit -m "refactor: add MainPage shell + demos dir"`

---

## ✅ 已完成：案例复现 profile_card

| 步骤 | 内容 | 提交 |
|------|------|------|
| 步骤一 | 骨架：Scaffold+Column、CircleAvatar、姓名签名、三个 Expanded 统计块、Wrap 标签云 | `40992ab` feat: profile skeleton with alignment |
| 步骤二 | 美化：卡片/统计条 BoxDecoration、Stack+Positioned 在线状态点 | `da3f14b` feat: card decoration & status badge |
| 步骤三 | 验收：widget 测试零溢出、故意去 Expanded 观察挤压后恢复 | `ccd84ea` feat: match design spec, zero overflow warnings |
| + 溢出修复 | 真实浏览器矮视口 bottom overflow 23px，改为 LayoutBuilder+SingleChildScrollView | `449586b` fix: scrollable card to eliminate bottom overflow on short viewports |

**检查点**：
- [x] 与设计稿一致
- [x] 无 RenderFlex 溢出告警
- [x] 能口头解释统计条为什么用 Expanded
- [x] `flutter analyze` No issues；`flutter test` 3/3 passed

---

## 📝 自主实践 1：对齐任务卡（六种对齐场景）

**课件原文**：「对齐任务卡 — Row/Column + 对齐参数逐个验证」
**关键知识点**：`mainAxisAlignment` 6 种 + `crossAxisAlignment` 配合

### 要做的

#### Step 1.1 创建 `lib/demos/alignment_demo.dart`

用一个可切换的演示页，展示 **Row** 的六种 `mainAxisAlignment`：

| # | 场景 | mainAxisAlignment | crossAxisAlignment | 图示说明 |
|---|------|-------------------|-------------------|----------|
| 1 | 左对齐 | `MainAxisAlignment.start` | `CrossAxisAlignment.center` | 三个方块紧贴左边 |
| 2 | 居中 | `MainAxisAlignment.center` | `CrossAxisAlignment.center` | 三个方块整组居中 |
| 3 | 右对齐 | `MainAxisAlignment.end` | `CrossAxisAlignment.center` | 三个方块紧贴右边 |
| 4 | 两端均匀 | `MainAxisAlignment.spaceBetween` | `CrossAxisAlignment.center` | 首贴左、尾贴右、中间等分 |
| 5 | 环绕均匀 | `MainAxisAlignment.spaceAround` | `CrossAxisAlignment.center` | 每块周围空间相等 |
| 6 | 等分空间 | `MainAxisAlignment.spaceEvenly` | `CrossAxisAlignment.center` | 所有间隙完全相等 |

**实现要点**：
- 每个场景一个 `Row`，内部放三个不同颜色、不同高度的 `Container(width:40, height:??)`（故意让 height 不同，用来观察 crossAxisAlignment 差异）
- 外层用 `Container(decoration: border.all(color: Colors.grey))` 框住 Row 的父级宽度，让你能看出"两端到哪"
- 顶部放一个 `Row(mainAxisAlignment: spaceEvenly)` 的 6 个按钮，点哪个切换哪个场景
- 顶部或底部放一个 `Text('当前参数: mainAxisAlignment = ${当前值.toString()}')` 显示参数

#### Step 1.2 补一张 Column 对齐

在同页或同文件下半部分，展示 `Column` 的 6 种对齐（结构同上，Row 换 Column，主轴变竖直）。

#### Step 1.3 截图要点（共 6+1 张）

| 截图文件 | 内容 |
|----------|------|
| `shots/自主实践1-对齐-01-start.png` | Row + mainAxisAlignment.start |
| `shots/自主实践1-对齐-02-center.png` | Row + mainAxisAlignment.center |
| `shots/自主实践1-对齐-03-end.png` | Row + mainAxisAlignment.end |
| `shots/自主实践1-对齐-04-spaceBetween.png` | Row + mainAxisAlignment.spaceBetween |
| `shots/自主实践1-对齐-05-spaceAround.png` | Row + mainAxisAlignment.spaceAround |
| `shots/自主实践1-对齐-06-spaceEvenly.png` | Row + mainAxisAlignment.spaceEvenly |
| `shots/自主实践1-对齐-07-Column六场景.png` | Column 六种对齐拼图或分屏 |

每张截图上 **必须能看到参数文字标注**（即页面上显示"mainAxisAlignment = MainAxisAlignment.xxx"的 Text）。

#### Step 1.4 提交

```bash
git add lib/demos/alignment_demo.dart lib/main.dart shots/自主实践1-对齐-*.png
git commit -m "feat: alignment demo - 6 mainAxisAlignment scenarios for Row/Column"
```

---

## 📝 自主实践 2：弹性分配实验

**课件原文**：「Expanded 比例布局 — 1:2:1 / 2:1:1 两种比例实验截图」
**指南补充**：「三栏 2:1:1 布局 + 一栏内容超长时的表现记录」

### 要做的

#### Step 2.1 创建 `lib/demos/expanded_demo.dart`

用一个 TabBar 或切换按钮，展示以下 **三种情况**：

| Tab | 内容 | Expanded flex 参数 | 观察要点 |
|-----|------|-------------------|----------|
| ① | 比例 1:2:1 | `Expanded(flex:1)` + `Expanded(flex:2)` + `Expanded(flex:1)` | 中间那栏宽度是两侧的两倍 |
| ② | 比例 2:1:1 | `Expanded(flex:2)` + `Expanded(flex:1)` + `Expanded(flex:1)` | 左侧那栏宽度是中间/右侧的两倍 |
| ③ | 一栏超长 | 比例自定（如 1:1:1），让中间栏放一段 **超长不会换行的文字**（如 50 个 "W" 或一段连续文本） | 观察：Expanded 会被撑破吗？黄黑溢出？还是被截断？加 `maxLines` + `overflow` 后呢？ |

**实现要点**：
- 每栏内部放一个 `Container(color: 不同颜色)` 作为视觉分块
- 每个 Container 里放一行数字 Text，让宽度对比直观
- Tab 顶部显示当前 flex 组合的文字标注
- 情况③建议做 **两组对比**：一组不加 `maxLines`（让它溢出），一组加了（让它截断或省略）

#### Step 2.2 截图要点（共 4 张）

| 截图文件 | 内容 |
|----------|------|
| `shots/自主实践2-Expanded-01-flex-1-2-1.png` | 1:2:1 比例，显示 flex 文字 |
| `shots/自主实践2-Expanded-02-flex-2-1-1.png` | 2:1:1 比例 |
| `shots/自主实践2-Expanded-03-超长-溢出.png` | 超长内容没处理，出现溢出或黄黑条纹 |
| `shots/自主实践2-Expanded-04-超长-截断.png` | 加了 maxLines+overflow 后正常截断 |

#### Step 2.3 提交

```bash
git add lib/demos/expanded_demo.dart lib/main.dart shots/自主实践2-Expanded-*.png
git commit -m "feat: expanded ratio experiments - 1:2:1, 2:1:1, long-content overflow/cutoff"
```

---

## 📝 自主实践 3：层叠角标（Stack + Positioned）

**课件原文**：「Stack 层叠角标 — 头像在线点 + 消息数字角标」
**指南原文**：「层叠角标：头像徽标 + 图片浮层文字两个场景」

### 要做的（两个独立场景）

#### Step 3.1 场景一：头像在线状态点（profile_card 已有，单独做一个 demo 展示）

```dart
Stack(
  children: [
    CircleAvatar(radius: 48, child: Text('姚')),
    Positioned(
      right: 2, bottom: 2,
      child: Container(
        width: 16, height: 16,
        decoration: BoxDecoration(
          color: Colors.green, shape: BoxShape.circle,
          border: Border.all(color: Colors.white, width: 2.5),
        ),
      ),
    ),
  ],
)
```

**截图**：`shots/自主实践3-层叠-01-在线状态点.png`

#### Step 3.2 场景二：图片右上角红色消息数字角标（新写）

一个 `Image.network` 或本地 `Image.asset` 作为底图，右上角 `Stack+Positioned` 放红色圆形背景 + 白色数字（如 "99+"）。

**实现要点**：
- 底图最好用 `AspectRatio(aspectRatio: 4/3, child: Image.asset('xxx', fit: BoxFit.cover))` 保证有个稳定的框
- Positioned 参数：`right: 8, top: 8`
- 角标 Container：`width: 24, height: 24, decoration: BoxDecoration(color: Colors.red, shape: BoxShape.circle)`
- 文字 `Text('99+', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold))` 居中在 Container 里

**翻车警告**：Stack 的非 Positioned 子（底图）参与 Stack 尺寸计算，Positioned 子不参与——如果底图没约束（比如直接 Image.network 无外层），Stack 会撑满屏幕。用 SizedBox 或 AspectRatio 给 Stack 一个固定宽高。

**截图**：`shots/自主实践3-层叠-02-消息数字角标.png`

#### Step 3.3 可选加：浮层文字（指南里提到的第三个"图片浮层文字"）

图片底部半透明黑色浮条 + 白色标题文字（抖音那种效果）：

```dart
Stack(
  children: [
    Image.asset('xxx', fit: BoxFit.cover),
    Positioned(
      left: 0, right: 0, bottom: 0,
      child: Container(
        padding: EdgeInsets.all(12),
        color: Colors.black54,
        child: Text('浮层标题文字', style: TextStyle(color: Colors.white)),
      ),
    ),
  ],
)
```

**截图**：`shots/自主实践3-层叠-03-图片浮层文字.png`（可选加）

#### Step 3.4 提交

```bash
git add lib/demos/stack_badge_demo.dart lib/main.dart shots/自主实践3-层叠-*.png
git commit -m "feat: stack badges - avatar online dot + image message badge"
```

---

## 📝 自主实践 4：容器美化（圆角 / 边框 / 渐变 / 阴影四件套）

**课件原文**：「容器美化 — 圆角/边框/渐变/阴影四件套」
**指南原文**：「容器美化：卡片（圆角/阴影/留白）至少两处」

### 要做的（至少两处独立美化场景）

#### Step 4.1 场景一：圆角 + 阴影 + 留白（卡片套路，profile_card 已用）

把 profile_card 的卡片 Container 单独抽出来，在 demo 页做一个展示 + 参数可调的面板（拖动滑块看 borderRadius 和 shadow 变化）。

#### Step 4.2 场景二：边框 + 渐变（新写）

做一个带渐变色背景 + 圆角 + 边框的按钮或卡片。

**实现要点**：
- `BoxDecoration.gradient` 用 `LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Colors.indigo, Colors.purple])`
- `BoxDecoration.border` 用 `Border.all(color: Colors.orangeAccent, width: 2.0)`
- 圆角 `BorderRadius.circular(16)`
- 阴影 `[BoxShadow(color: Colors.purple.withOpacity(0.3), blurRadius: 12, offset: Offset(0,4))]`

#### Step 4.3 场景三（可选加分）：ClipRRect / ClipOval / ClipPath 剪裁对比

同一个图片分别用三种剪裁方式显示一排，对比效果。

#### Step 4.4 截图要点

| 截图文件 | 内容 |
|----------|------|
| `shots/自主实践4-美化-01-圆角阴影留白.png` | profile_card 的卡片，配参数标注 |
| `shots/自主实践4-美化-02-渐变边框.png` | 渐变+边框+圆角按钮/卡片 |
| `shots/自主实践4-美化-03-剪裁对比.png` | ClipRRect/ClipOval/ClipPath 三种剪裁对比（可选） |

#### Step 4.5 提交

```bash
git add lib/demos/container_beauty_demo.dart lib/main.dart shots/自主实践4-美化-*.png
git commit -m "feat: container decoration - card borderRadius/shadow, gradient+border"
```

---

## 📝 AI 使用标注（自主实践 5）

在本文件末尾维护一张表，每个任务每次用 AI 生成/调试的地方都登记一行。**真实即可**，不回避用 AI，但要说明 AI 给了什么、你做了什么验证、最终改了什么。

---

## 🔬 独立研究任务（选做，手工编程为主）

### 任务 A：约束传递实验

**复现「撑不满」**：
```dart
// 父给的是松约束 → 子只报内容尺寸 → 撑不满屏宽
Center(child: Container(color: Colors.red, child: Text('撑不满')))
// 验证：给 Container 加 width: double.infinity 或 Expanded 就能撑满
```
截图：Inspector 读 Container 的 constraints（minWidth 和 maxWidth 都应是有限值但 max 没被用到）。

**复现「溢出」**：
```dart
Column(children: [
  Container(height: 300),        // 硬编码 300
  Text('超长文本 ' * 500),         // 会溢出
  Container(height: 300),
])
```
截图：黄黑条纹 + Inspector 看 RenderFlex 的 overflow 原因。

### 任务 B：FittedBox 缩放策略对比

同一个 Text（如 "Flutter 实战"）放在一个固定 100×30 的小框里，分别套三种 FittedBox：
- `fit: BoxFit.contain`（整体缩小保完整）
- `fit: BoxFit.fill`（拉伸填满可能变形）
- `fit: BoxFit.scaleDown`（如果内容本来放得下就不变，放不下才缩——最温柔）

截图：三栏并排对比，文字标注当前 fit 值。

### 任务 C：自定义剪裁形状

用 `ClipPath` + 自定义 `CustomClipper<Path>` 剪一个异形卡片头图——比如波浪形底部、斜切角、圆弧凹口等。

---

## 🛠️ 扩展练习：修复演示站 EX1~EX5（选做，不计分，强烈推荐）

**仓库**：`git clone https://github.com/thiswind/flutter-book-demos.git`

| 案例 | 直达 | 症状 | 病根提示 |
|------|------|------|----------|
| EX1 热区彩蛋 | `?d=EX1` | 点图标只弹"!"没粒子，金币没了 | 缺粒子列表与动画；加随机奖励图标 |
| EX2 迷你记账本 | `?d=EX2` | "+"按钮没反应，不能记账 | 按钮没挂 onPressed；TextField/标签选中态/列表新增整体缺失 |
| EX3 打卡日历 | `?d=EX3` | 宽屏格子拉超宽变形 | 格子宽用全屏宽算；改成固定宽 + runSpacing 或 ConstrainedBox 限宽 |
| EX4 抽奖转盘 | `?d=EX4` | 看不出转；六颗星叠一起；结果跟盘面不对 | 渐变对称视觉无变化（要扇区换色+文字随盘转）；星星坐标写死；结果应从最终角度反推扇区 |
| EX5 朋友圈卡片 | `?d=EX5` | 右上角"赞/评论"菜单按钮点了没反应 | 只是 Icon 没挂点击；补 onTap 弹出菜单 |

**修复流程**（流程比结果重要）：
1. 先复现 → 逐个体验症状，截图留档（修前）
2. 定位 → 读代码，用一句话写"它为什么不动/变形"
3. AI 辅助修复 → 按格式提问：完整代码片段 + 症状 + 你的判断
4. 验证 → 修后逐个复测，截图留档（修后）
5. 提交 → 每案例至少一次 commit，信息写清病根

---

## 📋 提交前总检查清单

### 案例复现（已完成）
- [x] profile_card 工程可运行，与设计稿一致
- [x] 无 RenderFlex 溢出告警
- [x] 能口头解释统计条为什么用 Expanded
- [x] 三步各一次 git 提交

### 自主实践 4 项
- [ ] ①对齐任务卡：Row 六种 mainAxisAlignment 各一张截图 + Column 六种各一张
- [ ] ②弹性分配：1:2:1 / 2:1:1 / 超长溢出 / 超长截断 共 4 张截图
- [ ] ③层叠角标：在线状态点 + 消息数字角标（+可选浮层文字）
- [ ] ④容器美化：卡片圆角阴影 + 渐变边框 至少两处
- [ ] ⑤AI 使用标注：本文件末尾的记录表已填

### 仓库
- [ ] 独立仓库 lecture6，包含全部 4 项自主实践（在 lib/demos/）
- [ ] git 提交总数 ≥ 3（现在 7 次，还能加 4 次自主实践各一次 → 11 次）
- [ ] README 齐全

### 进度报告 + 雨课堂
- [ ] 进度报告按十节模板填写（已写案例复现部分，自主实践继续追加）
- [ ] 雨课堂文案已把截图/参数标注/AI 使用记录整合好
- [ ] 仓库地址已推送到远端

### 选做（加分）
- [ ] 独立研究任务 A/B/C 至少一项
- [ ] 扩展练习 EX1~EX5 至少修复 2 个

---

## 📝 AI 使用记录表（自主实践）

| # | 任务 | 用 AI 做了什么 | 我做了什么验证 | 改了哪几行 |
|---|------|---------------|---------------|-----------|
| 1 | 对齐任务卡 | 生成 Row 六种对齐演示骨架 | flutter analyze + 截图看对齐效果 | 见 demos/alignment_demo.dart |
| 2 | Expanded 实验 | 生成 TabBar + 三种 flex 组合 | 截图对比宽度比例；故意写超长内容看溢出 | 见 demos/expanded_demo.dart |
| 3 | Stack 角标 | 生成 Positioned + Container 角标代码 | profile_card 已有在线点；新写的数字角标 flutter run 验证 | 见 demos/stack_badge_demo.dart |
| 4 | 容器美化 | 生成 LinearGradient + Border + BoxDecoration | flutter analyze 无 color+decoration 冲突 | 见 demos/container_beauty_demo.dart |

---

## 🧠 本课核心知识点速查（做题前复习）

| 需求 | 写法 |
|------|------|
| 主/交叉轴对齐 | `mainAxisAlignment` / `crossAxisAlignment`（各有 6 个枚举：start/center/end/spaceBetween/spaceAround/spaceEvenly） |
| 弹性占位 | `Expanded(flex: 2, child: ...)` 或 `Flexible(fit: FlexFit.loose)` |
| 流式排列 | `Wrap(spacing: 8, runSpacing: 8, children: [...])` |
| 层叠定位 | `Stack(children: [base, Positioned(right: 0, bottom: 0, child: badge)])` |
| 留白 | `Padding(padding: EdgeInsets.all(12))` |
| 卡片装饰 | `BoxDecoration(color: borderRadius: boxShadow: border: gradient:)` |
| 剪裁 | `ClipRRect` / `ClipOval` / `ClipPath` |
| 缩放兜底 | `FittedBox(fit: BoxFit.scaleDown)` |
| 约束三句话 | 父给约束 · 子报尺寸 · Expanded 强制分配 |
| "撑不满"救法 | `Expanded` 或 `width: double.infinity` |
| "溢出"救法 | `LayoutBuilder + SingleChildScrollView` 或 `ListView` 或 `maxLines + overflow` |
| 警告避坑 | Container 同时设 color 与 decoration → 编译报错（color 放进 decoration） |
| 警告避坑 | Stack 的 Positioned 子不参与尺寸计算，非 Positioned 子参与 |
| 警告避坑 | 嵌套 Container 三层以上 → 该抽组件了 |
