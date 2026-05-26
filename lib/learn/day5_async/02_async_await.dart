// ═══════════════════════════════════════════════════════════════
// 概念: async/await (异步语法糖)
// ═══════════════════════════════════════════════════════════════
//
// async/await 让异步代码看起来像同步代码
// 类似 Java 的 CompletableFuture + await (虚拟线程)
//
// ═══════════════════════════════════════════════════════════════

import 'dart:async';

// ─────────────────────────────────────────────────────────
// 1. async 函数
// ─────────────────────────────────────────────────────────
// 使用 async 关键字标记函数
// 返回类型必须是 Future

Future<String> fetchData() async {
  // 模拟网络请求
  await Future.delayed(Duration(seconds: 1));
  return 'Data loaded';
}

// ─────────────────────────────────────────────────────────
// 2. await 等待结果
// ─────────────────────────────────────────────────────────
// await 会暂停当前函数，直到 Future 完成

Future<void> loadData() async {
  print('开始加载...');

  // 等待 Future 完成
  String data = await fetchData();

  print('加载完成: $data');
}

// ─────────────────────────────────────────────────────────
// 3. 错误处理 (try-catch)
// ─────────────────────────────────────────────────────────

Future<void> handleErrors() async {
  try {
    String data = await fetchData();
    print('成功: $data');
  } catch (e) {
    print('错误: $e');
  } finally {
    print('完成');
  }
}

// ─────────────────────────────────────────────────────────
// 4. 顺序执行多个异步操作
// ─────────────────────────────────────────────────────────

Future<void> sequentialOperations() async {
  print('开始顺序执行...');

  String result1 = await Future.delayed(
    Duration(seconds: 1),
        () => '步骤1',
  );
  print('完成: $result1');

  String result2 = await Future.delayed(
    Duration(seconds: 1),
        () => '步骤2',
  );
  print('完成: $result2');

  String result3 = await Future.delayed(
    Duration(seconds: 1),
        () => '步骤3',
  );
  print('完成: $result3');
}

// ─────────────────────────────────────────────────────────
// 5. 并行执行多个异步操作
// ─────────────────────────────────────────────────────────

Future<void> parallelOperations() async {
  print('开始并行执行...');

  // 同时启动多个异步操作
  Future<String> future1 = Future.delayed(
    Duration(seconds: 1),
        () => '任务1',
  );

  Future<String> future2 = Future.delayed(
    Duration(seconds: 2),
        () => '任务2',
  );

  Future<String> future3 = Future.delayed(
    Duration(seconds: 3),
        () => '任务3',
  );

  // 等待所有完成
  var results = await Future.wait([future1, future2, future3]);
  print('所有结果: $results');
}

// ─────────────────────────────────────────────────────────
// 6. 实际应用: API 调用
// ─────────────────────────────────────────────────────────

class UserService {
  // 模拟 API 调用
  Future<Map<String, dynamic>> getUser(int id) async {
    await Future.delayed(Duration(milliseconds: 500));

    if (id <= 0) {
      throw Exception('Invalid user ID');
    }

    return {
      'id': id,
      'name': 'User $id',
      'email': 'user$id@example.com',
    };
  }

  Future<List<Map<String, dynamic>>> getUsers(List<int> ids) async {
    // 并行获取多个用户
    var futures = ids.map((id) => getUser(id)).toList();
    return Future.wait(futures);
  }

  Future<void> updateUser(int id, Map<String, dynamic> data) async {
    await Future.delayed(Duration(milliseconds: 300));
    print('User $id updated: $data');
  }
}

// ─────────────────────────────────────────────────────────
// 7. 异步生成器 (async*)
// ─────────────────────────────────────────────────────────
// 返回 Stream

Stream<int> countStream(int max) async* {
  for (int i = 1; i <= max; i++) {
    await Future.delayed(Duration(milliseconds: 500));
    yield i;
  }
}

// ─────────────────────────────────────────────────────────
// 8. 实际示例: 数据处理管道
// ─────────────────────────────────────────────────────────

Future<String> processOrder(int orderId) async {
  print('处理订单 $orderId...');

  // 步骤 1: 验证订单
  await Future.delayed(Duration(milliseconds: 300));
  print('订单验证完成');

  // 步骤 2: 检查库存
  await Future.delayed(Duration(milliseconds: 300));
  print('库存检查完成');

  // 步骤 3: 处理支付
  await Future.delayed(Duration(milliseconds: 300));
  print('支付处理完成');

  // 步骤 4: 发送确认
  await Future.delayed(Duration(milliseconds: 300));
  print('确认邮件已发送');

  return '订单 $orderId 处理完成';
}

void main() async {
  // ─────────────────────────────────────────────────────────
  // 9. 使用示例
  // ─────────────────────────────────────────────────────────

  print('--- 基本 async/await ---');
  await loadData();

  print('\n--- 错误处理 ---');
  await handleErrors();

  print('\n--- 顺序执行 ---');
  await sequentialOperations();

  print('\n--- 并行执行 ---');
  await parallelOperations();

  print('\n--- 实际应用 ---');
  var userService = UserService();

  try {
    var user = await userService.getUser(1);
    print('用户: $user');

    var users = await userService.getUsers([1, 2, 3]);
    print('用户列表: $users');

    await userService.updateUser(1, {'name': 'New Name'});
  } catch (e) {
    print('错误: $e');
  }

  print('\n--- 异步生成器 ---');
  await for (var count in countStream(5)) {
    print('计数: $count');
  }

  print('\n--- 数据处理管道 ---');
  var result = await processOrder(12345);
  print(result);

  // ─────────────────────────────────────────────────────────
  // 练习
  // ─────────────────────────────────────────────────────────
  // 1. 创建一个 async 函数 fetchProduct，模拟获取产品信息:
  //    - 延迟 1 秒
  //    - 返回产品 Map
  //    - 使用 try-catch 处理错误
  //
  // 2. 创建一个 async 函数 processProducts:
  //    - 并行获取 3 个产品
  //    - 过滤出价格 > 100 的
  //    - 计算总价
  //
  // 3. 创建一个异步生成器 fibonacciStream:
  //    - 生成斐波那契数列
  //    - 每个数字延迟 500ms

  // 你的代码写在这里:

}
