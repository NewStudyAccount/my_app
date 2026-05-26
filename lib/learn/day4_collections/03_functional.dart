// ═══════════════════════════════════════════════════════════════
// 概念: 函数式编程 (Functional Programming)
// ═══════════════════════════════════════════════════════════════
//
// Dart 支持函数式编程特性
// 类似 Java 8+ 的 Stream API 和 Lambda
//
// ═══════════════════════════════════════════════════════════════

// ─────────────────────────────────────────────────────────
// 1. 高阶函数 (Higher-Order Functions)
// ─────────────────────────────────────────────────────────
// 函数可以作为参数或返回值

// 接收函数作为参数
List<T> applyToAll<T>(List<T> list, T Function(T) transformer) {
  return list.map(transformer).toList();
}

// 返回函数
Function(int) createMultiplier(int factor) {
  return (int n) => n * factor;
}

// ─────────────────────────────────────────────────────────
// 2. 闭包 (Closures)
// ─────────────────────────────────────────────────────────
// 函数可以捕获外部变量

Function(int) createCounter() {
  int count = 0;
  return (int increment) {
    count += increment;
    return count;
  };
}

// ─────────────────────────────────────────────────────────
// 3. 函数组合 (Function Composition)
// ─────────────────────────────────────────────────────────

T Function(A) compose<A, B, T>(
  T Function(B) f,
  B Function(A) g,
) {
  return (A a) => f(g(a));
}

// ─────────────────────────────────────────────────────────
// 4. 柯里化 (Currying)
// ─────────────────────────────────────────────────────────
// 将多参数函数转换为一系列单参数函数

int Function(int) add(int a) {
  return (int b) => a + b;
}

// ─────────────────────────────────────────────────────────
// 5. 管道操作 (Pipeline)
// ─────────────────────────────────────────────────────────

T pipe<T>(T value, List<T Function(T)> functions) {
  return functions.fold(value, (acc, f) => f(acc));
}

void main() {
  // ─────────────────────────────────────────────────────────
  // 6. 使用示例
  // ─────────────────────────────────────────────────────────

  // 高阶函数
  var numbers = [1, 2, 3, 4, 5];

  // 使用 applyToAll
  var doubled = applyToAll(numbers, (n) => n * 2);
  print('翻倍: $doubled');  // [2, 4, 6, 8, 10]

  var squared = applyToAll(numbers, (n) => n * n);
  print('平方: $squared');  // [1, 4, 9, 16, 25]

  // 返回函数
  var double = createMultiplier(2);
  var triple = createMultiplier(3);

  print('double(5): ${double(5)}');  // 10
  print('triple(5): ${triple(5)}');  // 15

  // 闭包
  var counter = createCounter();
  print('计数: ${counter(1)}');  // 1
  print('计数: ${counter(2)}');  // 3
  print('计数: ${counter(3)}');  // 6

  // 另一个计数器实例 (独立状态)
  var counter2 = createCounter();
  print('计数器2: ${counter2(10)}');  // 10

  // 函数组合
  var addOne = (int n) => n + 1;
  var multiplyByTwo = (int n) => n * 2;

  // 先加1，再乘以2
  var addThenMultiply = compose<int, int, int>(multiplyByTwo, addOne);
  print('compose(5): ${addThenMultiply(5)}');  // 12 (5+1=6, 6*2=12)

  // 柯里化
  var add5 = add(5);
  print('add5(3): ${add5(3)}');  // 8
  print('add5(10): ${add5(10)}');  // 15

  // 管道操作
  var result = pipe(5, [
    (int n) => n + 1,      // 6
    (int n) => n * 2,      // 12
    (int n) => n - 3,      // 9
  ]);
  print('管道结果: $result');  // 9

  // ─────────────────────────────────────────────────────────
  // 7. 实际应用: 数据处理
  // ─────────────────────────────────────────────────────────

  // 学生成绩处理
  var students = [
    {'name': 'Alice', 'score': 85},
    {'name': 'Bob', 'score': 92},
    {'name': 'Charlie', 'score': 78},
    {'name': 'David', 'score': 95},
    {'name': 'Eve', 'score': 88},
  ];

  // 获取优秀学生 (score >= 90) 的名字
  var excellentStudents = students
      .where((s) => (s['score'] as int) >= 90)
      .map((s) => s['name'] as String)
      .toList();

  print('优秀学生: $excellentStudents');  // [Bob, David]

  // 计算平均分
  var averageScore = students
      .map((s) => s['score'] as int)
      .reduce((a, b) => a + b) / students.length;

  print('平均分: $averageScore');  // 87.6

  // 按分数排序
  var sortedStudents = List.from(students)
    ..sort((a, b) => (b['score'] as int).compareTo(a['score'] as int));

  print('按分数排序:');
  for (var s in sortedStudents) {
    print('  ${s['name']}: ${s['score']}');
  }

  // ─────────────────────────────────────────────────────────
  // 8. 集合操作链式调用
  // ─────────────────────────────────────────────────────────

  var words = ['apple', 'banana', 'cherry', 'date', 'elderberry'];

  // 找出长度大于5的单词，转换为大写，按字母排序
  var result2 = words
      .where((w) => w.length > 5)
      .map((w) => w.toUpperCase())
      .toList()
    ..sort();

  print('处理后的单词: $result2');  // [BANANA, CHERRY, ELDERBERRY]

  // ─────────────────────────────────────────────────────────
  // 9. 不可变数据操作
  // ─────────────────────────────────────────────────────────
  // 函数式编程强调不可变性

  var original = [1, 2, 3, 4, 5];

  // 不修改原列表，创建新列表
  var newList = [
    ...original.where((n) => n % 2 == 0),
    6,
    8,
  ];

  print('原列表: $original');  // [1, 2, 3, 4, 5]
  print('新列表: $newList');    // [2, 4, 6, 8]

  // ─────────────────────────────────────────────────────────
  // 练习
  // ─────────────────────────────────────────────────────────
  // 1. 创建一个高阶函数 repeat，接收次数和函数，执行指定次数
  //
  // 2. 创建一个闭包 createAccumulator，累加传入的值
  //
  // 3. 使用函数组合，实现 "先转大写，再反转字符串"
  //
  // 4. 使用管道处理学生成绩:
  //    - 过滤出及格的 (>= 60)
  //    - 计算平均分
  //    - 判断是否优秀 (>= 90)

  // 你的代码写在这里:

}
