// ═══════════════════════════════════════════════════════════════
// Week 2 - Day 10: 本地存储 (SharedPreferences)
// ═══════════════════════════════════════════════════════════════
//
// SharedPreferences 用于存储简单的键值对数据
// 适用于: 用户设置、配置信息、简单状态
//
// ═══════════════════════════════════════════════════════════════

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

// ─────────────────────────────────────────────────────────
// 1. 存储服务类
// ─────────────────────────────────────────────────────────

class StorageService {
  static SharedPreferences? _prefs;

  // 初始化
  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // 保存字符串
  static Future<bool> saveString(String key, String value) async {
    return await _prefs!.setString(key, value);
  }

  // 读取字符串
  static String? getString(String key) {
    return _prefs!.getString(key);
  }

  // 保存整数
  static Future<bool> saveInt(String key, int value) async {
    return await _prefs!.setInt(key, value);
  }

  // 读取整数
  static int? getInt(String key) {
    return _prefs!.getInt(key);
  }

  // 保存布尔值
  static Future<bool> saveBool(String key, bool value) async {
    return await _prefs!.setBool(key, value);
  }

  // 读取布尔值
  static bool? getBool(String key) {
    return _prefs!.getBool(key);
  }

  // 保存双精度浮点数
  static Future<bool> saveDouble(String key, double value) async {
    return await _prefs!.setDouble(key, value);
  }

  // 读取双精度浮点数
  static double? getDouble(String key) {
    return _prefs!.getDouble(key);
  }

  // 保存字符串列表
  static Future<bool> saveStringList(String key, List<String> value) async {
    return await _prefs!.setStringList(key, value);
  }

  // 读取字符串列表
  static List<String> getStringList(String key) {
    return _prefs!.getStringList(key) ?? [];
  }

  // 保存 JSON 对象
  static Future<bool> saveJson(String key, Map<String, dynamic> value) async {
    return await _prefs!.setString(key, jsonEncode(value));
  }

  // 读取 JSON 对象
  static Map<String, dynamic>? getJson(String key) {
    final String? jsonString = _prefs!.getString(key);
    if (jsonString != null) {
      return jsonDecode(jsonString) as Map<String, dynamic>;
    }
    return null;
  }

  // 保存 JSON 列表
  static Future<bool> saveJsonList(
      String key, List<Map<String, dynamic>> value) async {
    return await _prefs!.setString(key, jsonEncode(value));
  }

  // 读取 JSON 列表
  static List<Map<String, dynamic>> getJsonList(String key) {
    final String? jsonString = _prefs!.getString(key);
    if (jsonString != null) {
      final List<dynamic> jsonList = jsonDecode(jsonString);
      return jsonList.cast<Map<String, dynamic>>();
    }
    return [];
  }

  // 删除指定键
  static Future<bool> remove(String key) async {
    return await _prefs!.remove(key);
  }

  // 清除所有数据
  static Future<bool> clear() async {
    return await _prefs!.clear();
  }

  // 检查键是否存在
  static bool containsKey(String key) {
    return _prefs!.containsKey(key);
  }

  // 获取所有键
  static Set<String> getKeys() {
    return _prefs!.getKeys();
  }
}

// ─────────────────────────────────────────────────────────
// 2. 用户设置示例
// ─────────────────────────────────────────────────────────

class UserSettings {
  String username;
  String email;
  bool isDarkMode;
  double fontSize;
  String language;

  UserSettings({
    this.username = '',
    this.email = '',
    this.isDarkMode = false,
    this.fontSize = 16.0,
    this.language = 'zh',
  });

  // 从存储加载
  static Future<UserSettings> load() async {
    return UserSettings(
      username: StorageService.getString('username') ?? '',
      email: StorageService.getString('email') ?? '',
      isDarkMode: StorageService.getBool('isDarkMode') ?? false,
      fontSize: StorageService.getDouble('fontSize') ?? 16.0,
      language: StorageService.getString('language') ?? 'zh',
    );
  }

  // 保存到存储
  Future<void> save() async {
    await StorageService.saveString('username', username);
    await StorageService.saveString('email', email);
    await StorageService.saveBool('isDarkMode', isDarkMode);
    await StorageService.saveDouble('fontSize', fontSize);
    await StorageService.saveString('language', language);
  }
}

// ─────────────────────────────────────────────────────────
// 3. 设置页面
// ─────────────────────────────────────────────────────────

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  UserSettings _settings = UserSettings();
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final settings = await UserSettings.load();
    setState(() {
      _settings = settings;
      _isLoading = false;
    });
  }

  Future<void> _saveSettings() async {
    await _settings.save();
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('设置已保存')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('设置'),
        actions: [
          IconButton(
            icon: const Icon(Icons.save),
            onPressed: _saveSettings,
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // 用户信息
          const Text(
            '用户信息',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          TextField(
            decoration: const InputDecoration(
              labelText: '用户名',
              border: OutlineInputBorder(),
            ),
            controller: TextEditingController(text: _settings.username),
            onChanged: (value) => _settings.username = value,
          ),
          const SizedBox(height: 16),
          TextField(
            decoration: const InputDecoration(
              labelText: '邮箱',
              border: OutlineInputBorder(),
            ),
            controller: TextEditingController(text: _settings.email),
            onChanged: (value) => _settings.email = value,
          ),
          const SizedBox(height: 24),

          // 显示设置
          const Text(
            '显示设置',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          SwitchListTile(
            title: const Text('深色模式'),
            value: _settings.isDarkMode,
            onChanged: (value) {
              setState(() {
                _settings.isDarkMode = value;
              });
            },
          ),
          const SizedBox(height: 8),
          const Text('字体大小:'),
          Slider(
            value: _settings.fontSize,
            min: 12,
            max: 24,
            divisions: 12,
            label: '${_settings.fontSize.toStringAsFixed(0)}px',
            onChanged: (value) {
              setState(() {
                _settings.fontSize = value;
              });
            },
          ),
          const SizedBox(height: 24),

          // 语言设置
          const Text(
            '语言设置',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            decoration: const InputDecoration(
              labelText: '语言',
              border: OutlineInputBorder(),
            ),
            value: _settings.language,
            items: const [
              DropdownMenuItem(value: 'zh', child: Text('中文')),
              DropdownMenuItem(value: 'en', child: Text('English')),
              DropdownMenuItem(value: 'ja', child: Text('日本語')),
            ],
            onChanged: (value) {
              setState(() {
                _settings.language = value ?? 'zh';
              });
            },
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────
// 4. 数据持久化示例
// ─────────────────────────────────────────────────────────

class NotesStorageDemo extends StatefulWidget {
  const NotesStorageDemo({super.key});

  @override
  State<NotesStorageDemo> createState() => _NotesStorageDemoState();
}

class _NotesStorageDemoState extends State<NotesStorageDemo> {
  List<Map<String, dynamic>> _notes = [];
  final _titleController = TextEditingController();
  final _contentController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadNotes();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  // 加载笔记
  Future<void> _loadNotes() async {
    final notes = StorageService.getJsonList('notes');
    setState(() {
      _notes = notes;
    });
  }

  // 保存笔记
  Future<void> _saveNotes() async {
    await StorageService.saveJsonList('notes', _notes);
  }

  // 添加笔记
  void _addNote() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('添加笔记'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: '标题',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _contentController,
              decoration: const InputDecoration(
                labelText: '内容',
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('取消'),
          ),
          ElevatedButton(
            onPressed: () {
              if (_titleController.text.isNotEmpty) {
                setState(() {
                  _notes.add({
                    'title': _titleController.text,
                    'content': _contentController.text,
                    'createdAt': DateTime.now().toIso8601String(),
                  });
                });
                _saveNotes();
                _titleController.clear();
                _contentController.clear();
                Navigator.pop(context);
              }
            },
            child: const Text('保存'),
          ),
        ],
      ),
    );
  }

  // 删除笔记
  void _deleteNote(int index) {
    setState(() {
      _notes.removeAt(index);
    });
    _saveNotes();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  '笔记存储',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                ElevatedButton.icon(
                  onPressed: _addNote,
                  icon: const Icon(Icons.add),
                  label: const Text('添加'),
                ),
              ],
            ),
            const SizedBox(height: 16),

            if (_notes.isEmpty)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(32),
                  child: Text('暂无笔记', style: TextStyle(color: Colors.grey)),
                ),
              )
            else
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _notes.length,
                itemBuilder: (context, index) {
                  final note = _notes[index];
                  return ListTile(
                    title: Text(note['title'] as String),
                    subtitle: Text(
                      note['content'] as String,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => _deleteNote(index),
                    ),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────
// 5. 演示页面
// ─────────────────────────────────────────────────────────

class StorageDemoPage extends StatelessWidget {
  const StorageDemoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('本地存储')),
      body: ListView(
        children: [
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'SharedPreferences 本地存储',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ),

          // 设置页面入口
          Card(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            child: ListTile(
              leading: const Icon(Icons.settings, size: 40, color: Colors.blue),
              title: const Text('设置页面',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: const Text('用户设置持久化'),
              trailing: const Icon(Icons.arrow_forward),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => const SettingsPage()),
              ),
            ),
          ),

          // 笔记存储演示
          const NotesStorageDemo(),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────
// 练习
// ─────────────────────────────────────────────────────────
// 1. 创建一个收藏功能:
//    - 显示商品列表
//    - 可以收藏/取消收藏
//    - 收藏状态持久化
//
// 2. 创建一个历史记录:
//    - 记录用户的搜索历史
//    - 显示历史列表
//    - 可以清空历史
//
// 3. 创建一个用户配置:
//    - 保存用户偏好设置
//    - 应用启动时加载
//    - 修改后自动保存

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await StorageService.init();

  runApp(const MaterialApp(
    home: StorageDemoPage(),
  ));
}
