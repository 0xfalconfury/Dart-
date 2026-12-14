void main() {
  //for loop
  for (int i = 0; i < 10; i++) {
    print(i);
  }
  //for loop + break
  print("\nPrinting loop + break \n");
  for (int i = 0; i < 10; i++) {
    if (i == 5) {
      break;
    }
    print(i);
  }
  //Loop+ continue
  for (int i = 0; i < 10; i++) {
    if (i == 5) {
      continue;
    }
    print(i);
  }

  //for + in lopp
  List l = [12, 34, 214, 32, 432, 5, 4, 43, 645, 6, 45, 64];
  for (var x in l) {
    print(x);
  }

  //for each ;op
  List l1 = [
    {"name : Name1", "NAme : name2"},
  ];
  l1.forEach(print);

  //while loop
  int i = 0;
  while (i < 10) {
    print(i);
    i += 1;
  }

  //do while
  int j = 0;
  do {
    print(i);
    i += 1;
  } while (i < 10);
}
