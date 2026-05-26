import 'package:flutter/material.dart';
import 'day1_basics/01_variables.dart' as day1;
import 'day1_basics/02_null_safety.dart' as day1_null;
import 'day1_basics/03_strings.dart' as day1_str;

void main() {
  runApp(const LearnApp());
}

class LearnApp extends StatelessWidget {
  const LearnApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter 学习项目',
      theme: ThemeData(
        colorSchemeSeed: Colors.blue,
        useMaterial3: true,
      ),
      home: const LearnHomePage(),
    );
  }
}

class LearnHomePage extends StatelessWidget {
  const LearnHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter 学习之旅'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSection(
            context,
            title: 'Day 1: 基础类型 & 变量',
            items: [
              _LessonItem(
                title: '01_variables.dart',
                subtitle: '变量声明与类型推断',
                onTap: () => _runExample(day1.main),
              ),
              _LessonItem(
                title: '02_null_safety.dart',
                subtitle: '可空类型与空安全',
                onTap: () => _runExample(day1_null.main),
              ),
              _LessonItem(
                title: '03_strings.dart',
                subtitle: '字符串操作',
                onTap: () => _runExample(day1_str.main),
              ),
            ],
          ),
          // Day 2-5 将在后续添加
        ],
      ),
    );
  }

  Widget _buildSection(
    BuildContext context, {
    required String title,
    required List<Widget> items,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            ...items,
          ],
        ),
      ),
    );
  }

  void _runExample(Function main) {
    // 注意: 这些示例是独立的 Dart 程序
    // 实际运行请使用: dart run lib/learn/day1_basics/01_variables.dart
    print('请在终端运行: dart run lib/learn/day1_basics/文件名.dart');
  }
}

class _LessonItem extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _LessonItem({
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.play_arrow),
      onTap: onTap,
    );
  }
}
