import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Week 2 练习测试', () {
    // ─────────────────────────────────────────────────────────
    // 01_widgets.dart 练习
    // ─────────────────────────────────────────────────────────

    test('练习 1: StatelessWidget 用户信息', () {
      // 测试: 创建一个 StatelessWidget，显示用户头像和名字

      // 取消注释并实现:
      // class UserCard extends StatelessWidget {
      //   final String name;
      //   final String avatarUrl;
      //
      //   const UserCard({required this.name, required this.avatarUrl});
      //
      //   @override
      //   Widget build(BuildContext context) {
      //     return Row(
      //       children: [
      //         CircleAvatar(
      //           backgroundImage: NetworkImage(avatarUrl),
      //         ),
      //         SizedBox(width: 16),
      //         Text(name),
      //       ],
      //     );
      //   }
      // }

      expect(true, isTrue, reason: '请完成练习后取消注释上面的代码');
    });

    test('练习 2: StatefulWidget 开关', () {
      // 测试: 创建一个 StatefulWidget，实现一个简单的开关:
      //       - 显示开/关状态
      //       - 点击切换状态
      //       - 改变背景颜色

      // 取消注释并实现:
      // class ToggleWidget extends StatefulWidget {
      //   @override
      //   _ToggleWidgetState createState() => _ToggleWidgetState();
      // }
      //
      // class _ToggleWidgetState extends State<ToggleWidget> {
      //   bool _isOn = false;
      //
      //   @override
      //   Widget build(BuildContext context) {
      //     return GestureDetector(
      //       onTap: () {
      //         setState(() {
      //           _isOn = !_isOn;
      //         });
      //       },
      //       child: Container(
      //         padding: EdgeInsets.all(16),
      //         color: _isOn ? Colors.green : Colors.grey,
      //         child: Text(_isOn ? 'ON' : 'OFF'),
      //       ),
      //     );
      //   }
      // }

      expect(true, isTrue, reason: '请完成练习后取消注释上面的代码');
    });

    test('练习 3: 评分组件', () {
      // 测试: 创建一个 StatefulWidget，实现一个评分组件:
      //       - 显示 5 个星星
      //       - 点击星星设置评分
      //       - 显示当前评分

      // 取消注释并实现:
      // class RatingWidget extends StatefulWidget {
      //   @override
      //   _RatingWidgetState createState() => _RatingWidgetState();
      // }
      //
      // class _RatingWidgetState extends State<RatingWidget> {
      //   int _rating = 0;
      //
      //   @override
      //   Widget build(BuildContext context) {
      //     return Row(
      //       mainAxisAlignment: MainAxisAlignment.center,
      //       children: List.generate(5, (index) {
      //         return IconButton(
      //           icon: Icon(
      //             index < _rating ? Icons.star : Icons.star_border,
      //             color: Colors.amber,
      //           ),
      //           onPressed: () {
      //             setState(() {
      //               _rating = index + 1;
      //             });
      //           },
      //         );
      //       }),
      //     );
      //   }
      // }

      expect(true, isTrue, reason: '请完成练习后取消注释上面的代码');
    });

    // ─────────────────────────────────────────────────────────
    // 02_layouts.dart 练习
    // ─────────────────────────────────────────────────────────

    test('练习 4: 用户信息卡片布局', () {
      // 测试: 使用 Row 和 Column 创建一个用户信息卡片:
      //       - 左边: 头像
      //       - 右边: 名字、邮箱、电话

      // 取消注释并实现:
      // class UserInfoCard extends StatelessWidget {
      //   final String name;
      //   final String email;
      //   final String phone;
      //
      //   const UserInfoCard({
      //     required this.name,
      //     required this.email,
      //     required this.phone,
      //   });
      //
      //   @override
      //   Widget build(BuildContext context) {
      //     return Card(
      //       child: Padding(
      //         padding: EdgeInsets.all(16),
      //         child: Row(
      //           children: [
      //             CircleAvatar(
      //               radius: 30,
      //               child: Icon(Icons.person, size: 30),
      //             ),
      //             SizedBox(width: 16),
      //             Expanded(
      //               child: Column(
      //                 crossAxisAlignment: CrossAxisAlignment.start,
      //                 children: [
      //                   Text(name, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      //                   SizedBox(height: 4),
      //                   Text(email),
      //                   Text(phone),
      //                 ],
      //               ),
      //             ),
      //           ],
      //         ),
      //       ),
      //     );
      //   }
      // }

      expect(true, isTrue, reason: '请完成练习后取消注释上面的代码');
    });

    test('练习 5: 联系人列表', () {
      // 测试: 使用 ListView.builder 创建一个联系人列表:
      //       - 显示头像、名字、电话
      //       - 点击显示详情

      // 取消注释并实现:
      // class Contact {
      //   final String name;
      //   final String phone;
      //
      //   Contact({required this.name, required this.phone});
      // }
      //
      // class ContactList extends StatelessWidget {
      //   final List<Contact> contacts;
      //
      //   const ContactList({required this.contacts});
      //
      //   @override
      //   Widget build(BuildContext context) {
      //     return ListView.builder(
      //       itemCount: contacts.length,
      //       itemBuilder: (context, index) {
      //         final contact = contacts[index];
      //         return ListTile(
      //           leading: CircleAvatar(
      //             child: Text(contact.name[0]),
      //           ),
      //           title: Text(contact.name),
      //           subtitle: Text(contact.phone),
      //           onTap: () {
      //             // 显示详情
      //           },
      //         );
      //       },
      //     );
      //   }
      // }

      expect(true, isTrue, reason: '请完成练习后取消注释上面的代码');
    });

    test('练习 6: 带徽章的通知图标', () {
      // 测试: 使用 Stack 创建一个带徽章的通知图标:
      //       - 底层: 通知图标
      //       - 上层: 红色圆点或数字

      // 取消注释并实现:
      // class NotificationIcon extends StatelessWidget {
      //   final int count;
      //
      //   const NotificationIcon({this.count = 0});
      //
      //   @override
      //   Widget build(BuildContext context) {
      //     return Stack(
      //       clipBehavior: Clip.none,
      //       children: [
      //         Icon(Icons.notifications, size: 30),
      //         if (count > 0)
      //           Positioned(
      //             right: -5,
      //             top: -5,
      //             child: Container(
      //               padding: EdgeInsets.all(4),
      //               decoration: BoxDecoration(
      //                 color: Colors.red,
      //                 shape: BoxShape.circle,
      //               ),
      //               child: Text(
      //                 '$count',
      //                 style: TextStyle(color: Colors.white, fontSize: 12),
      //               ),
      //             ),
      //           ),
      //       ],
      //     );
      //   }
      // }

      expect(true, isTrue, reason: '请完成练习后取消注释上面的代码');
    });

    // ─────────────────────────────────────────────────────────
    // 04_state.dart 练习
    // ─────────────────────────────────────────────────────────

    test('练习 7: 温度转换器', () {
      // 测试: 创建一个温度转换器:
      //       - 输入摄氏度
      //       - 自动计算华氏度
      //       - 使用 setState 更新状态

      // 取消注释并实现:
      // class TemperatureConverter extends StatefulWidget {
      //   @override
      //   _TemperatureConverterState createState() => _TemperatureConverterState();
      // }
      //
      // class _TemperatureConverterState extends State<TemperatureConverter> {
      //   double _celsius = 0;
      //
      //   double get _fahrenheit => _celsius * 9 / 5 + 32;
      //
      //   @override
      //   Widget build(BuildContext context) {
      //     return Column(
      //       children: [
      //         TextField(
      //           keyboardType: TextInputType.number,
      //           onChanged: (value) {
      //             setState(() {
      //               _celsius = double.tryParse(value) ?? 0;
      //             });
      //           },
      //         ),
      //         Text('华氏度: ${_fahrenheit.toStringAsFixed(1)}°F'),
      //       ],
      //     );
      //   }
      // }

      expect(true, isTrue, reason: '请完成练习后取消注释上面的代码');
    });

    test('练习 8: 简单购物车', () {
      // 测试: 创建一个简单的购物车:
      //       - 显示商品列表
      //       - 可以添加/删除商品
      //       - 显示总价

      // 取消注释并实现:
      // class SimpleCart extends StatefulWidget {
      //   @override
      //   _SimpleCartState createState() => _SimpleCartState();
      // }
      //
      // class _SimpleCartState extends State<SimpleCart> {
      //   final List<Map<String, dynamic>> _items = [];
      //
      //   void _addItem(String name, double price) {
      //     setState(() {
      //       _items.add({'name': name, 'price': price});
      //     });
      //   }
      //
      //   void _removeItem(int index) {
      //     setState(() {
      //       _items.removeAt(index);
      //     });
      //   }
      //
      //   double get _total =>
      //       _items.fold(0, (sum, item) => sum + (item['price'] as double));
      //
      //   @override
      //   Widget build(BuildContext context) {
      //     return Column(
      //       children: [
      //         ListView.builder(
      //           shrinkWrap: true,
      //           itemCount: _items.length,
      //           itemBuilder: (context, index) {
      //             return ListTile(
      //               title: Text(_items[index]['name']),
      //               trailing: IconButton(
      //                 icon: Icon(Icons.delete),
      //                 onPressed: () => _removeItem(index),
      //               ),
      //             );
      //           },
      //         ),
      //         Text('总价: ¥${_total.toStringAsFixed(2)}'),
      //       ],
      //     );
      //   }
      // }

      expect(true, isTrue, reason: '请完成练习后取消注释上面的代码');
    });

    test('练习 9: 倒计时器', () {
      // 测试: 创建一个倒计时器:
      //       - 设置倒计时时间
      //       - 开始/暂停/重置
      //       - 显示剩余时间

      // 取消注释并实现:
      // class CountdownTimer extends StatefulWidget {
      //   @override
      //   _CountdownTimerState createState() => _CountdownTimerState();
      // }
      //
      // class _CountdownTimerState extends State<CountdownTimer> {
      //   int _seconds = 60;
      //   bool _isRunning = false;
      //
      //   void _start() {
      //     setState(() {
      //       _isRunning = true;
      //     });
      //   }
      //
      //   void _pause() {
      //     setState(() {
      //       _isRunning = false;
      //     });
      //   }
      //
      //   void _reset() {
      //     setState(() {
      //       _seconds = 60;
      //       _isRunning = false;
      //     });
      //   }
      //
      //   @override
      //   Widget build(BuildContext context) {
      //     return Column(
      //       children: [
      //         Text('$_seconds 秒'),
      //         Row(
      //           mainAxisAlignment: MainAxisAlignment.center,
      //           children: [
      //             ElevatedButton(
      //               onPressed: _isRunning ? _pause : _start,
      //               child: Text(_isRunning ? '暂停' : '开始'),
      //             ),
      //             SizedBox(width: 16),
      //             ElevatedButton(
      //               onPressed: _reset,
      //               child: Text('重置'),
      //             ),
      //           ],
      //         ),
      //       ],
      //     );
      //   }
      // }

      expect(true, isTrue, reason: '请完成练习后取消注释上面的代码');
    });

    // ─────────────────────────────────────────────────────────
    // 05_state_lift.dart 练习
    // ─────────────────────────────────────────────────────────

    test('练习 10: 颜色选择器', () {
      // 测试: 创建一个颜色选择器:
      //       - 父组件管理当前颜色
      //       - 子组件1: 颜色滑块 (R, G, B)
      //       - 子组件2: 颜色预览

      // 取消注释并实现:
      // class ColorPickerDemo extends StatefulWidget {
      //   @override
      //   _ColorPickerDemoState createState() => _ColorPickerDemoState();
      // }
      //
      // class _ColorPickerDemoState extends State<ColorPickerDemo> {
      //   int _red = 128;
      //   int _green = 128;
      //   int _blue = 128;
      //
      //   Color get _color => Color.fromARGB(255, _red, _green, _blue);
      //
      //   @override
      //   Widget build(BuildContext context) {
      //     return Column(
      //       children: [
      //         Container(
      //           width: 100,
      //           height: 100,
      //           color: _color,
      //         ),
      //         Slider(
      //           value: _red.toDouble(),
      //           min: 0,
      //           max: 255,
      //           onChanged: (value) {
      //             setState(() {
      //               _red = value.toInt();
      //             });
      //           },
      //         ),
      //       ],
      //     );
      //   }
      // }

      expect(true, isTrue, reason: '请完成练习后取消注释上面的代码');
    });

    // ─────────────────────────────────────────────────────────
    // 06_storage.dart 练习
    // ─────────────────────────────────────────────────────────

    test('练习 11: 收藏功能', () {
      // 测试: 创建一个收藏功能:
      //       - 显示商品列表
      //       - 可以收藏/取消收藏
      //       - 收藏状态持久化

      // 取消注释并实现:
      // class FavoriteDemo extends StatefulWidget {
      //   @override
      //   _FavoriteDemoState createState() => _FavoriteDemoState();
      // }
      //
      // class _FavoriteDemoState extends State<FavoriteDemo> {
      //   Set<String> _favorites = {};
      //
      //   @override
      //   void initState() {
      //     super.initState();
      //     _loadFavorites();
      //   }
      //
      //   Future<void> _loadFavorites() async {
      //     // 从 SharedPreferences 加载
      //   }
      //
      //   Future<void> _toggleFavorite(String id) async {
      //     setState(() {
      //       if (_favorites.contains(id)) {
      //         _favorites.remove(id);
      //       } else {
      //         _favorites.add(id);
      //       }
      //     });
      //     // 保存到 SharedPreferences
      //   }
      //
      //   @override
      //   Widget build(BuildContext context) {
      //     return ListView(
      //       children: ['item1', 'item2', 'item3'].map((id) {
      //         return ListTile(
      //           title: Text(id),
      //           trailing: IconButton(
      //             icon: Icon(
      //               _favorites.contains(id)
      //                   ? Icons.favorite
      //                   : Icons.favorite_border,
      //             ),
      //             onPressed: () => _toggleFavorite(id),
      //           ),
      //         );
      //       }).toList(),
      //     );
      //   }
      // }

      expect(true, isTrue, reason: '请完成练习后取消注释上面的代码');
    });
  });
}
