void main() {
  Future func() async {
    await Future.delayed(Duration(seconds: 3), () => print("Hacked"));
  }

  print('1');
  print('2');
  func();
  print('3');
  print('4');
}
