import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Day 2 练习测试', () {
    // ─────────────────────────────────────────────────────────
    // 01_functions.dart 练习
    // ─────────────────────────────────────────────────────────

    test('练习 1: isEven 函数', () {
      // 测试: 定义一个函数 isEven，接收 int 参数，返回 bool

      // 取消注释并实现函数:
      // bool isEven(int n) {
      //   return n % 2 == 0;
      // }

      // expect(isEven(2), isTrue);
      // expect(isEven(3), isFalse);
      // expect(isEven(0), isTrue);

      expect(true, isTrue, reason: '请完成练习后取消注释上面的代码');
    });

    test('练习 2: square 箭头函数', () {
      // 测试: 定义一个箭头函数 square，返回参数的平方

      // 取消注释并实现函数:
      // int square(int n) => n * n;

      // expect(square(3), equals(9));
      // expect(square(5), equals(25));
      // expect(square(0), equals(0));

      expect(true, isTrue, reason: '请完成练习后取消注释上面的代码');
    });

    test('练习 3: applyTwice 高阶函数', () {
      // 测试: 定义一个函数 applyTwice，接收 int 和 Function(int) 参数
      //       将函数应用两次并返回结果

      // 取消注释并实现函数:
      // int applyTwice(int x, Function(int) f) {
      //   return f(f(x));
      // }

      // expect(applyTwice(2, (n) => n * 2), equals(8));  // 2 -> 4 -> 8
      // expect(applyTwice(3, (n) => n + 1), equals(5));  // 3 -> 4 -> 5

      expect(true, isTrue, reason: '请完成练习后取消注释上面的代码');
    });

    // ─────────────────────────────────────────────────────────
    // 02_named_params.dart 练习
    // ─────────────────────────────────────────────────────────

    test('练习 4: buildProfile 命名参数函数', () {
      // 测试: 定义一个函数 buildProfile，使用命名参数:
      //       - required: name (String)
      //       - required: age (int)
      //       - 可选: email (String?)
      //       - 可选: isActive (bool, 默认 true)

      // 取消注释并实现函数:
      // String buildProfile({
      //   required String name,
      //   required int age,
      //   String? email,
      //   bool isActive = true,
      // }) {
      //   return 'Name: $name, Age: $age, Email: $email, Active: $isActive';
      // }

      // expect(buildProfile(name: 'Alice', age: 25), contains('Alice'));
      // expect(buildProfile(name: 'Bob', age: 30, email: 'bob@test.com'), contains('bob@test.com'));
      // expect(buildProfile(name: 'Charlie', age: 20, isActive: false), contains('false'));

      expect(true, isTrue, reason: '请完成练习后取消注释上面的代码');
    });

    test('练习 5: calculateArea 函数', () {
      // 测试: 定义一个函数 calculateArea，计算矩形面积:
      //       - 位置参数: width, height
      //       - 可选命名参数: unit (String, 默认 "px")

      // 取消注释并实现函数:
      // String calculateArea(double width, double height, {String unit = 'px'}) {
      //   double area = width * height;
      //   return '$area $unit²';
      // }

      // expect(calculateArea(10, 20), equals('200.0 px²'));
      // expect(calculateArea(5, 5, unit: 'cm'), equals('25.0 cm²'));

      expect(true, isTrue, reason: '请完成练习后取消注释上面的代码');
    });

    test('练习 6: createButton 命名参数函数', () {
      // 测试: 定义一个函数 createButton，使用命名参数:
      //       - required: text (String)
      //       - 可选: color (String, 默认 "blue")
      //       - 可选: disabled (bool, 默认 false)

      // 取消注释并实现函数:
      // String createButton({
      //   required String text,
      //   String color = 'blue',
      //   bool disabled = false,
      // }) {
      //   return 'Button: $text, Color: $color, Disabled: $disabled';
      // }

      // expect(createButton(text: 'Submit'), contains('Submit'));
      // expect(createButton(text: 'Cancel', color: 'red'), contains('red'));
      // expect(createButton(text: 'Delete', disabled: true), contains('true'));

      expect(true, isTrue, reason: '请完成练习后取消注释上面的代码');
    });

    // ─────────────────────────────────────────────────────────
    // 03_control_flow.dart 练习
    // ─────────────────────────────────────────────────────────

    test('练习 7: 判断数字正负', () {
      // 测试: 使用 if-else 判断一个数字是正数、负数还是零

      // 取消注释并实现函数:
      // String checkNumber(int n) {
      //   if (n > 0) return 'positive';
      //   if (n < 0) return 'negative';
      //   return 'zero';
      // }

      // expect(checkNumber(5), equals('positive'));
      // expect(checkNumber(-3), equals('negative'));
      // expect(checkNumber(0), equals('zero'));

      expect(true, isTrue, reason: '请完成练习后取消注释上面的代码');
    });

    test('练习 8: 数字转星期', () {
      // 测试: 使用 switch 表达式，将数字 1-7 转换为星期几

      // 取消注释并实现函数:
      // String getDayOfWeek(int day) {
      //   return switch (day) {
      //     1 => 'Monday',
      //     2 => 'Tuesday',
      //     3 => 'Wednesday',
      //     4 => 'Thursday',
      //     5 => 'Friday',
      //     6 => 'Saturday',
      //     7 => 'Sunday',
      //     _ => 'Invalid',
      //   };
      // }

      // expect(getDayOfWeek(1), equals('Monday'));
      // expect(getDayOfWeek(7), equals('Sunday'));
      // expect(getDayOfWeek(8), equals('Invalid'));

      expect(true, isTrue, reason: '请完成练习后取消注释上面的代码');
    });

    test('练习 9: 计算 1 到 100 的和', () {
      // 测试: 使用 for 循环计算 1 到 100 的和

      // 取消注释并实现:
      // int sum = 0;
      // for (int i = 1; i <= 100; i++) {
      //   sum += i;
      // }
      // expect(sum, equals(5050));

      expect(true, isTrue, reason: '请完成练习后取消注释上面的代码');
    });

    test('练习 10: 过滤奇数', () {
      // 测试: 使用 where 过滤出列表中的奇数

      // 取消注释并实现:
      // List<int> numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
      // var oddNumbers = numbers.where((n) => n % 2 != 0).toList();
      // expect(oddNumbers, equals([1, 3, 5, 7, 9]));

      expect(true, isTrue, reason: '请完成练习后取消注释上面的代码');
    });
  });
}
