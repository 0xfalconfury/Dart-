void main() {
  Runes s = Runes('\u{1F62B}');

  print(String.fromCharCodes(s));
  print(s.runtimeType);

  dynamic? x;
  print(x.runtimeType);
  x ??= 'Tahmid';
  print(x);

  Runes c = Runes('\u{1F62B}');
  print(String.fromCharCodes(c));
}
