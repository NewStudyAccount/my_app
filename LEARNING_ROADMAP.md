# Flutter 学习路线图

## 学习目标

- **目标平台**: 优先 Web，最终全平台
- **编程背景**: Java 开发者
- **学习模式**: 混合模式（概念讲解 + 代码示例 + 小练习）

---

## 总体学习路线

```
Week 1:  Dart 语法速通 (2-3天) ✅ 已完成
         ├─ 变量、函数、类、List/Map
         └─ 异步编程基础

Week 2:  待办事项应用 (Todo App)
         ├─ Widget 基础
         ├─ 状态管理 (setState)
         └─ 本地存储 (SharedPreferences)

Week 3:  笔记应用 (Notes App)
         ├─ 路由 (go_router)
         ├─ 网络请求 (dio)
         └─ 状态管理进阶 (Provider)

Week 4:  天气应用 (Weather App)
         ├─ API 集成
         ├─ 错误处理
         └─ 响应式布局

Week 5-6: 全平台适配
          ├─ Web 优化
          ├─ 响应式设计
          └─ 发布流程
```

---

## Week 1: Dart 语法速通 ✅ 已完成

### Day 1: 基础类型 & 变量 ✅

| 文件 | 主题 | 状态 |
|------|------|------|
| `lib/learn/day1_basics/01_variables.dart` | 变量声明与类型推断 | ✅ 已完成 |
| `lib/learn/day1_basics/02_null_safety.dart` | 可空类型与空安全 | ✅ 已完成 |
| `lib/learn/day1_basics/03_strings.dart` | 字符串操作 | ✅ 已完成 |

### Day 2: 函数 & 控制流 ✅

| 文件 | 主题 | 状态 |
|------|------|------|
| `lib/learn/day2_functions/01_functions.dart` | 函数定义 | ✅ 已完成 |
| `lib/learn/day2_functions/02_named_params.dart` | 命名参数 | ✅ 已完成 |
| `lib/learn/day2_functions/03_control_flow.dart` | 控制流 | ✅ 已完成 |

### Day 3: 类 & 面向对象 ✅

| 文件 | 主题 | 状态 |
|------|------|------|
| `lib/learn/day3_classes/01_classes.dart` | 类 & 构造函数 | ✅ 已完成 |
| `lib/learn/day3_classes/02_inheritance.dart` | 继承 & 多态 | ✅ 已完成 |
| `lib/learn/day3_classes/03_mixins.dart` | mixin | ✅ 已完成 |

### Day 4: 集合 & 函数式编程 ✅

| 文件 | 主题 | 状态 |
|------|------|------|
| `lib/learn/day4_collections/01_collections.dart` | List, Set, Map | ✅ 已完成 |
| `lib/learn/day4_collections/02_operations.dart` | 集合操作 | ✅ 已完成 |
| `lib/learn/day4_collections/03_functional.dart` | 函数式编程 | ✅ 已完成 |

### Day 5: 异步编程 ✅

| 文件 | 主题 | 状态 |
|------|------|------|
| `lib/learn/day5_async/01_futures.dart` | Future | ✅ 已完成 |
| `lib/learn/day5_async/02_async_await.dart` | async/await | ✅ 已完成 |
| `lib/learn/day5_async/03_streams.dart` | Stream | ✅ 已完成 |

---

## Week 2: 待办事项应用 (Todo App)

### 学习目标

通过构建一个完整的待办事项应用，掌握 Flutter 基础开发技能。

### 学习内容

#### 6.1 Widget 基础

| 文件 | 主题 | 状态 |
|------|------|------|
| `lib/learn/week2/01_widgets.dart` | StatelessWidget & StatefulWidget | ⏳ 待创建 |
| `lib/learn/week2/02_layouts.dart` | 布局系统 (Row, Column, ListView) | ⏳ 待创建 |
| `lib/learn/week2/03_navigation.dart` | 页面导航 | ⏳ 待创建 |

**关键概念:**
- StatelessWidget vs StatefulWidget
- Widget 树与 Element 树
- 常用 Widget: Text, Container, Row, Column, ListView
- 布局 Widget: Padding, Center, Align, Expanded, Flexible

#### 6.2 状态管理

| 文件 | 主题 | 状态 |
|------|------|------|
| `lib/learn/week2/04_state.dart` | setState 基础 | ⏳ 待创建 |
| `lib/learn/week2/05_state_lift.dart` | 状态提升 | ⏳ 待创建 |

**关键概念:**
- setState 工作原理
- 状态管理最佳实践
- 状态提升 (Lifting State Up)
- 状态不可变性

#### 6.3 本地存储

| 文件 | 主题 | 状态 |
|------|------|------|
| `lib/learn/week2/06_storage.dart` | SharedPreferences | ⏳ 待创建 |

**关键概念:**
- SharedPreferences 简介
- 数据持久化
- JSON 序列化/反序列化

#### 6.4 实战项目: Todo App

| 文件 | 主题 | 状态 |
|------|------|------|
| `lib/learn/week2/todo_app/main.dart` | 应用入口 | ⏳ 待创建 |
| `lib/learn/week2/todo_app/models/todo.dart` | Todo 数据模型 | ⏳ 待创建 |
| `lib/learn/week2/todo_app/screens/todo_list.dart` | 主屏幕 | ⏳ 待创建 |
| `lib/learn/week2/todo_app/widgets/todo_item.dart` | 待办项组件 | ⏳ 待创建 |
| `lib/learn/week2/todo_app/widgets/add_todo.dart` | 添加待办对话框 | ⏳ 待创建 |
| `lib/learn/week2/todo_app/services/storage.dart` | 存储服务 | ⏳ 待创建 |

**项目功能:**
- ✅ 添加待办事项
- ✅ 标记完成/未完成
- ✅ 删除待办事项
- ✅ 编辑待办事项
- ✅ 筛选功能 (全部/已完成/未完成)
- ✅ 本地存储持久化

---

## Week 2 学习计划详细

### Day 6: Widget 基础 (01_widgets.dart)

```
┌─────────────────────────────────────────────────────────────┐
│   StatelessWidget vs StatefulWidget                         │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│   StatelessWidget              StatefulWidget                │
│   ─────────────────────────────────────────────            │
│   - 无状态                     - 有状态                      │
│   - 不可变                     - 可变                        │
│   - 创建后不改变               - 可以动态更新                 │
│   - 适用于静态 UI              - 适用于交互式 UI              │
│                                                             │
│   例: Text, Icon               例: Checkbox, TextField       │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

**代码示例:**
```dart
// StatelessWidget
class MyStatelessWidget extends StatelessWidget {
  final String title;

  const MyStatelessWidget({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(title);
  }
}

// StatefulWidget
class MyStatefulWidget extends StatefulWidget {
  @override
  _MyStatefulWidgetState createState() => _MyStatefulWidgetState();
}

class _MyStatefulWidgetState extends State<MyStatefulWidget> {
  int _count = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('Count: $_count'),
        ElevatedButton(
          onPressed: () {
            setState(() {
              _count++;
            });
          },
          child: Text('Increment'),
        ),
      ],
    );
  }
}
```

### Day 7: 布局系统 (02_layouts.dart)

```
┌─────────────────────────────────────────────────────────────┐
│   Flutter 布局系统                                           │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│   线性布局:                                                  │
│   ├─ Row (水平)                                             │
│   └─ Column (垂直)                                          │
│                                                             │
│   弹性布局:                                                  │
│   ├─ Flex                                                   │
│   ├─ Expanded                                               │
│   └─ Flexible                                               │
│                                                             │
│   层叠布局:                                                  │
│   ├─ Stack                                                  │
│   └─ Positioned                                             │
│                                                             │
│   列表布局:                                                  │
│   ├─ ListView                                               │
│   └─ GridView                                               │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

**代码示例:**
```dart
// Row 布局
Row(
  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
  children: [
    Icon(Icons.star),
    Icon(Icons.star),
    Icon(Icons.star),
  ],
)

// Column 布局
Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text('Title'),
    Text('Subtitle'),
    ElevatedButton(onPressed: () {}, child: Text('Button')),
  ],
)

// ListView 布局
ListView.builder(
  itemCount: 10,
  itemBuilder: (context, index) {
    return ListTile(
      title: Text('Item $index'),
    );
  },
)
```

### Day 8: 页面导航 (03_navigation.dart)

**代码示例:**
```dart
// 基本导航
Navigator.push(
  context,
  MaterialPageRoute(builder: (context) => SecondScreen()),
);

// 返回
Navigator.pop(context);

// 命名路由
Navigator.pushNamed(context, '/second');

// 传递数据
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => DetailScreen(data: 'Hello'),
  ),
);
```

### Day 9: 状态管理 (04_state.dart, 05_state_lift.dart)

```
┌─────────────────────────────────────────────────────────────┐
│   setState 工作流程                                          │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│   用户交互 (点击按钮)                                        │
│          ↓                                                  │
│   调用 setState(() { ... })                                 │
│          ↓                                                  │
│   更新状态变量                                               │
│          ↓                                                  │
│   触发 Widget 重建                                           │
│          ↓                                                  │
│   UI 更新                                                    │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

**状态提升示例:**
```dart
// 父组件管理状态
class ParentWidget extends StatefulWidget {
  @override
  _ParentWidgetState createState() => _ParentWidgetState();
}

class _ParentWidgetState extends State<ParentWidget> {
  bool _isActive = false;

  void _handleToggle(bool value) {
    setState(() {
      _isActive = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ChildWidget(
          isActive: _isActive,
          onToggle: _handleToggle,
        ),
        Text('Active: $_isActive'),
      ],
    );
  }
}

// 子组件接收回调
class ChildWidget extends StatelessWidget {
  final bool isActive;
  final Function(bool) onToggle;

  const ChildWidget({
    required this.isActive,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Switch(
      value: isActive,
      onChanged: onToggle,
    );
  }
}
```

### Day 10: 本地存储 (06_storage.dart)

**代码示例:**
```dart
import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  // 保存数据
  static Future<void> saveData(String key, String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(key, value);
  }

  // 读取数据
  static Future<String?> getData(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(key);
  }

  // 保存列表
  static Future<void> saveList(String key, List<String> value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(key, value);
  }

  // 读取列表
  static Future<List<String>> getList(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(key) ?? [];
  }
}
```

### Day 11-12: 实战项目 Todo App

**项目结构:**
```
todo_app/
├─ lib/
│  ├─ main.dart                    // 应用入口
│  ├─ models/
│  │  └─ todo.dart                 // Todo 数据模型
│  ├─ screens/
│  │  └─ todo_list_screen.dart     // 主屏幕
│  ├─ widgets/
│  │  ├─ todo_item.dart            // 单个待办项
│  │  └─ add_todo_dialog.dart      // 添加待办对话框
│  └─ services/
│     └─ storage_service.dart      // 本地存储服务
└─ pubspec.yaml
```

**核心代码:**
```dart
// Todo 模型
class Todo {
  final String id;
  String title;
  String? description;
  bool isCompleted;
  DateTime createdAt;

  Todo({
    required this.id,
    required this.title,
    this.description,
    this.isCompleted = false,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'description': description,
    'isCompleted': isCompleted,
    'createdAt': createdAt.toIso8601String(),
  };

  factory Todo.fromJson(Map<String, dynamic> json) => Todo(
    id: json['id'],
    title: json['title'],
    description: json['description'],
    isCompleted: json['isCompleted'],
    createdAt: DateTime.parse(json['createdAt']),
  );
}
```

---

## Java → Dart 快速映射

| Java | Dart | 说明 |
|------|------|------|
| `String name = "hello";` | `String name = "hello";` | 完全相同 |
| `final String name;` | `final String name;` | 完全相同 |
| `var name = "hello";` | `var name = "hello";` | 完全相同 |
| `int` / `long` | `int` | Dart 没有 long |
| `double` / `float` | `double` | Dart 没有 float |
| `boolean` | `bool` | 完全相同 |
| `char` | `String` | Dart 没有 char |
| `null` | `null` | Dart 有空安全 |
| `a.equals(b)` | `a == b` | Dart 自动调用 equals |
| `String.format()` | `"$variable"` | Dart 字符串插值 |
| `Optional<T>` | `T?` | Dart 可空类型 |
| `CompletableFuture<T>` | `Future<T>` | 类似概念 |
| `Stream<T>` | `Stream<T>` | 类似概念 |

---

## 学习项目结构

```
my_app/
├─ lib/
│  ├─ main.dart                    // Flutter 应用入口
│  └─ learn/                       // 学习目录
│     ├─ main.dart                 // 学习应用入口
│     ├─ day1_basics/              // Day 1: 基础类型 ✅
│     ├─ day2_functions/           // Day 2: 函数 ✅
│     ├─ day3_classes/             // Day 3: 类 ✅
│     ├─ day4_collections/         // Day 4: 集合 ✅
│     ├─ day5_async/               // Day 5: 异步 ✅
│     └─ week2/                    // Week 2: Todo App
│        ├─ 01_widgets.dart        // Widget 基础
│        ├─ 02_layouts.dart        // 布局系统
│        ├─ 03_navigation.dart     // 页面导航
│        ├─ 04_state.dart          // setState 基础
│        ├─ 05_state_lift.dart     // 状态提升
│        ├─ 06_storage.dart        // 本地存储
│        └─ todo_app/              // 实战项目
└─ test/
   └─ learn/                       // 练习测试
      ├─ day1_exercises.dart ✅
      ├─ day2_exercises.dart ✅
      ├─ day3_exercises.dart ✅
      ├─ day4_exercises.dart ✅
      ├─ day5_exercises.dart ✅
      └─ week2_exercises.dart      // Week 2 练习
```

---

## 学习流程

每天的学习流程:

```
1. 阅读概念讲解 (注释形式)
   ↓
2. 看代码示例
   ↓
3. 完成练习 (在文件底部写代码)
   ↓
4. 运行测试验证
   ↓
5. 疑问随时问我
```

---

## 运行命令

```bash
# 运行学习示例
dart run lib/learn/day1_basics/01_variables.dart

# 运行练习测试
flutter test test/learn/day1_exercises.dart

# 运行 Flutter 应用
flutter run -d chrome  # Web
flutter run -d windows  # Windows
```

---

## 学习检查清单

### Week 1 ✅ 已完成
- [x] Day 1: 基础类型 & 变量
- [x] Day 2: 函数 & 控制流
- [x] Day 3: 类 & 面向对象
- [x] Day 4: 集合 & 函数式编程
- [x] Day 5: 异步编程

### Week 2: 待办事项应用
- [ ] Day 6: Widget 基础 (StatelessWidget, StatefulWidget)
- [ ] Day 7: 布局系统 (Row, Column, ListView)
- [ ] Day 8: 页面导航 (Navigator)
- [ ] Day 9: 状态管理 (setState, 状态提升)
- [ ] Day 10: 本地存储 (SharedPreferences)
- [ ] Day 11-12: 实战项目 Todo App

### Week 3: 笔记应用
- [ ] 路由 (go_router)
- [ ] 网络请求 (dio)
- [ ] 状态管理进阶 (Provider)

### Week 4: 天气应用
- [ ] API 集成
- [ ] 错误处理
- [ ] 响应式布局

### Week 5-6: 全平台适配
- [ ] Web 优化
- [ ] 响应式设计
- [ ] 发布流程

---

## 学习资源

- [Dart 官方文档](https://dart.dev/language)
- [Flutter 官方文档](https://docs.flutter.dev)
- [Dart 语法速查](https://dart.dev/language/cheatsheet)
- [Flutter Widget 目录](https://docs.flutter.dev/ui/widgets)
- [Flutter 布局教程](https://docs.flutter.dev/ui/layout)
- [Flutter 状态管理](https://docs.flutter.dev/data-and-backend/state-mgmt)

---

*最后更新: 2026-05-27*
