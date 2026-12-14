class t {
  int? _age;

  set setAge(int x) {
    _age = x;
  }

  get getAge {
    return _age;
  }
}

void main() {
  var test = t();
  test.setAge = 20;
  print(test.getAge());
}
