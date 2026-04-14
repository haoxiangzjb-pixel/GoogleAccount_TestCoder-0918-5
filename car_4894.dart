import 'dart:math';

void main() {
  final random = Random();
  final fileName = 'car_${random.nextInt(10000)}.dart';
  
  final car = Car('Toyota', 2020);
  print('Файл: $fileName');
  print('Автомобиль: ${car.brand} ${car.year}');
}

class Car {
  String brand;
  int year;

  Car(this.brand, this.year);

  @override
  String toString() {
    return '$brand ($year)';
  }
}
