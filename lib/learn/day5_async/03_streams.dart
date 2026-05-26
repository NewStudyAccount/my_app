// ═══════════════════════════════════════════════════════════════
// 概念: Stream (异步数据流)
// ═══════════════════════════════════════════════════════════════
//
// Stream 类似 Java 的 Flow (Reactive Streams)
// 表示一系列异步事件
//
// ═══════════════════════════════════════════════════════════════

import 'dart:async';
import 'package:async/async.dart';

// ─────────────────────────────────────────────────────────
// 1. 创建 Stream
// ─────────────────────────────────────────────────────────

// 使用 StreamController
Stream<int> createCounterStream() {
  var controller = StreamController<int>();

  // 模拟异步数据
  Future.delayed(Duration(milliseconds: 500), () => controller.add(1));
  Future.delayed(Duration(milliseconds: 1000), () => controller.add(2));
  Future.delayed(Duration(milliseconds: 1500), () => controller.add(3));
  Future.delayed(Duration(milliseconds: 2000), () => controller.close());

  return controller.stream;
}

// 使用 async* 生成器
Stream<int> countStream(int max) async* {
  for (int i = 1; i <= max; i++) {
    await Future.delayed(Duration(milliseconds: 500));
    yield i;
  }
}

// ─────────────────────────────────────────────────────────
// 2. 监听 Stream
// ─────────────────────────────────────────────────────────

void listenToStream() {
  var stream = countStream(5);

  // 方式 1: listen
  stream.listen(
        (data) {
      print('收到数据: $data');
    },
    onError: (error) {
      print('错误: $error');
    },
    onDone: () {
      print('流结束');
    },
  );
}

// ─────────────────────────────────────────────────────────
// 3. async for 循环
// ─────────────────────────────────────────────────────────

Future<void> processStream() async {
  var stream = countStream(5);

  await for (var data in stream) {
    print('处理数据: $data');
  }

  print('流处理完成');
}

// ─────────────────────────────────────────────────────────
// 4. Stream 转换
// ─────────────────────────────────────────────────────────

void transformStream() {
  // map - 转换每个元素
  var doubledStream = countStream(5).map((n) => n * 2);
  doubledStream.listen((data) => print('翻倍: $data'));

  // where - 过滤元素
  var evenStream = countStream(5).where((n) => n % 2 == 0);
  evenStream.listen((data) => print('偶数: $data'));

  // take - 取前几个
  var firstThree = countStream(5).take(3);
  firstThree.listen((data) => print('前3个: $data'));
}

// ─────────────────────────────────────────────────────────
// 5. Stream 聚合
// ─────────────────────────────────────────────────────────

Future<void> aggregateStream() async {
  // toList - 收集所有数据
  var list = await countStream(5).toList();
  print('列表: $list');  // [1, 2, 3, 4, 5]

  // length - 计数
  var count = await countStream(5).length;
  print('数量: $count');  // 5

  // first / last
  var first = await countStream(5).first;
  print('第一个: $first');  // 1

  // reduce - 聚合
  var sum = await countStream(5).reduce((a, b) => a + b);
  print('总和: $sum');  // 15
}

// ─────────────────────────────────────────────────────────
// 6. Stream 合并
// ─────────────────────────────────────────────────────────

Future<void> mergeStreams() async {
  var stream1 = countStream(3);
  var stream2 = countStream(3).map((n) => n + 10);

  // 合并两个流
  var merged = StreamGroup.merge([stream1, stream2]);
  await for (var data in merged) {
    print('合并: $data');
  }
}

// ─────────────────────────────────────────────────────────
// 7. 实际应用: 事件处理
// ─────────────────────────────────────────────────────────

class EventBus {
  final StreamController<String> _controller =
  StreamController<String>.broadcast();

  Stream<String> get events => _controller.stream;

  void emit(String event) {
    _controller.add(event);
  }

  void dispose() {
    _controller.close();
  }
}

// ─────────────────────────────────────────────────────────
// 8. 实际应用: 搜索建议
// ─────────────────────────────────────────────────────────

class SearchService {
  final List<String> _database = [
    'Flutter',
    'Dart',
    'Android',
    'iOS',
    'Web',
    'Desktop',
  ];

  Stream<List<String>> searchSuggestions(String query) async* {
    await Future.delayed(Duration(milliseconds: 300));

    if (query.isEmpty) {
      yield [];
      return;
    }

    var results = _database
        .where((item) => item.toLowerCase().contains(query.toLowerCase()))
        .toList();

    yield results;
  }
}

// ─────────────────────────────────────────────────────────
// 9. StreamController 详解
// ─────────────────────────────────────────────────────────

void demonstrateStreamController() {
  var controller = StreamController<String>();

  // 监听流
  controller.stream.listen(
        (data) => print('收到: $data'),
    onError: (error) => print('错误: $error'),
    onDone: () => print('流关闭'),
  );

  // 添加数据
  controller.add('Hello');
  controller.add('World');

  // 添加错误
  controller.addError('Something went wrong');

  // 关闭流
  controller.close();
}

// ─────────────────────────────────────────────────────────
// 10. 广播流 (Broadcast Stream)
// ─────────────────────────────────────────────────────────

void demonstrateBroadcastStream() {
  var controller = StreamController<String>.broadcast();

  // 多个监听器
  controller.stream.listen((data) => print('监听器1: $data'));
  controller.stream.listen((data) => print('监听器2: $data'));

  controller.add('Hello');
  controller.add('World');

  controller.close();
}

void main() async {
  // ─────────────────────────────────────────────────────────
  // 11. 使用示例
  // ─────────────────────────────────────────────────────────

  print('--- 基本 Stream ---');
  listenToStream();

  // 等待流完成
  await Future.delayed(Duration(seconds: 3));

  print('\n--- async for 循环 ---');
  await processStream();

  print('\n--- Stream 转换 ---');
  transformStream();

  await Future.delayed(Duration(seconds: 3));

  print('\n--- Stream 聚合 ---');
  await aggregateStream();

  print('\n--- 事件总线 ---');
  var eventBus = EventBus();

  eventBus.events.listen((event) {
    print('收到事件: $event');
  });

  eventBus.emit('user_login');
  eventBus.emit('page_load');

  await Future.delayed(Duration(seconds: 1));

  print('\n--- 搜索建议 ---');
  var searchService = SearchService();

  await for (var suggestions in searchService.searchSuggestions('fl')) {
    print('搜索建议: $suggestions');
  }

  print('\n--- StreamController ---');
  demonstrateStreamController();

  await Future.delayed(Duration(seconds: 1));

  print('\n--- 广播流 ---');
  demonstrateBroadcastStream();

  await Future.delayed(Duration(seconds: 1));

  // ─────────────────────────────────────────────────────────
  // 练习
  // ─────────────────────────────────────────────────────────
  // 1. 创建一个 Stream，每隔 1 秒生成一个随机数
  //    - 使用 listen 监听
  //    - 过滤出大于 50 的数
  //
  // 2. 创建一个温度监控 Stream:
  //    - 模拟温度变化 (20-40 度)
  //    - 当温度 > 35 时发出警告
  //    - 使用 async for 处理
  //
  // 3. 创建一个聊天消息 Stream:
  //    - 使用 StreamController
  //    - 支持多个监听器 (广播流)
  //    - 消息包含发送者和内容

  // 你的代码写在这里:

}
