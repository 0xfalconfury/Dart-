enum test { male, female, unknown }

void main() {
  test x = test.female;
  if (x == test.male) {
    print('X is male');
  } else if (x == test.female) {
    print('X is female');
  }
}
