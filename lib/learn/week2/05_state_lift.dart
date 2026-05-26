// ═══════════════════════════════════════════════════════════════
// Week 2 - Day 9: 状态提升 (Lifting State Up)
// ═══════════════════════════════════════════════════════════════
//
// 状态提升是将状态从子组件移动到父组件的设计模式
// 用于多个组件需要共享同一状态的场景
//
// ═══════════════════════════════════════════════════════════════

import 'package:flutter/material.dart';

// ─────────────────────────────────────────────────────────
// 1. 基本状态提升示例
// ─────────────────────────────────────────────────────────

// 父组件管理状态
class ParentWidget extends StatefulWidget {
  const ParentWidget({super.key});

  @override
  State<ParentWidget> createState() => _ParentWidgetState();
}

class _ParentWidgetState extends State<ParentWidget> {
  // 状态在父组件中管理
  bool _isActive = false;

  // 状态更新方法
  void _handleToggle(bool value) {
    setState(() {
      _isActive = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '状态提升示例',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            // 子组件接收状态和回调
            ChildWidget(
              isActive: _isActive,
              onToggle: _handleToggle,
            ),
            const SizedBox(height: 16),

            // 显示当前状态
            Text(
              '当前状态: ${_isActive ? "激活" : "未激活"}',
              style: TextStyle(
                fontSize: 16,
                color: _isActive ? Colors.green : Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// 子组件接收状态和回调
class ChildWidget extends StatelessWidget {
  final bool isActive;
  final Function(bool) onToggle;

  const ChildWidget({
    super.key,
    required this.isActive,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text('开关状态:'),
        Switch(
          value: isActive,
          onChanged: onToggle,
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────
// 2. 多个子组件共享状态
// ─────────────────────────────────────────────────────────

class SharedStateDemo extends StatefulWidget {
  const SharedStateDemo({super.key});

  @override
  State<SharedStateDemo> createState() => _SharedStateDemoState();
}

class _SharedStateDemoState extends State<SharedStateDemo> {
  // 共享状态
  double _temperature = 20.0;
  String _unit = 'Celsius';

  // 状态更新方法
  void _updateTemperature(double value) {
    setState(() {
      _temperature = value;
    });
  }

  void _updateUnit(String unit) {
    setState(() {
      _unit = unit;
    });
  }

  // 计算显示温度
  double get _displayTemperature {
    if (_unit == 'Fahrenheit') {
      return _temperature * 9 / 5 + 32;
    }
    return _temperature;
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '温度转换器',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            // 温度显示
            TemperatureDisplay(
              temperature: _displayTemperature,
              unit: _unit,
            ),
            const SizedBox(height: 16),

            // 温度滑块
            TemperatureSlider(
              temperature: _temperature,
              onChanged: _updateTemperature,
            ),
            const SizedBox(height: 16),

            // 单位切换
            UnitSelector(
              unit: _unit,
              onChanged: _updateUnit,
            ),
          ],
        ),
      ),
    );
  }
}

// 温度显示组件
class TemperatureDisplay extends StatelessWidget {
  final double temperature;
  final String unit;

  const TemperatureDisplay({
    super.key,
    required this.temperature,
    required this.unit,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Text(
            '${temperature.toStringAsFixed(1)}°',
            style: const TextStyle(
              fontSize: 48,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            unit,
            style: const TextStyle(fontSize: 16, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}

// 温度滑块组件
class TemperatureSlider extends StatelessWidget {
  final double temperature;
  final Function(double) onChanged;

  const TemperatureSlider({
    super.key,
    required this.temperature,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('温度:'),
        Slider(
          value: temperature,
          min: -20,
          max: 50,
          divisions: 70,
          label: '${temperature.toStringAsFixed(1)}°C',
          onChanged: onChanged,
        ),
      ],
    );
  }
}

// 单位选择组件
class UnitSelector extends StatelessWidget {
  final String unit;
  final Function(String) onChanged;

  const UnitSelector({
    super.key,
    required this.unit,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text('单位:'),
        const SizedBox(width: 16),
        ChoiceChip(
          label: const Text('摄氏度'),
          selected: unit == 'Celsius',
          onSelected: (selected) {
            if (selected) onChanged('Celsius');
          },
        ),
        const SizedBox(width: 8),
        ChoiceChip(
          label: const Text('华氏度'),
          selected: unit == 'Fahrenheit',
          onSelected: (selected) {
            if (selected) onChanged('Fahrenheit');
          },
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────
// 3. 购物车状态提升
// ─────────────────────────────────────────────────────────

class ShoppingCartDemo extends StatefulWidget {
  const ShoppingCartDemo({super.key});

  @override
  State<ShoppingCartDemo> createState() => _ShoppingCartDemoState();
}

class _ShoppingCartDemoState extends State<ShoppingCartDemo> {
  // 购物车状态
  final List<CartItem> _items = [];

  // 添加商品
  void _addItem(String name, double price) {
    setState(() {
      _items.add(CartItem(name: name, price: price));
    });
  }

  // 删除商品
  void _removeItem(int index) {
    setState(() {
      _items.removeAt(index);
    });
  }

  // 计算总价
  double get _totalPrice {
    return _items.fold(0, (sum, item) => sum + item.price);
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '购物车',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            // 商品列表
            ProductList(onAdd: _addItem),
            const SizedBox(height: 16),

            // 购物车
            CartView(
              items: _items,
              totalPrice: _totalPrice,
              onRemove: _removeItem,
            ),
          ],
        ),
      ),
    );
  }
}

// 商品数据类
class CartItem {
  final String name;
  final double price;

  CartItem({required this.name, required this.price});
}

// 商品列表组件
class ProductList extends StatelessWidget {
  final Function(String, double) onAdd;

  const ProductList({super.key, required this.onAdd});

  @override
  Widget build(BuildContext context) {
    final products = [
      {'name': '苹果', 'price': 5.0},
      {'name': '香蕉', 'price': 3.0},
      {'name': '橙子', 'price': 4.0},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('商品列表:'),
        ...products.map((product) => ListTile(
          title: Text(product['name'] as String),
          subtitle: Text('¥${product['price']}'),
          trailing: ElevatedButton(
            onPressed: () => onAdd(
              product['name'] as String,
              product['price'] as double,
            ),
            child: const Text('添加'),
          ),
        )),
      ],
    );
  }
}

// 购物车视图组件
class CartView extends StatelessWidget {
  final List<CartItem> items;
  final double totalPrice;
  final Function(int) onRemove;

  const CartView({
    super.key,
    required this.items,
    required this.totalPrice,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('购物车:'),
        if (items.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 8),
            child: Text('购物车为空', style: TextStyle(color: Colors.grey)),
          )
        else
          ...items.asMap().entries.map((entry) => ListTile(
            title: Text(entry.value.name),
            subtitle: Text('¥${entry.value.price}'),
            trailing: IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: () => onRemove(entry.key),
            ),
          )),
        const Divider(),
        Text(
          '总价: ¥${totalPrice.toStringAsFixed(2)}',
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────
// 4. 演示页面
// ─────────────────────────────────────────────────────────

class StateLiftDemoPage extends StatelessWidget {
  const StateLiftDemoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('状态提升')),
      body: ListView(
        children: [
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              '状态提升 (Lifting State Up)',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ),

          // 基本状态提升
          const ParentWidget(),

          // 温度转换器
          const SharedStateDemo(),

          // 购物车
          const ShoppingCartDemo(),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────
// 练习
// ─────────────────────────────────────────────────────────
// 1. 创建一个颜色选择器:
//    - 父组件管理当前颜色
//    - 子组件1: 颜色滑块 (R, G, B)
//    - 子组件2: 颜色预览
//
// 2. 创建一个表单验证:
//    - 父组件管理表单状态
//    - 子组件1: 输入字段
//    - 子组件2: 验证结果显示
//
// 3. 创建一个任务管理器:
//    - 父组件管理任务列表
//    - 子组件1: 添加任务
//    - 子组件2: 任务列表
//    - 子组件3: 任务统计

void main() {
  runApp(const MaterialApp(
    home: StateLiftDemoPage(),
  ));
}
