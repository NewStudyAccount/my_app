import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Day 3 练习测试', () {
    // ─────────────────────────────────────────────────────────
    // 01_classes.dart 练习
    // ─────────────────────────────────────────────────────────

    test('练习 1: Rectangle 类', () {
      // 测试: 创建一个 Rectangle 类
      //       - 属性: width, height (double)
      //       - 构造函数: Rectangle(this.width, this.height)
      //       - 命名构造函数: Rectangle.square(double size) 创建正方形
      //       - Getter: area (计算面积)
      //       - Getter: perimeter (计算周长)

      // 取消注释并实现类:
      // class Rectangle {
      //   double width;
      //   double height;
      //
      //   Rectangle(this.width, this.height);
      //
      //   Rectangle.square(double size)
      //       : width = size,
      //         height = size;
      //
      //   double get area => width * height;
      //   double get perimeter => 2 * (width + height);
      // }

      // var rect = Rectangle(4, 6);
      // expect(rect.area, equals(24.0));
      // expect(rect.perimeter, equals(20.0));
      //
      // var square = Rectangle.square(5);
      // expect(square.area, equals(25.0));
      // expect(square.perimeter, equals(20.0));

      expect(true, isTrue, reason: '请完成练习后取消注释上面的代码');
    });

    test('练习 2: BankAccount 类', () {
      // 测试: 创建一个 BankAccount 类
      //       - 属性: owner (String), _balance (double, 私有)
      //       - 构造函数: BankAccount(this.owner, this._balance)
      //       - 命名构造函数: BankAccount.empty(String owner) 余额为0
      //       - 方法: deposit(double amount) 存款
      //       - 方法: withdraw(double amount) 取款
      //       - Getter: balance (只读)

      // 取消注释并实现类:
      // class BankAccount {
      //   String owner;
      //   double _balance;
      //
      //   BankAccount(this.owner, this._balance);
      //
      //   BankAccount.empty(String owner)
      //       : owner = owner,
      //         _balance = 0;
      //
      //   double get balance => _balance;
      //
      //   void deposit(double amount) {
      //     if (amount > 0) {
      //       _balance += amount;
      //     }
      //   }
      //
      //   bool withdraw(double amount) {
      //     if (amount > 0 && amount <= _balance) {
      //       _balance -= amount;
      //       return true;
      //     }
      //     return false;
      //   }
      // }

      // var account = BankAccount.empty('Alice');
      // expect(account.owner, equals('Alice'));
      // expect(account.balance, equals(0.0));
      //
      // account.deposit(100);
      // expect(account.balance, equals(100.0));
      //
      // expect(account.withdraw(30), isTrue);
      // expect(account.balance, equals(70.0));
      //
      // expect(account.withdraw(100), isFalse);
      // expect(account.balance, equals(70.0));

      expect(true, isTrue, reason: '请完成练习后取消注释上面的代码');
    });

    // ─────────────────────────────────────────────────────────
    // 02_inheritance.dart 练习
    // ─────────────────────────────────────────────────────────

    test('练习 3: Animal 类层次结构', () {
      // 测试: 创建一个 Animal 类层次结构
      //       - 抽象类 Animal: name, speak(), move()
      //       - Bird extends Animal: fly()
      //       - Fish extends Animal: swim()

      // 取消注释并实现:
      // abstract class Animal {
      //   String name;
      //   Animal(this.name);
      //   void speak();
      //   void move();
      // }
      //
      // class Bird extends Animal {
      //   Bird(String name) : super(name);
      //
      //   @override
      //   void speak() => print('$name 啾啾叫');
      //
      //   @override
      //   void move() => print('$name 飞翔');
      //
      //   void fly() => print('$name 在高空飞行');
      // }
      //
      // class Fish extends Animal {
      //   Fish(String name) : super(name);
      //
      //   @override
      //   void speak() => print('$name 咕噜咕噜');
      //
      //   @override
      //   void move() => print('$name 游动');
      //
      //   void swim() => print('$name 在水中游泳');
      // }

      // var bird = Bird('小鸟');
      // expect(bird.name, equals('小鸟'));
      // bird.speak();
      // bird.fly();
      //
      // var fish = Fish('小鱼');
      // expect(fish.name, equals('小鱼'));
      // fish.swim();

      expect(true, isTrue, reason: '请完成练习后取消注释上面的代码');
    });

    test('练习 4: Payment 接口', () {
      // 测试: 创建一个 Payment 接口
      //       - 方法: pay(double amount)
      //       - 实现: CreditCard, Alipay, WechatPay

      // 取消注释并实现:
      // abstract class Payment {
      //   bool pay(double amount);
      // }
      //
      // class CreditCard implements Payment {
      //   String cardNumber;
      //   CreditCard(this.cardNumber);
      //
      //   @override
      //   bool pay(double amount) {
      //     print('信用卡 $cardNumber 支付 $amount 元');
      //     return true;
      //   }
      // }
      //
      // class Alipay implements Payment {
      //   String account;
      //   Alipay(this.account);
      //
      //   @override
      //   bool pay(double amount) {
      //     print('支付宝 $account 支付 $amount 元');
      //     return true;
      //   }
      // }
      //
      // class WechatPay implements Payment {
      //   String openId;
      //   WechatPay(this.openId);
      //
      //   @override
      //   bool pay(double amount) {
      //     print('微信支付 $openId 支付 $amount 元');
      //     return true;
      //   }
      // }

      // var creditCard = CreditCard('1234-5678-9012-3456');
      // expect(creditCard.pay(100), isTrue);
      //
      // var alipay = Alipay('alice@example.com');
      // expect(alipay.pay(50), isTrue);
      //
      // var wechat = WechatPay('wx123456');
      // expect(wechat.pay(30), isTrue);

      expect(true, isTrue, reason: '请完成练习后取消注释上面的代码');
    });

    test('练习 5: Vehicle 类层次结构', () {
      // 测试: 创建一个 Vehicle 类层次结构
      //       - 抽象类 Vehicle: brand, start(), stop()
      //       - Car extends Vehicle: doors 属性
      //       - Motorcycle extends Vehicle: hasSidecar 属性

      // 取消注释并实现:
      // abstract class Vehicle {
      //   String brand;
      //   Vehicle(this.brand);
      //   void start();
      //   void stop();
      // }
      //
      // class Car extends Vehicle {
      //   int doors;
      //   Car(String brand, this.doors) : super(brand);
      //
      //   @override
      //   void start() => print('$brand 汽车启动，有$doors个门');
      //
      //   @override
      //   void stop() => print('$brand 汽车停止');
      // }
      //
      // class Motorcycle extends Vehicle {
      //   bool hasSidecar;
      //   Motorcycle(String brand, this.hasSidecar) : super(brand);
      //
      //   @override
      //   void start() => print('$brand 摩托车启动${hasSidecar ? '，有边车' : ''}');
      //
      //   @override
      //   void stop() => print('$brand 摩托车停止');
      // }

      // var car = Car('丰田', 4);
      // expect(car.brand, equals('丰田'));
      // expect(car.doors, equals(4));
      // car.start();
      //
      // var motorcycle = Motorcycle('本田', false);
      // expect(motorcycle.hasSidecar, isFalse);
      // motorcycle.start();

      expect(true, isTrue, reason: '请完成练习后取消注释上面的代码');
    });

    // ─────────────────────────────────────────────────────────
    // 03_mixins.dart 练习
    // ─────────────────────────────────────────────────────────

    test('练习 6: Product 类使用 Mixin', () {
      // 测试: 创建以下 Mixin:
      //       - Printable: printInfo()
      //       - Serializable: toJson(), fromJson()
      //       - Cacheable: cache(), clearCache()
      //
      //       创建一个 Product 类，使用这些 Mixin:
      //       - 属性: name, price, description

      // 取消注释并实现:
      // mixin Printable {
      //   void printInfo();
      // }
      //
      // mixin Serializable {
      //   Map<String, dynamic> toJson();
      // }
      //
      // mixin Cacheable {
      //   void cache();
      //   void clearCache();
      // }
      //
      // class Product with Printable, Serializable, Cacheable {
      //   String name;
      //   double price;
      //   String description;
      //
      //   Product(this.name, this.price, this.description);
      //
      //   @override
      //   void printInfo() {
      //     print('Product: $name, Price: $price');
      //   }
      //
      //   @override
      //   Map<String, dynamic> toJson() {
      //     return {'name': name, 'price': price, 'description': description};
      //   }
      //
      //   @override
      //   void cache() {
      //     print('Caching product: $name');
      //   }
      //
      //   @override
      //   void clearCache() {
      //     print('Clearing cache for: $name');
      //   }
      // }

      // var product = Product('iPhone', 999.99, '智能手机');
      // expect(product.name, equals('iPhone'));
      // expect(product.price, equals(999.99));
      //
      // product.printInfo();
      // expect(product.toJson(), contains('name'));
      //
      // product.cache();
      // product.clearCache();

      expect(true, isTrue, reason: '请完成练习后取消注释上面的代码');
    });

    test('练习 7: Logger Mixin with on 限制', () {
      // 测试: 创建一个 Logger Mixin:
      //       - 方法: logInfo(), logWarning(), logError()
      //       - 使用 on 限制只能用于 BaseService 子类
      //       - 创建 UserService 和 ProductService 使用它

      // 取消注释并实现:
      // abstract class BaseService {
      //   String serviceName;
      //   BaseService(this.serviceName);
      // }
      //
      // mixin Logger on BaseService {
      //   void logInfo(String message) {
      //     print('[INFO] [$serviceName] $message');
      //   }
      //
      //   void logWarning(String message) {
      //     print('[WARNING] [$serviceName] $message');
      //   }
      //
      //   void logError(String message) {
      //     print('[ERROR] [$serviceName] $message');
      //   }
      // }
      //
      // class UserService extends BaseService with Logger {
      //   UserService() : super('UserService');
      //
      //   void getUser(int id) {
      //     logInfo('Getting user $id');
      //   }
      // }
      //
      // class ProductService extends BaseService with Logger {
      //   ProductService() : super('ProductService');
      //
      //   void getProduct(int id) {
      //     logInfo('Getting product $id');
      //   }
      // }

      // var userService = UserService();
      // userService.logInfo('Test');
      // userService.getUser(1);
      //
      // var productService = ProductService();
      // productService.logWarning('Low stock');
      // productService.getProduct(42);

      expect(true, isTrue, reason: '请完成练习后取消注释上面的代码');
    });
  });
}
