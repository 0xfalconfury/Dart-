class a {
  example() {
    print("This is  from the parent class ");
  }
}

class b extends a {
  test() {
    print("this is from child class");
  }

  @override
  example() {
    print("parent function has been overridden");
  }
}

void main() {
  var s = b();
  s.example();
  s.test();
}
