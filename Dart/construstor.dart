class d_constructor {
  d_constructor() {
    print("\nThis is Tahmid Constructor. It is called automatically \n");
    print(
      "\nA constructor is a special type of function which is called automatically . it doe'nt have an y return types . the name of the constructor" + "must be same to the class name . It is call explicitly when a object is created ",
    );
  }
}

class paramiterized_constructor {
  paramiterized_constructor(s) {
    print("\n\nValur from contrsuctor is = " + s);
  }
}

class paramiterized_constructor_with_position {
  paramiterized_constructor_with_position({required s}) {
    print("\n\nValur from contrsuctor is = " + s);
  }
}

void main() {
  var c = d_constructor();
  dynamic s = d_constructor();

  var f = paramiterized_constructor("Sachhya");

  var g = paramiterized_constructor_with_position(s: "Hacked");
}
