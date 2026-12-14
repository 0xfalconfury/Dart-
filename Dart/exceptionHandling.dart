class Value implements Exception {
  String lessThenFive() {
    return "Value is less than 5";
  }

  String highThenFive() {
    return "Value is higher than 5";
  }
}

void checkValue(num v) {
  if (v < 5) {
    throw Value().lessThenFive();
  } else if (v > 5) {
    throw Value().highThenFive();
  } else {
    print("successful");
  }
}

void main() {
  // 1. Testing custom exceptions with try-catch
  try {
    checkValue(3); // This will throw the exception
  } catch (e) {
    print("Caught custom exception: $e");
  }

  print("-------------------");

  // 2. Testing built-in exception keywords (try, on, catch, stack-trace, finally)
  try {
    String? x;
    x = "55s";
    int.parse(x); // This causes a FormatException
  } on FormatException {
    print("Not Possible: Invalid number format");
  } catch (e, s) {
    print("General exception: $e");
    print("Stack trace: $s");
  } finally {
    print("Always executed (Cleanup code goes here)");
  }
}
