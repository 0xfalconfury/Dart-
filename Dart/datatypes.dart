import 'dart:vmservice_io';

void main() {
  int a = 100;
  print(a);
  double b = 100.4343;
  print(b);

  bool x = true;
  print(x);

  String s = "Tahmid Tazowar Sachhya";
  print(s);

  List l = [1, 2, 3, 1, 31, 3, 13, 1, 3];
  print(l);

  Map<String, dynamic> m = {'Tahmid': 12001, 'Hasna': 73874};
  print(m);
  Map m2 = {'a': 'test', 'b': 'Rest'};
  print(m2);

  Set set = {1, 21, 2, 12, 1, 2651, 2, 1, 2};
  print(set);
  print("Tahmid Tazowar Sachhya =");
  print(s.codeUnits);

  Runes t1 = Runes('\u{1F622}');
  print(String.fromCharCodes(t1));
}
