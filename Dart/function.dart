import 'dart:ffi';

import 'enum.dart';

void main() //<--top level function
{
  //creating Normal function :

  addSum() {
    print(10 + 20);
  }

  //calling normarl function
  addSum();

  //creating arrow function
  arrFunc() => print("This is a arrow function");
  //calling arrow function
  arrFunc();

  //creating a functcion that returns a value
  testFunc() {
    return (20 + 29);
  }

  //calling the function
  print("Function returing value  ");
  print(testFunc()); //we must call it in a print otherwise we will not see output because we are not saving it
  //parameterized function
  sumTwo(a, b) {
    print(a + b);
  }

  //callling parameterized func
  print("Parameetrized func :");
  sumTwo(10, 20);
  sumTwo(50, 29);

  //parameterized function with optional parameters

  nFunc(a, b, c, [d, e]) {
    print(a);
    print(b);
    print(c);
    print(d);
    print(e);
  }

  //calling
  nFunc(10, 20, 30);

  //creating parameterized function with optional named parameter

  opFunc(a, b, c, {d, e}) {
    print(a);
    print(b);
    print(c);
    print(d);
    print(e);
  }

  opFunc(12, 43, 2, d: 9, e: 98);

  //higher order function
}
