// ═══════════════════════════════════════════════════════════════
// 概念: 集合类型 (List, Set, Map)
// ═══════════════════════════════════════════════════════════════
//
// Dart 集合与 Java 非常相似
// 但语法更简洁，功能更强大
//
// ═══════════════════════════════════════════════════════════════

void main() {
  // ─────────────────────────────────────────────────────────
  // 1. List (列表) - 有序集合
  // ─────────────────────────────────────────────────────────
  // 类似 Java ArrayList

  // 创建 List
  List<String> fruits = ['苹果', '香蕉', '橙子'];
  var numbers = [1, 2, 3, 4, 5];  // 类型推断
  List<int> emptyList = [];  // 空列表

  // 访问元素
  print(fruits[0]);  // 苹果
  print(fruits.last);  // 橙子
  print(fruits.length);  // 3

  // 修改元素
  fruits[1] = '葡萄';
  print(fruits);  // [苹果, 葡萄, 橙子]

  // 添加元素
  fruits.add('西瓜');
  fruits.addAll(['芒果', '草莓']);
  print(fruits);  // [苹果, 葡萄, 橙子, 西瓜, 芒果, 草莓]

  // 删除元素
  fruits.remove('葡萄');
  fruits.removeAt(0);  // 删除索引 0 的元素
  print(fruits);

  // 查找元素
  print(fruits.contains('橙子'));  // true
  print(fruits.indexOf('橙子'));  // 索引位置

  // 不可变 List
  List<String> immutable = List.unmodifiable(['a', 'b', 'c']);
  // immutable.add('d');  // ❌ 运行时错误

  // ─────────────────────────────────────────────────────────
  // 2. Set (集合) - 无序，不重复
  // ─────────────────────────────────────────────────────────
  // 类似 Java HashSet

  Set<int> numbers2 = {1, 2, 3, 4, 5};
  var colors = {'红', '绿', '蓝'};  // 类型推断

  // 添加元素
  colors.add('黄');
  colors.addAll(['紫', '白']);
  print(colors);

  // 重复添加无效
  colors.add('红');  // 不会添加，因为已存在
  print(colors);

  // 删除元素
  colors.remove('红');
  print(colors);

  // 集合操作
  Set<int> setA = {1, 2, 3, 4, 5};
  Set<int> setB = {4, 5, 6, 7, 8};

  // 交集
  print('交集: ${setA.intersection(setB)}');  // {4, 5}

  // 并集
  print('并集: ${setA.union(setB)}');  // {1, 2, 3, 4, 5, 6, 7, 8}

  // 差集
  print('差集: ${setA.difference(setB)}');  // {1, 2, 3}

  // ─────────────────────────────────────────────────────────
  // 3. Map (映射) - 键值对
  // ─────────────────────────────────────────────────────────
  // 类似 Java HashMap

  Map<String, int> ages = {
    'Alice': 25,
    'Bob': 30,
    'Charlie': 35,
  };

  var scores = {'语文': 90, '数学': 95, '英语': 88};  // 类型推断

  // 访问元素
  print(ages['Alice']);  // 25
  print(ages.keys);  // (Alice, Bob, Charlie)
  print(ages.values);  // (25, 30, 35)

  // 修改元素
  ages['Alice'] = 26;
  print(ages);

  // 添加元素
  ages['David'] = 40;
  print(ages);

  // 删除元素
  ages.remove('Bob');
  print(ages);

  // 检查键/值
  print(ages.containsKey('Alice'));  // true
  print(ages.containsValue(30));  // false

  // 获取所有键值对
  ages.forEach((name, age) {
    print('$name: $age');
  });

  // ─────────────────────────────────────────────────────────
  // 4. 集合字面量语法
  // ─────────────────────────────────────────────────────────

  // List 字面量
  var list = [1, 2, 3];

  // Set 字面量 (注意: 要显式声明类型)
  var mySet = <int>{1, 2, 3};  // 这是 Set
  var myList = [1, 2, 3];     // 这是 List

  // Map 字面量
  var map = {'key': 'value'};

  // ─────────────────────────────────────────────────────────
  // 5. 展开运算符 (Spread Operator)
  // ─────────────────────────────────────────────────────────
  // Dart 2.3+ 特性

  var list1 = [1, 2, 3];
  var list2 = [4, 5, 6];

  // 合并列表
  var combined = [...list1, ...list2];
  print(combined);  // [1, 2, 3, 4, 5, 6]

  // 条性展开
  bool includeExtra = true;
  var items = [
    'item1',
    'item2',
    if (includeExtra) 'item3',
  ];
  print(items);  // [item1, item2, item3]

  // ─────────────────────────────────────────────────────────
  // 6. 集合推导 (Collection If / For)
  // ─────────────────────────────────────────────────────────

  // List 推导
  var squares = [for (var i = 1; i <= 5; i++) i * i];
  print(squares);  // [1, 4, 9, 16, 25]

  // Set 推导
  var uniqueSquares = {for (var i = 1; i <= 5; i++) i * i};
  print(uniqueSquares);  // {1, 4, 9, 16, 25}

  // Map 推导
  var squareMap = {for (var i = 1; i <= 5; i++) i: i * i};
  print(squareMap);  // {1: 1, 2: 4, 3: 9, 4: 16, 5: 25}

  // ─────────────────────────────────────────────────────────
  // 练习
  // ─────────────────────────────────────────────────────────
  // 1. 创建一个 List，添加 5 个学生名字，然后删除第 3 个
  //
  // 2. 创建两个 Set，求它们的交集、并集、差集
  //
  // 3. 创建一个 Map 存储学生成绩，计算平均分
  //
  // 4. 使用展开运算符合并两个列表
  //
  // 5. 使用集合推导创建一个包含 1-10 偶数的 List

  // 你的代码写在这里:

}
