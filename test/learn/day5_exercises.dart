import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Day 5 练习测试', () {
    // ─────────────────────────────────────────────────────────
    // 01_futures.dart 练习
    // ─────────────────────────────────────────────────────────

    test('练习 1: 基本 Future', () async {
      // 测试: 创建一个 Future，模拟 3 秒后返回 "加载完成"
      //       - 使用 then 处理结果
      //       - 添加超时处理 (2秒)

      // 取消注释并实现:
      // Future<String> loadData() {
      //   return Future.delayed(Duration(seconds: 3), () => '加载完成');
      // }
      //
      // var result = await loadData().timeout(Duration(seconds: 2), onTimeout: () => '超时');
      // expect(result, equals('加载完成'));

      expect(true, isTrue, reason: '请完成练习后取消注释上面的代码');
    });

    test('练习 2: fetchProduct 函数', () async {
      // 测试: 创建一个 fetchProduct 函数:
      //       - 模拟网络请求 (延迟 1 秒)
      //       - 返回产品信息 (Map)
      //       - 处理可能的错误

      // 取消注释并实现:
      // Future<Map<String, dynamic>> fetchProduct(int id) async {
      //   await Future.delayed(Duration(milliseconds: 100));
      //
      //   if (id <= 0) {
      //     throw Exception('Invalid product ID');
      //   }
      //
      //   return {
      //     'id': id,
      //     'name': 'Product $id',
      //     'price': 99.99,
      //   };
      // }
      //
      // var product = await fetchProduct(1);
      // expect(product['name'], equals('Product 1'));
      //
      // expect(() => fetchProduct(0), throwsException);

      expect(true, isTrue, reason: '请完成练习后取消注释上面的代码');
    });

    test('练习 3: Future.wait 并行获取', () async {
      // 测试: 使用 Future.wait 并行获取 3 个产品信息

      // 取消注释并实现:
      // Future<Map<String, dynamic>> fetchProduct(int id) async {
      //   await Future.delayed(Duration(milliseconds: 100));
      //   return {'id': id, 'name': 'Product $id'};
      // }
      //
      // var products = await Future.wait([
      //   fetchProduct(1),
      //   fetchProduct(2),
      //   fetchProduct(3),
      // ]);
      //
      // expect(products.length, equals(3));
      // expect(products[0]['name'], equals('Product 1'));

      expect(true, isTrue, reason: '请完成练习后取消注释上面的代码');
    });

    // ─────────────────────────────────────────────────────────
    // 02_async_await.dart 练习
    // ─────────────────────────────────────────────────────────

    test('练习 4: async 函数 fetchProduct', () async {
      // 测试: 创建一个 async 函数 fetchProduct，模拟获取产品信息:
      //       - 延迟 1 秒
      //       - 返回产品 Map
      //       - 使用 try-catch 处理错误

      // 取消注释并实现:
      // Future<Map<String, dynamic>> fetchProduct(int id) async {
      //   try {
      //     await Future.delayed(Duration(milliseconds: 100));
      //
      //     if (id <= 0) {
      //       throw Exception('Invalid ID');
      //     }
      //
      //     return {'id': id, 'name': 'Product $id'};
      //   } catch (e) {
      //     rethrow;
      //   }
      // }
      //
      // var product = await fetchProduct(1);
      // expect(product['id'], equals(1));

      expect(true, isTrue, reason: '请完成练习后取消注释上面的代码');
    });

    test('练习 5: processProducts 并行处理', () async {
      // 测试: 创建一个 async 函数 processProducts:
      //       - 并行获取 3 个产品
      //       - 过滤出价格 > 100 的
      //       - 计算总价

      // 取消注释并实现:
      // Future<double> processProducts() async {
      //   var products = await Future.wait([
      //     Future.value({'name': 'A', 'price': 150.0}),
      //     Future.value({'name': 'B', 'price': 80.0}),
      //     Future.value({'name': 'C', 'price': 200.0}),
      //   ]);
      //
      //   var expensive = products.where((p) => (p['price'] as double) > 100);
      //   return expensive.fold(0.0, (sum, p) => sum + (p['price'] as double));
      // }
      //
      // var total = await processProducts();
      // expect(total, equals(350.0));

      expect(true, isTrue, reason: '请完成练习后取消注释上面的代码');
    });

    test('练习 6: fibonacciStream 异步生成器', () async {
      // 测试: 创建一个异步生成器 fibonacciStream:
      //       - 生成斐波那契数列
      //       - 每个数字延迟 500ms

      // 取消注释并实现:
      // Stream<int> fibonacciStream(int count) async* {
      //   int a = 0, b = 1;
      //   for (int i = 0; i < count; i++) {
      //     yield a;
      //     await Future.delayed(Duration(milliseconds: 10));
      //     int temp = a + b;
      //     a = b;
      //     b = temp;
      //   }
      // }
      //
      // var fib = await fibonacciStream(5).toList();
      // expect(fib, equals([0, 1, 1, 2, 3]));

      expect(true, isTrue, reason: '请完成练习后取消注释上面的代码');
    });

    // ─────────────────────────────────────────────────────────
    // 03_streams.dart 练习
    // ─────────────────────────────────────────────────────────

    test('练习 7: 随机数 Stream', () async {
      // 测试: 创建一个 Stream，每隔 1 秒生成一个随机数
      //       - 使用 listen 监听
      //       - 过滤出大于 50 的数

      // 取消注释并实现:
      // import 'dart:math';
      //
      // Stream<int> randomStream() async* {
      //   var random = Random();
      //   for (int i = 0; i < 5; i++) {
      //     await Future.delayed(Duration(milliseconds: 10));
      //     yield random.nextInt(100);
      //   }
      // }
      //
      // var numbers = await randomStream()
      //     .where((n) => n > 50)
      //     .toList();
      //
      // expect(numbers.every((n) => n > 50), isTrue);

      expect(true, isTrue, reason: '请完成练习后取消注释上面的代码');
    });

    test('练习 8: 温度监控 Stream', () async {
      // 测试: 创建一个温度监控 Stream:
      //       - 模拟温度变化 (20-40 度)
      //       - 当温度 > 35 时发出警告
      //       - 使用 async for 处理

      // 取消注释并实现:
      // Stream<Map<String, dynamic>> temperatureStream() async* {
      //   var temps = [22, 25, 30, 36, 38, 32, 28];
      //   for (var temp in temps) {
      //     await Future.delayed(Duration(milliseconds: 10));
      //     yield {
      //       'temp': temp,
      //       'warning': temp > 35,
      //     };
      //   }
      // }
      //
      // var warnings = <int>[];
      // await for (var data in temperatureStream()) {
      //   if (data['warning'] as bool) {
      //     warnings.add(data['temp'] as int);
      //   }
      // }
      //
      // expect(warnings, equals([36, 38]));

      expect(true, isTrue, reason: '请完成练习后取消注释上面的代码');
    });

    test('练习 9: 聊天消息 Stream', () async {
      // 测试: 创建一个聊天消息 Stream:
      //       - 使用 StreamController
      //       - 支持多个监听器 (广播流)
      //       - 消息包含发送者和内容

      // 取消注释并实现:
      // import 'dart:async';
      //
      // class ChatService {
      //   final StreamController<Map<String, String>> _controller =
      //       StreamController<Map<String, String>>.broadcast();
      //
      //   Stream<Map<String, String>> get messages => _controller.stream;
      //
      //   void sendMessage(String sender, String content) {
      //     _controller.add({'sender': sender, 'content': content});
      //   }
      //
      //   void dispose() {
      //     _controller.close();
      //   }
      // }
      //
      // var chat = ChatService();
      // var received = <Map<String, String>>[];
      //
      // chat.messages.listen((msg) => received.add(msg));
      //
      // chat.sendMessage('Alice', 'Hello');
      // chat.sendMessage('Bob', 'Hi');
      //
      // await Future.delayed(Duration(milliseconds: 100));
      //
      // expect(received.length, equals(2));
      // expect(received[0]['sender'], equals('Alice'));
      //
      // chat.dispose();

      expect(true, isTrue, reason: '请完成练习后取消注释上面的代码');
    });
  });
}
