// Mixins — reuse behaviour without single-inheritance.
// Run: dart run bin/mixins.dart

void main() {
  Dog()
    ..name = 'Rex'
    ..eat()
    ..bark()
    ..walk();
  print('-----');
  Duck()
    ..name = 'Donald'
    ..eat()
    ..swim()
    ..fly();
}

class Animal {
  String name = '';
  void eat() => print('$name is eating');
}

mixin Walker {
  String get name;
  void walk() => print('$name walks');
}

mixin Swimmer {
  String get name;
  void swim() => print('$name swims');
}

mixin Flyer {
  String get name;
  void fly() => print('$name flies');
}

class Dog extends Animal with Walker {
  void bark() => print('$name: woof');
}

class Duck extends Animal with Swimmer, Flyer {}
