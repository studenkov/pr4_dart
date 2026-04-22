import 'package:pr4_dart/pr4_dart.dart';

void main() {
  print('1. Кружка и Человек');
  var myMug = Mug(300, 200);
  var alex = Human('Алексей');
  alex.drink(myMug, 50);

  print('\n2. Шкаф');
  var wardrobe = Wardrobe([StorageSystem('Полка 1')]);
  wardrobe.put(0, 'Рубашка');

  print('\n3. Гриф и Блины');
  var barbell = BarbellBar(120);
  barbell.addPlate(Plate(20), toLeft: true);

  print('\n4. Конвертация валют');
  print('100 USD = ${CurrencyConverter.convert(100, 92.0)} RUB');

  print('\n5. Гараж');
  var myGarage = Garage<Car>();
  myGarage.park(Car());
  print('Объектов в гараже: ${myGarage.count}');

  print('\n6. Перегрузка операций');
  print('Результат сложения: ${Point(10, 10) + Point(5, 5)}');

  print('\n7. Автомобиль');
  Car().updateState(CarState.driving);

  print('\n8. Геометрические фигуры');
  print('Площадь прямоугольника: ${Rectangle(10, 4).getArea()}');

  print('\n9. Системы счисления');
  print('Hex AA в Dec: ${RadixConverter.convert("AA", 16, 10)}');

  print('\n10. Максимальная площадь');
  var sc = ShapeContainer()..add(Rectangle(5, 5))..add(Circle(10));
  print('Макс. площадь: ${sc.getLargest()?.getArea().toStringAsFixed(2)}');

  print('\n11. Стол');
  var table = Table();
  table.place(Fork());
  print('Предметов на столе: ${table.items.length}');
}