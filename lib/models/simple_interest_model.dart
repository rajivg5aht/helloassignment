class SimpleInterestModel {
  double principal;
  double rate;
  double time;

  SimpleInterestModel({
    required this.principal,
    required this.rate,
    required this.time,
  });

  double calculateInterest() {
    return (principal * rate * time) / 100;
  }
}