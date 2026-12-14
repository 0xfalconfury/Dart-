void main() {
  List list = ['a', 'b', 'c', 'd'];

  print(list);

  print(list.length);
  list.add(1);
  print(list);

  print(list.elementAt(2));
  list.addAll([3123, 32, 4, 324, 3, 5, 5, 4, 4, 46]);
  print(list);

  print(list.reversed);
  dynamic x = list.indexOf(4);
  print(x);
  list.insert(0, 'AA');
  print(list);
  list.replaceRange(0, 6, [2, 1, 32, 1]);
  print(list);
}
