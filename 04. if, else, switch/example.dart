void main() {
  bool isRaining = false;
  int total = 30000;

  print('isRaining:  $isRaining');
  print('!isRaining: ${!isRaining}');
  print('Express:    ${!isRaining && total >= 50000}');
}