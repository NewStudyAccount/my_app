import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Day 4 练习测试', () {
    // ─────────────────────────────────────────────────────────
    // 01_collections.dart 练习
    // ─────────────────────────────────────────────────────────

    test('练习 1: List 操作', () {
      // 测试: 创建一个 List，添加 5 个学生名字，然后删除第 3 个

      // 取消注释并实现:
      // var students = ['Alice', 'Bob', 'Charlie', 'David', 'Eve'];
      // expect(students.length, equals(5));
      //
      // students.removeAt(2);  // 删除第 3 个 (索引 2)
      // expect(students.length, equals(4));
      // expect(students.contains('Charlie'), isFalse);

      expect(true, isTrue, reason: '请完成练习后取消注释上面的代码');
    });

    test('练习 2: Set 操作', () {
      // 测试: 创建两个 Set，求它们的交集、并集、差集

      // 取消注释并实现:
      // var setA = {1, 2, 3, 4, 5};
      // var setB = {4, 5, 6, 7, 8};
      //
      // var intersection = setA.intersection(setB);
      // expect(intersection, equals({4, 5}));
      //
      // var union = setA.union(setB);
      // expect(union, equals({1, 2, 3, 4, 5, 6, 7, 8}));
      //
      // var difference = setA.difference(setB);
      // expect(difference, equals({1, 2, 3}));

      expect(true, isTrue, reason: '请完成练习后取消注释上面的代码');
    });

    test('练习 3: Map 操作', () {
      // 测试: 创建一个 Map 存储学生成绩，计算平均分

      // 取消注释并实现:
      // var scores = {'语文': 90, '数学': 95, '英语': 88};
      //
      // var total = scores.values.reduce((a, b) => a + b);
      // var average = total / scores.length;
      //
      // expect(average, closeTo(91.0, 0.1));

      expect(true, isTrue, reason: '请完成练习后取消注释上面的代码');
    });

    test('练习 4: 展开运算符', () {
      // 测试: 使用展开运算符合并两个列表

      // 取消注释并实现:
      // var list1 = [1, 2, 3];
      // var list2 = [4, 5, 6];
      //
      // var combined = [...list1, ...list2];
      // expect(combined, equals([1, 2, 3, 4, 5, 6]));

      expect(true, isTrue, reason: '请完成练习后取消注释上面的代码');
    });

    test('练习 5: 集合推导', () {
      // 测试: 使用集合推导创建一个包含 1-10 偶数的 List

      // 取消注释并实现:
      // var evenNumbers = [for (var i = 1; i <= 10; i++) if (i % 2 == 0) i];
      // expect(evenNumbers, equals([2, 4, 6, 8, 10]));

      expect(true, isTrue, reason: '请完成练习后取消注释上面的代码');
    });

    // ─────────────────────────────────────────────────────────
    // 02_operations.dart 练习
    // ─────────────────────────────────────────────────────────

    test('练习 6: 集合操作链式调用', () {
      // 测试: 给定列表 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
      //       - 过滤出偶数
      //       - 将它们翻倍
      //       - 求总和

      // 取消注释并实现:
      // var numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
      //
      // var result = numbers
      //     .where((n) => n % 2 == 0)
      //     .map((n) => n * 2)
      //     .reduce((a, b) => a + b);
      //
      // expect(result, equals(60));  // (2+4+6+8+10) * 2 = 60

      expect(true, isTrue, reason: '请完成练习后取消注释上面的代码');
    });

    test('练习 7: 字符串处理', () {
      // 测试: 给定字符串列表 ['apple', 'banana', 'cherry', 'date']
      //       - 过滤出长度大于 5 的
      //       - 转换为大写
      //       - 用逗号连接

      // 取消注释并实现:
      // var words = ['apple', 'banana', 'cherry', 'date'];
      //
      // var result = words
      //     .where((w) => w.length > 5)
      //     .map((w) => w.toUpperCase())
      //     .join(', ');
      //
      // expect(result, equals('BANANA, CHERRY'));

      expect(true, isTrue, reason: '请完成练习后取消注释上面的代码');
    });

    test('练习 8: 成绩处理', () {
      // 测试: 给定成绩列表 [85, 92, 78, 95, 88]
      //       - 计算平均分
      //       - 找出最高分
      //       - 找出不及格的分数 (< 60)

      // 取消注释并实现:
      // var scores = [85, 92, 78, 95, 88];
      //
      // var average = scores.reduce((a, b) => a + b) / scores.length;
      // expect(average, closeTo(87.6, 0.1));
      //
      // var max = scores.reduce((a, b) => a > b ? a : b);
      // expect(max, equals(95));
      //
      // var failed = scores.where((s) => s < 60).toList();
      // expect(failed, isEmpty);

      expect(true, isTrue, reason: '请完成练习后取消注释上面的代码');
    });

    // ─────────────────────────────────────────────────────────
    // 03_functional.dart 练习
    // ─────────────────────────────────────────────────────────

    test('练习 9: 高阶函数 repeat', () {
      // 测试: 创建一个高阶函数 repeat，接收次数和函数，执行指定次数

      // 取消注释并实现:
      // void repeat(int times, Function(int) action) {
      //   for (int i = 0; i < times; i++) {
      //     action(i);
      //   }
      // }
      //
      // var count = 0;
      // repeat(5, (i) {
      //   count += i;
      // });
      // expect(count, equals(10));  // 0 + 1 + 2 + 3 + 4 = 10

      expect(true, isTrue, reason: '请完成练习后取消注释上面的代码');
    });

    test('练习 10: 闭包 createAccumulator', () {
      // 测试: 创建一个闭包 createAccumulator，累加传入的值

      // 取消注释并实现:
      // Function(int) createAccumulator() {
      //   int total = 0;
      //   return (int value) {
      //     total += value;
      //     return total;
      //   };
      // }
      //
      // var acc = createAccumulator();
      // expect(acc(1), equals(1));
      // expect(acc(2), equals(3));
      // expect(acc(3), equals(6));

      expect(true, isTrue, reason: '请完成练习后取消注释上面的代码');
    });

    test('练习 11: 函数组合', () {
      // 测试: 使用函数组合，实现 "先转大写，再反转字符串"

      // 取消注释并实现:
      // T Function(A) compose<A, B, T>(T Function(B) f, B Function(A) g) {
      //   return (A a) => f(g(a));
      // }
      //
      // var toUpperCase = (String s) => s.toUpperCase();
      // var reverse = (String s) => s.split('').reversed.join('');
      //
      // var toUpperThenReverse = compose<String, String, String>(reverse, toUpperCase);
      // expect(toUpperThenReverse('hello'), equals('OLLEH'));

      expect(true, isTrue, reason: '请完成练习后取消注释上面的代码');
    });

    test('练习 12: 管道处理学生成绩', () {
      // 测试: 使用管道处理学生成绩:
      //       - 过滤出及格的 (>= 60)
      //       - 计算平均分
      //       - 判断是否优秀 (>= 90)

      // 取消注释并实现:
      // T pipe<T>(T value, List<T Function(T)> functions) {
      //   return functions.fold(value, (acc, f) => f(acc));
      // }
      //
      // var scores = [45, 60, 75, 85, 95, 55];
      //
      // var result = pipe(scores, [
      //   (List<int> s) => s.where((score) => score >= 60).toList(),
      //   (List<int> s) => s.reduce((a, b) => a + b) / s.length,
      // ]);
      //
      // expect(result, greaterThanOrEqualTo(78.0));

      expect(true, isTrue, reason: '请完成练习后取消注释上面的代码');
    });
  });
}
