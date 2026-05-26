// ═══════════════════════════════════════════════════════════════
// 概念: 集合操作 (Collection Operations)
// ═══════════════════════════════════════════════════════════════
//
// Dart 集合操作类似 Java Stream API
// 但更简洁，支持链式调用
//
// ═══════════════════════════════════════════════════════════════

void main() {
  // ─────────────────────────────────────────────────────────
  // 1. map - 转换每个元素
  // ─────────────────────────────────────────────────────────
  // 类似 Java Stream.map()

  var numbers = [1, 2, 3, 4, 5];

  // 翻倍
  var doubled = numbers.map((n) => n * 2).toList();
  print('翻倍: $doubled');  // [2, 4, 6, 8, 10]

  // 转换为字符串
  var strings = numbers.map((n) => '数字$n').toList();
  print('字符串: $strings');  // [数字1, 数字2, ...]

  // ─────────────────────────────────────────────────────────
  // 2. where - 过滤元素
  // ─────────────────────────────────────────────────────────
  // 类似 Java Stream.filter()

  var evenNumbers = numbers.where((n) => n % 2 == 0).toList();
  print('偶数: $evenNumbers');  // [2, 4]

  var bigNumbers = numbers.where((n) => n > 3).toList();
  print('大于3: $bigNumbers');  // [4, 5]

  // ─────────────────────────────────────────────────────────
  // 3. reduce - 聚合元素
  // ─────────────────────────────────────────────────────────
  // 类似 Java Stream.reduce()

  var sum = numbers.reduce((a, b) => a + b);
  print('总和: $sum');  // 15

  var product = numbers.reduce((a, b) => a * b);
  print('乘积: $product');  // 120

  var max = numbers.reduce((a, b) => a > b ? a : b);
  print('最大值: $max');  // 5

  // ─────────────────────────────────────────────────────────
  // 4. fold - 带初始值的聚合
  // ─────────────────────────────────────────────────────────
  // 类似 Java Stream.reduce(identity, accumulator)

  var sumWithInitial = numbers.fold(100, (a, b) => a + b);
  print('总和(初始值100): $sumWithInitial');  // 115

  // 字符串拼接
  var joined = numbers.fold('', (str, n) => '$str$n,');
  print('拼接: $joined');  // 1,2,3,4,5,

  // ─────────────────────────────────────────────────────────
  // 5. every - 检查所有元素
  // ─────────────────────────────────────────────────────────
  // 类似 Java Stream.allMatch()

  var allPositive = numbers.every((n) => n > 0);
  print('全部为正数: $allPositive');  // true

  var allEven = numbers.every((n) => n % 2 == 0);
  print('全部为偶数: $allEven');  // false

  // ─────────────────────────────────────────────────────────
  // 6. any - 检查是否存在
  // ─────────────────────────────────────────────────────────
  // 类似 Java Stream.anyMatch()

  var hasEven = numbers.any((n) => n % 2 == 0);
  print('有偶数: $hasEven');  // true

  var hasNegative = numbers.any((n) => n < 0);
  print('有负数: $hasNegative');  // false

  // ─────────────────────────────────────────────────────────
  // 7. first / last / single
  // ─────────────────────────────────────────────────────────

  print('第一个: ${numbers.first}');  // 1
  print('最后一个: ${numbers.last}');  // 5

  // firstWhere - 查找第一个满足条件的
  var firstEven = numbers.firstWhere((n) => n % 2 == 0);
  print('第一个偶数: $firstEven');  // 2

  // lastWhere - 查找最后一个满足条件的
  var lastEven = numbers.lastWhere((n) => n % 2 == 0);
  print('最后一个偶数: $lastEven');  // 4

  // ─────────────────────────────────────────────────────────
  // 8. take / skip
  // ─────────────────────────────────────────────────────────

  var firstThree = numbers.take(3).toList();
  print('前3个: $firstThree');  // [1, 2, 3]

  var skipTwo = numbers.skip(2).toList();
  print('跳过前2个: $skipTwo');  // [3, 4, 5]

  // ─────────────────────────────────────────────────────────
  // 9. sort / reversed
  // ─────────────────────────────────────────────────────────

  var unsorted = [3, 1, 4, 1, 5, 9, 2, 6];

  // 排序 (会修改原列表)
  var sorted = List.from(unsorted)..sort();
  print('排序: $sorted');  // [1, 1, 2, 3, 4, 5, 6, 9]

  // 自定义排序
  var descSorted = List.from(unsorted)..sort((a, b) => b.compareTo(a));
  print('降序: $descSorted');  // [9, 6, 5, 4, 3, 2, 1, 1]

  // 反转
  var reversed = numbers.reversed.toList();
  print('反转: $reversed');  // [5, 4, 3, 2, 1]

  // ─────────────────────────────────────────────────────────
  // 10. 链式调用
  // ─────────────────────────────────────────────────────────

  var result = numbers
      .where((n) => n > 2)        // 过滤: [3, 4, 5]
      .map((n) => n * 10)         // 转换: [30, 40, 50]
      .toList();

  print('链式调用: $result');  // [30, 40, 50]

  // 复杂链式调用
  var complexResult = numbers
      .where((n) => n % 2 == 0)   // 偶数: [2, 4]
      .map((n) => n * n)          // 平方: [4, 16]
      .fold(0, (a, b) => a + b);  // 求和: 20

  print('复杂链式: $complexResult');  // 20

  // ─────────────────────────────────────────────────────────
  // 11. expand - 展开嵌套集合
  // ─────────────────────────────────────────────────────────

  var nested = [
    [1, 2],
    [3, 4],
    [5, 6],
  ];

  var flattened = nested.expand((list) => list).toList();
  print('展开: $flattened');  // [1, 2, 3, 4, 5, 6]

  // ─────────────────────────────────────────────────────────
  // 练习
  // ─────────────────────────────────────────────────────────
  // 1. 给定列表 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
  //    - 过滤出偶数
  //    - 将它们翻倍
  //    - 求总和
  //
  // 2. 给定字符串列表 ['apple', 'banana', 'cherry', 'date']
  //    - 过滤出长度大于 5 的
  //    - 转换为大写
  //    - 用逗号连接
  //
  // 3. 给定成绩列表 [85, 92, 78, 95, 88]
  //    - 计算平均分
  //    - 找出最高分
  //    - 找出不及格的分数 (< 60)

  // 你的代码写在这里:

}
