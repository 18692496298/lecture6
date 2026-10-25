import 'package:flutter/material.dart';

void main() {
  runApp(const ProfileCardApp());
}

class ProfileCardApp extends StatelessWidget {
  const ProfileCardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '个人名片',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const ProfileCardPage(),
    );
  }
}

/// 个人名片页：头像区 + 姓名签名 + 统计条 + 标签云
class ProfileCardPage extends StatelessWidget {
  const ProfileCardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('个人名片')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // 头像区
            const CircleAvatar(
              radius: 48,
              child: Text('姚', style: TextStyle(fontSize: 36)),
            ),
            const SizedBox(height: 16),

            // 姓名与签名（两行 Text，居中）
            const Text(
              '姚文婷',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            const Text(
              '移动应用开发学习者 · Flutter 在路上',
              style: TextStyle(fontSize: 14, color: Colors.black54),
            ),
            const SizedBox(height: 24),

            // 统计条：三个 Expanded 数字块，主轴三等分
            const Row(
              children: [
                Expanded(child: _StatItem(value: '128', label: '帖子')),
                Expanded(child: _StatItem(value: '256', label: '关注')),
                Expanded(child: _StatItem(value: '1024', label: '粉丝')),
              ],
            ),
            const SizedBox(height: 24),

            // 标签云：Wrap 流式排列
            Wrap(
              spacing: 8,
              runSpacing: 8,
              alignment: WrapAlignment.center,
              children: const [
                Text('摄影'),
                Text('读书'),
                Text('Flutter'),
                Text('旅行'),
                Text('美食'),
                Text('音乐'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// 统计条里的一个数字块：上数字、下标签
class _StatItem extends StatelessWidget {
  const _StatItem({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: Colors.black54),
        ),
      ],
    );
  }
}
