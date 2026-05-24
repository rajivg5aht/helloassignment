class ArithmeticModel {
  // Properties
  final int first;
  final int second;
  final int radius;

  ArithmeticModel({required this.first, required this.second,required this.radius});

  // Behaviors
  int add() {
    return first + second;
  }

  int sub() {
    return first - second;
  }

  double area() {
    return radius * radius * 3.14;
  }
}
