// ═══════════════════════════════════════════════════════════════
// Week 2 - Day 7: 布局系统
// ═══════════════════════════════════════════════════════════════
//
// Flutter 布局系统用于组织和排列 Widget
// 主要布局 Widget: Row, Column, ListView, Stack
//
// ═══════════════════════════════════════════════════════════════

import 'package:flutter/material.dart';

// ─────────────────────────────────────────────────────────
// 1. Row - 水平布局
// ─────────────────────────────────────────────────────────

class RowLayoutDemo extends StatelessWidget {
  const RowLayoutDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Row 布局')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Row 水平布局',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            // 基本 Row
            const Text('基本 Row:'),
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Row(
                children: [
                  Icon(Icons.star, color: Colors.amber, size: 40),
                  Icon(Icons.star, color: Colors.amber, size: 40),
                  Icon(Icons.star, color: Colors.amber, size: 40),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // MainAxisAlignment 演示
            const Text('MainAxisAlignment.start:'),
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: _buildBoxes(),
              ),
            ),
            const SizedBox(height: 10),

            const Text('MainAxisAlignment.center:'),
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: _buildBoxes(),
              ),
            ),
            const SizedBox(height: 10),

            const Text('MainAxisAlignment.end:'),
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: _buildBoxes(),
              ),
            ),
            const SizedBox(height: 10),

            const Text('MainAxisAlignment.spaceEvenly:'),
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: _buildBoxes(),
              ),
            ),
            const SizedBox(height: 10),

            const Text('MainAxisAlignment.spaceBetween:'),
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: _buildBoxes(),
              ),
            ),
            const SizedBox(height: 20),

            // CrossAxisAlignment 演示
            const Text('CrossAxisAlignment.start:'),
            Container(
              height: 100,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: _buildBoxes(),
              ),
            ),
            const SizedBox(height: 10),

            const Text('CrossAxisAlignment.center:'),
            Container(
              height: 100,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: _buildBoxes(),
              ),
            ),
            const SizedBox(height: 10),

            const Text('CrossAxisAlignment.end:'),
            Container(
              height: 100,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: _buildBoxes(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildBoxes() {
    return [
      Container(width: 50, height: 50, color: Colors.red),
      Container(width: 50, height: 70, color: Colors.green),
      Container(width: 50, height: 50, color: Colors.blue),
    ];
  }
}

// ─────────────────────────────────────────────────────────
// 2. Column - 垂直布局
// ─────────────────────────────────────────────────────────

class ColumnLayoutDemo extends StatelessWidget {
  const ColumnLayoutDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Column 布局')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Column 垂直布局',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            // 基本 Column
            const Text('基本 Column:'),
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Column(
                children: [
                  ListTile(title: Text('Item 1'), leading: Icon(Icons.star)),
                  ListTile(title: Text('Item 2'), leading: Icon(Icons.star)),
                  ListTile(title: Text('Item 3'), leading: Icon(Icons.star)),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // MainAxisAlignment 演示
            const Text('MainAxisAlignment.spaceEvenly:'),
            Container(
              height: 200,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: _buildBoxes(),
              ),
            ),
            const SizedBox(height: 20),

            // Expanded 演示
            const Text('Expanded 填充剩余空间:'),
            Container(
              height: 200,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                children: [
                  Container(height: 50, color: Colors.red, child: const Center(child: Text('固定高度 50'))),
                  Expanded(
                    child: Container(color: Colors.green, child: const Center(child: Text('Expanded 填充剩余'))),
                  ),
                  Container(height: 50, color: Colors.blue, child: const Center(child: Text('固定高度 50'))),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildBoxes() {
    return [
      Container(width: 100, height: 40, color: Colors.red, child: const Center(child: Text('Box 1'))),
      Container(width: 100, height: 40, color: Colors.green, child: const Center(child: Text('Box 2'))),
      Container(width: 100, height: 40, color: Colors.blue, child: const Center(child: Text('Box 3'))),
    ];
  }
}

// ─────────────────────────────────────────────────────────
// 3. ListView - 列表布局
// ─────────────────────────────────────────────────────────

class ListViewDemo extends StatelessWidget {
  const ListViewDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ListView 布局')),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'ListView 列表布局',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ),

          // 基本 ListView
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text('基本 ListView:'),
          ),
          SizedBox(
            height: 150,
            child: ListView(
              children: [
                ListTile(title: const Text('Item 1'), leading: const Icon(Icons.star)),
                ListTile(title: const Text('Item 2'), leading: const Icon(Icons.star)),
                ListTile(title: const Text('Item 3'), leading: const Icon(Icons.star)),
                ListTile(title: const Text('Item 4'), leading: const Icon(Icons.star)),
                ListTile(title: const Text('Item 5'), leading: const Icon(Icons.star)),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // ListView.builder
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text('ListView.builder (动态生成):'),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: 20,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text('Item $index'),
                  leading: CircleAvatar(
                    child: Text('${index + 1}'),
                  ),
                  trailing: const Icon(Icons.arrow_forward),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────
// 4. Stack - 层叠布局
// ─────────────────────────────────────────────────────────

class StackLayoutDemo extends StatelessWidget {
  const StackLayoutDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Stack 布局')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Stack 层叠布局',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            // 基本 Stack
            const Text('基本 Stack:'),
            Container(
              height: 200,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Stack(
                children: [
                  Container(color: Colors.red.shade100),
                  Positioned(
                    top: 20,
                    left: 20,
                    child: Container(
                      width: 100,
                      height: 100,
                      color: Colors.red,
                      child: const Center(child: Text('Position 1')),
                    ),
                  ),
                  Positioned(
                    top: 50,
                    left: 50,
                    child: Container(
                      width: 100,
                      height: 100,
                      color: Colors.green,
                      child: const Center(child: Text('Position 2')),
                    ),
                  ),
                  Positioned(
                    top: 80,
                    left: 80,
                    child: Container(
                      width: 100,
                      height: 100,
                      color: Colors.blue,
                      child: const Center(child: Text('Position 3')),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // 实际应用: 徽章
            const Text('实际应用: 带徽章的图标'),
            Stack(
              clipBehavior: Clip.none,
              children: [
                const Icon(Icons.notifications, size: 50, color: Colors.blue),
                Positioned(
                  right: -5,
                  top: -5,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    child: const Text(
                      '3',
                      style: TextStyle(color: Colors.white, fontSize: 12),
                    ),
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
// 5. Flex & Expanded - 弹性布局
// ─────────────────────────────────────────────────────────

class FlexLayoutDemo extends StatelessWidget {
  const FlexLayoutDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Flex 布局')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Flex & Expanded 弹性布局',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            // Expanded 比例分配
            const Text('Expanded 比例分配:'),
            Container(
              height: 100,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Expanded(
                    flex: 1,
                    child: Container(color: Colors.red, child: const Center(child: Text('1'))),
                  ),
                  Expanded(
                    flex: 2,
                    child: Container(color: Colors.green, child: const Center(child: Text('2'))),
                  ),
                  Expanded(
                    flex: 3,
                    child: Container(color: Colors.blue, child: const Center(child: Text('3'))),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Flexible 比例分配
            const Text('Flexible 比例分配 (不会超出):'),
            Container(
              height: 100,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Flexible(
                    flex: 1,
                    child: Container(
                      color: Colors.red,
                      child: const Center(child: Text('Flexible 1')),
                    ),
                  ),
                  Flexible(
                    flex: 2,
                    child: Container(
                      color: Colors.green,
                      child: const Center(child: Text('Flexible 2')),
                    ),
                  ),
                  Flexible(
                    flex: 1,
                    child: Container(
                      color: Colors.blue,
                      child: const Center(child: Text('Flexible 3')),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // 实际应用: 卡片布局
            const Text('实际应用: 卡片布局'),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    // 头像
                    const CircleAvatar(
                      radius: 30,
                      child: Icon(Icons.person, size: 30),
                    ),
                    const SizedBox(width: 16),
                    // 信息
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '用户名',
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          Text('user@example.com'),
                        ],
                      ),
                    ),
                    // 操作按钮
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.more_vert),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────
// 6. 综合布局示例
// ─────────────────────────────────────────────────────────

class LayoutsDemoPage extends StatelessWidget {
  const LayoutsDemoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('布局系统')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Flutter 布局系统',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),

          // Row 布局
          _buildDemoCard(
            context,
            title: 'Row 水平布局',
            subtitle: '水平排列子组件',
            icon: Icons.swap_horiz,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const RowLayoutDemo()),
            ),
          ),

          // Column 布局
          _buildDemoCard(
            context,
            title: 'Column 垂直布局',
            subtitle: '垂直排列子组件',
            icon: Icons.swap_vert,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ColumnLayoutDemo()),
            ),
          ),

          // ListView 布局
          _buildDemoCard(
            context,
            title: 'ListView 列表布局',
            subtitle: '可滚动列表',
            icon: Icons.list,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ListViewDemo()),
            ),
          ),

          // Stack 布局
          _buildDemoCard(
            context,
            title: 'Stack 层叠布局',
            subtitle: '层叠排列子组件',
            icon: Icons.layers,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const StackLayoutDemo()),
            ),
          ),

          // Flex 布局
          _buildDemoCard(
            context,
            title: 'Flex 弹性布局',
            subtitle: '按比例分配空间',
            icon: Icons.view_column,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const FlexLayoutDemo()),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDemoCard(
      BuildContext context, {
        required String title,
        required String subtitle,
        required IconData icon,
        required VoidCallback onTap,
      }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icon, size: 40, color: Colors.blue),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward),
        onTap: onTap,
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────
// 练习
// ─────────────────────────────────────────────────────────
// 1. 使用 Row 和 Column 创建一个用户信息卡片:
//    - 左边: 头像
//    - 右边: 名字、邮箱、电话
//
// 2. 使用 ListView.builder 创建一个联系人列表:
//    - 显示头像、名字、电话
//    - 点击显示详情
//
// 3. 使用 Stack 创建一个带徽章的通知图标:
//    - 底层: 通知图标
//    - 上层: 红色圆点或数字

void main() {
  runApp(const MaterialApp(
    home: LayoutsDemoPage(),
  ));
}
