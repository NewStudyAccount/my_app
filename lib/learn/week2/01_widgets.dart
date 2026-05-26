// ═══════════════════════════════════════════════════════════════
// Week 2 - Day 6: Widget 基础
// ═══════════════════════════════════════════════════════════════
//
// Flutter 中一切皆 Widget
// Widget 是 Flutter UI 的基本构建块
//
// ═══════════════════════════════════════════════════════════════

import 'package:flutter/material.dart';

// ─────────────────────────────────────────────────────────
// 1. StatelessWidget - 无状态 Widget
// ─────────────────────────────────────────────────────────
// 特点:
// - 没有状态 (不可变)
// - 创建后不能改变
// - 适用于静态 UI

class MyStatelessWidget extends StatelessWidget {
  final String title;
  final String subtitle;

  // const 构造函数 (推荐)
  const MyStatelessWidget({
    super.key,
    required this.title,
    this.subtitle = '默认副标题',
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────
// 2. StatefulWidget - 有状态 Widget
// ─────────────────────────────────────────────────────────
// 特点:
// - 有状态 (可变)
// - 可以动态更新
// - 适用于交互式 UI

class MyStatefulWidget extends StatefulWidget {
  final String title;

  const MyStatefulWidget({
    super.key,
    required this.title,
  });

  @override
  State<MyStatefulWidget> createState() => _MyStatefulWidgetState();
}

class _MyStatefulWidgetState extends State<MyStatefulWidget> {
  // 状态变量
  int _count = 0;
  bool _isFavorite = false;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 标题
            Text(
              widget.title,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),

            // 计数器
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '计数: $_count',
                  style: const TextStyle(fontSize: 18),
                ),
                Row(
                  children: [
                    // 减少按钮
                    IconButton(
                      onPressed: () {
                        setState(() {
                          if (_count > 0) _count--;
                        });
                      },
                      icon: const Icon(Icons.remove),
                    ),
                    // 增加按钮
                    IconButton(
                      onPressed: () {
                        setState(() {
                          _count++;
                        });
                      },
                      icon: const Icon(Icons.add),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 16),

            // 收藏按钮
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  '收藏:',
                  style: TextStyle(fontSize: 18),
                ),
                IconButton(
                  onPressed: () {
                    setState(() {
                      _isFavorite = !_isFavorite;
                    });
                  },
                  icon: Icon(
                    _isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: _isFavorite ? Colors.red : Colors.grey,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────
// 3. Widget 生命周期
// ─────────────────────────────────────────────────────────

class LifecycleWidget extends StatefulWidget {
  const LifecycleWidget({super.key});

  @override
  State<LifecycleWidget> createState() => _LifecycleWidgetState();
}

class _LifecycleWidgetState extends State<LifecycleWidget> {
  int _buildCount = 0;

  @override
  void initState() {
    super.initState();
    print('initState: Widget 初始化');
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    print('didChangeDependencies: 依赖改变');
  }

  @override
  Widget build(BuildContext context) {
    _buildCount++;
    print('build: Widget 构建 (第 $_buildCount 次)');

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text(
              '生命周期演示',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text('构建次数: $_buildCount'),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  // 触发重建
                });
              },
              child: const Text('触发重建'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void didUpdateWidget(covariant LifecycleWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    print('didUpdateWidget: Widget 更新');
  }

  @override
  void dispose() {
    print('dispose: Widget 销毁');
    super.dispose();
  }
}

// ─────────────────────────────────────────────────────────
// 4. 常用基础 Widget
// ─────────────────────────────────────────────────────────

class BasicWidgetsDemo extends StatelessWidget {
  const BasicWidgetsDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('基础 Widget 演示'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Text Widget
          const Text(
            'Text Widget',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const Text(
            '这是普通文本',
            style: TextStyle(fontSize: 16),
          ),
          Text(
            '这是带样式的文本',
            style: TextStyle(
              fontSize: 18,
              color: Colors.blue,
              fontWeight: FontWeight.w600,
              fontStyle: FontStyle.italic,
            ),
          ),
          const SizedBox(height: 20),

          // Icon Widget
          const Text(
            'Icon Widget',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Icon(Icons.home, size: 40, color: Colors.blue),
              Icon(Icons.star, size: 40, color: Colors.amber),
              Icon(Icons.favorite, size: 40, color: Colors.red),
              Icon(Icons.settings, size: 40, color: Colors.grey),
            ],
          ),
          const SizedBox(height: 20),

          // Container Widget
          const Text(
            'Container Widget',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          Container(
            width: double.infinity,
            height: 100,
            decoration: BoxDecoration(
              color: Colors.blue.shade100,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.blue, width: 2),
            ),
            child: const Center(
              child: Text(
                'Container',
                style: TextStyle(fontSize: 20),
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Image Widget
          const Text(
            'Image Widget',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          // 网络图片
          Image.network(
            'https://picsum.photos/300/200',
            height: 200,
            width: double.infinity,
            fit: BoxFit.cover,
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) return child;
              return const Center(child: CircularProgressIndicator());
            },
            errorBuilder: (context, error, stackTrace) {
              return const Center(child: Text('图片加载失败'));
            },
          ),
          const SizedBox(height: 20),

          // Button Widgets
          const Text(
            'Button Widgets',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ElevatedButton(
                onPressed: () {},
                child: const Text('ElevatedButton'),
              ),
              OutlinedButton(
                onPressed: () {},
                child: const Text('OutlinedButton'),
              ),
              TextButton(
                onPressed: () {},
                child: const Text('TextButton'),
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.add),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────
// 5. 演示页面
// ─────────────────────────────────────────────────────────

class WidgetsDemoPage extends StatelessWidget {
  const WidgetsDemoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Widget 基础'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // StatelessWidget 演示
          const Text(
            'StatelessWidget 演示',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const MyStatelessWidget(
            title: '无状态组件',
            subtitle: '这是一个 StatelessWidget',
          ),
          const SizedBox(height: 20),

          // StatefulWidget 演示
          const Text(
            'StatefulWidget 演示',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const MyStatefulWidget(title: '有状态组件'),
          const SizedBox(height: 20),

          // 生命周期演示
          const Text(
            '生命周期演示',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const LifecycleWidget(),
          const SizedBox(height: 20),

          // 跳转到基础 Widget 演示
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const BasicWidgetsDemo(),
                ),
              );
            },
            child: const Text('查看基础 Widget 演示'),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────
// 练习
// ─────────────────────────────────────────────────────────
// 1. 创建一个 StatelessWidget，显示用户头像和名字
//
// 2. 创建一个 StatefulWidget，实现一个简单的开关:
//    - 显示开/关状态
//    - 点击切换状态
//    - 改变背景颜色
//
// 3. 创建一个 StatefulWidget，实现一个评分组件:
//    - 显示 5 个星星
//    - 点击星星设置评分
//    - 显示当前评分

void main() {
  runApp(const MaterialApp(
    home: WidgetsDemoPage(),
  ));
}
