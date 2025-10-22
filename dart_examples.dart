// ...existing code...

// Demonstrates Encapsulation, Inheritance, Polymorphism, Abstraction

// Abstraction: abstract class with abstract method(s)
abstract class Animal {
  String name;
  Animal(this.name);
  void speak(); // abstract method
  String info() => 'Animal: $name';
}

// Inheritance + Polymorphism: subclasses override speak()
class Dog extends Animal {
  Dog(String name) : super(name);
  @override
  void speak() => print('$name barks: Woof!');
}

class Cat extends Animal {
  Cat(String name) : super(name);
  @override
  void speak() => print('$name meows: Meow!');
}

// Encapsulation: private fields with controlled access
class BankAccount {
  String _owner;         // private
  double _balance;       // private

  BankAccount(this._owner, [this._balance = 0.0]);

  String get owner => _owner;         // read-only public accessor
  double get balance => _balance;

  void deposit(double amount) {
    if (amount <= 0) throw ArgumentError('Deposit must be positive');
    _balance += amount;
  }

  bool withdraw(double amount) {
    if (amount <= 0) throw ArgumentError('Withdrawal must be positive');
    if (amount > _balance) return false; // insufficient funds
    _balance -= amount;
    return true;
  }

  @override
  String toString() => 'BankAccount(owner: $_owner, balance: $_balance)';
}

// Additional abstraction example: Shape
abstract class Shape {
  double area();
}

class Rectangle extends Shape {
  double width, height;
  Rectangle(this.width, this.height);
  @override
  double area() => width * height;
}

class Circle extends Shape {
  double radius;
  Circle(this.radius);
  @override
  double area() => 3.141592653589793 * radius * radius;
}

void main() {
  // Encapsulation usage
  var acct = BankAccount('A. Kanyi', 100.0);
  acct.deposit(50);
  var success = acct.withdraw(30);
  print(acct); // BankAccount(owner: A. Kanyi, balance: 120.0)
  print('Withdrawal success: $success');

  // Inheritance + Polymorphism usage
  List<Animal> pets = [Dog('Rex'), Cat('Mimi')];
  for (var pet in pets) {
    print(pet.info()); // inherited method
    pet.speak();        // polymorphic call -> subclass implementation
  }

  // Abstraction usage with Shape
  List<Shape> shapes = [Rectangle(3, 4), Circle(2)];
  for (var s in shapes) {
    print('Area: ${s.area()}');
  }
}