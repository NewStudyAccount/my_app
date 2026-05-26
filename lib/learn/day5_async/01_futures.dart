// ═══════════════════════════════════════════════════════════════
// 概念: Future (异步编程)
// ═══════════════════════════════════════════════════════════════
//
// Future 类似 Java 的 CompletableFuture
// 表示一个未来会完成的异步操作
//
// ═══════════════════════════════════════════════════════════════

import 'dart:async';

// ─────────────────────────────────────────────────────────
// 1. 创建 Future
// ─────────────────────────────────────────────────────────

// 立即完成的 Future
Future<String> immediateFuture() {
  return Future.value('Hello');
}

// 延迟完成的 Future
Future<String> delayedFuture() {
  return Future.delayed(Duration(seconds: 2), () {
    return 'Hello after 2 seconds';
  });
}

// 带错误的 Future
Future<String> errorFuture() {
  return Future.error('Something went wrong');
}

// ─────────────────────────────────────────────────────────
// 2. Future.then - 处理结果
// ─────────────────────────────────────────────────────────
// 类似 Java CompletableFuture.thenAccept()

void handleWithThen() {
  delayedFuture().then((result) {
    print('结果: $result');
  }).catchError((error) {
    print('错误: $error');
  });
}

// ─────────────────────────────────────────────────────────
// 3. Future.catchError - 处理错误
// ─────────────────────────────────────────────────────────

void handleWithError() {
  errorFuture().then((result) {
    print('结果: $result');
  }).catchError((error) {
    print('捕获错误: $error');
  });
}

// ─────────────────────────────────────────────────────────
// 4. Future.whenComplete - 无论成功失败都执行
// ─────────────────────────────────────────────────────────

void handleWithWhenComplete() {
  delayedFuture().then((result) {
    print('成功: $result');
  }).catchError((error) {
    print('错误: $error');
  }).whenComplete(() {
    print('完成 (无论成功或失败)');
  });
}

// ─────────────────────────────────────────────────────────
// 5. Future.timeout - 超时处理
// ─────────────────────────────────────────────────────────

void handleWithTimeout() {
  delayedFuture()
      .timeout(Duration(seconds: 1), onTimeout: () {
    return '超时返回的默认值';
  })
      .then((result) {
    print('结果: $result');
  });
}

// ─────────────────────────────────────────────────────────
// 6. Future.then 链式调用
// ─────────────────────────────────────────────────────────

void handleWithChain() {
  delayedFuture()
      .then((result) {
    return '$result - 处理1';
  })
      .then((result) {
    return '$result - 处理2';
  })
      .then((result) {
    print('最终结果: $result');
  });
}

// ─────────────────────────────────────────────────────────
// 7. Future.wait - 等待多个 Future
// ─────────────────────────────────────────────────────────
// 类似 Java CompletableFuture.allOf()

Future<void> handleMultipleFutures() async {
  var future1 = Future.delayed(Duration(seconds: 1), () => '结果1');
  var future2 = Future.delayed(Duration(seconds: 2), () => '结果2');
  var future3 = Future.delayed(Duration(seconds: 3), () => '结果3');

  // 等待所有完成
  var results = await Future.wait([future1, future2, future3]);
  print('所有结果: $results');  // [结果1, 结果2, 结果3]
}

// ─────────────────────────────────────────────────────────
// 8. Future.any - 返回第一个完成的
// ─────────────────────────────────────────────────────────

Future<void> handleAnyFuture() async {
  var future1 = Future.delayed(Duration(seconds: 3), () => '慢');
  var future2 = Future.delayed(Duration(seconds: 1), () => '快');

  var result = await Future.any([future1, future2]);
  print('第一个完成: $result');  // 快
}

// ─────────────────────────────────────────────────────────
// 9. 实际应用: 模拟 API 调用
// ─────────────────────────────────────────────────────────

Future<Map<String, dynamic>> fetchUser(int id) async {
  // 模拟网络请求
  await Future.delayed(Duration(seconds: 1));

  if (id <= 0) {
    throw Exception('Invalid user ID');
  }

  return {
    'id': id,
    'name': 'User $id',
    'email': 'user$id@example.com',
  };
}

Future<List<Map<String, dynamic>>> fetchUsers(List<int> ids) async {
  // 并行获取多个用户
  var futures = ids.map((id) => fetchUser(id)).toList();
  return Future.wait(futures);
}

void main() async {
  // ─────────────────────────────────────────────────────────
  // 10. 使用示例
  // ─────────────────────────────────────────────────────────

  print('--- 基本 Future ---');
  var result = await immediateFuture();
  print('立即结果: $result');

  print('\n--- 延迟 Future ---');
  var delayedResult = await delayedFuture();
  print('延迟结果: $delayedResult');

  print('\n--- then 处理 ---');
  handleWithThen();

  print('\n--- 错误处理 ---');
  handleWithError();

  print('\n--- whenComplete ---');
  handleWithWhenComplete();

  print('\n--- 超时处理 ---');
  handleWithTimeout();

  print('\n--- 链式调用 ---');
  handleWithChain();

  // 等待一下，让异步操作完成
  await Future.delayed(Duration(seconds: 3));

  print('\n--- 多个 Future ---');
  await handleMultipleFutures();

  print('\n--- any Future ---');
  await handleAnyFuture();

  print('\n--- 实际应用 ---');
  try {
    var user = await fetchUser(1);
    print('用户: $user');

    var users = await fetchUsers([1, 2, 3]);
    print('用户列表: $users');
  } catch (e) {
    print('错误: $e');
  }

  // ─────────────────────────────────────────────────────────
  // 练习
  // ─────────────────────────────────────────────────────────
  // 1. 创建一个 Future，模拟 3 秒后返回 "加载完成"
  //    - 使用 then 处理结果
  //    - 添加超时处理 (2秒)
  //
  // 2. 创建一个 fetchProduct 函数:
  //    - 模拟网络请求 (延迟 1 秒)
  //    - 返回产品信息 (Map)
  //    - 处理可能的错误
  //
  // 3. 使用 Future.wait 并行获取 3 个产品信息

  // 你的代码写在这里:

}
