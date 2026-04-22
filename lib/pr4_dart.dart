import 'dart:math';

// 1
class Mug {
  final double volume;
  double currentLevel;

  Mug(this.volume, this.currentLevel);

  void reduce(double amount) {
    currentLevel = (currentLevel - amount).clamp(0, volume);
  }
}

class Human {
  final String name;
  Human(this.name);

  void drink(Mug mug, double amount) {
    if (mug.currentLevel <= 0) {
      print('$name: Кружка пуста!');
    } else {
      mug.reduce(amount);
      print('$name выпил $amount мл. Осталось в кружке: ${mug.currentLevel.toStringAsFixed(1)} мл.');
    }
  }
}

// 2
class StorageSystem {
  final String label;
  final List<String> contents = [];
  StorageSystem(this.label);
}

class Wardrobe {
  final List<StorageSystem> sections;
  Wardrobe(this.sections);

  void put(int index, String item) {
    sections[index].contents.add(item);
    print('Положили "$item" в раздел: ${sections[index].label}');
  }

  void take(int index, String item) {
    if (sections[index].contents.remove(item)) {
      print('Забрали "$item" из раздела: ${sections[index].label}');
    } else {
      print('Предмета "$item" нет в разделе ${sections[index].label}');
    }
  }
}

// 3
class Plate {
  final double weight;
  Plate(this.weight);
}

class BarbellBar {
  final double maxLoad;
  final List<Plate> leftSide = [];
  final List<Plate> rightSide = [];

  BarbellBar(this.maxLoad);

  double get totalWeight =>
      leftSide.fold(0.0, (sum, p) => sum + p.weight) +
          rightSide.fold(0.0, (sum, p) => sum + p.weight);

  void addPlate(Plate plate, {required bool toLeft}) {
    if (totalWeight + plate.weight > maxLoad) {
      print('Ошибка: превышение макс. веса ($maxLoad кг). Текущий: $totalWeight');
      return;
    }
    toLeft ? leftSide.add(plate) : rightSide.add(plate);
    print('Добавлен блин ${plate.weight}кг. Общий вес: $totalWeight кг');
  }
}

// 4
class CurrencyConverter {
  static double convert(double amount, double rate) => amount * rate;
}

// 5
class Garage<T> {
  final List<T> _items = [];
  void park(T item) => _items.add(item);
  T? retrieve() => _items.isNotEmpty ? _items.removeLast() : null;
  int get count => _items.length;
}

// 6
class Point {
  final double x, y;
  Point(this.x, this.y);

  Point operator +(Point other) => Point(x + other.x, y + other.y);
  Point operator -(Point other) => Point(x - other.x, y - other.y);
  Point operator *(double scalar) => Point(x * scalar, y * scalar);
  Point operator /(double scalar) => Point(x / scalar, y / scalar);

  @override
  String toString() => 'Point($x, $y)';
}

// 7
enum CarState { stop, driving, turning }

class Car {
  CarState state = CarState.stop;

  void updateState(CarState newState) {
    state = newState;
    print('Состояние авто: ${state.name}');
  }
}

// 8
abstract class Shape {
  double getArea();
}

class Rectangle extends Shape {
  double w, h;
  Rectangle(this.w, this.h);
  @override
  double getArea() => w * h;
}

class Circle extends Shape {
  double r;
  Circle(this.r);
  @override
  double getArea() => pi * r * r;
}

// 9
class RadixConverter {
  static String convert(String val, int from, int to) {
    return int.parse(val, radix: from).toRadixString(to).toUpperCase();
  }
}

// 10
class ShapeContainer {
  final List<Shape> shapes = [];

  void add(Shape s) => shapes.add(s);

  Shape? getLargest() {
    if (shapes.isEmpty) return null;
    return shapes.reduce((a, b) => a.getArea() > b.getArea() ? a : b);
  }
}

// 11
abstract class Utensil {
  String get type;
}

class Fork extends Utensil { @override String get type => 'Вилка'; }
class Spoon extends Utensil { @override String get type => 'Ложка'; }

class Table {
  final List<Utensil> items = [];
  void place(Utensil u) => items.add(u);
  void remove(Utensil u) => items.remove(u);
}