# DART 
- Dart was announced in 2011; Flutter was introduced in 2017.
- Dart supports both JIT (Just-in-Time) and AOT (Ahead-of-Time) compilation.
- `final` and `const` both prevent reassignment, but they differ in when and how values are determined.
- Dart does support method overriding, as demonstrated in polymorphism example.
- `forEach`, `Map`, null safety, constructors, and exception handling have been clarified with valid Dart syntax.

# Dart Programming — Complete Beginner's Study Notes

> A structured reference guide covering Dart fundamentals, control flow, functions, collections, asynchronous programming, exception handling, and object-oriented programming.

## Table of Contents

1. Introduction to Dart and Flutter
2. The `main()` Function
3. Variables and Data Types
4. Operators in Dart
5. Conditional Statements
6. Switch Statements
7. String Concatenation and Interpolation
8. Compile-Time and Runtime Errors
9. `final` and `const`
10. Lists and List Methods
11. Enumerations (`enum`)
12. Functions in Dart
13. Loops in Dart
14. Runtime Safety and Null Safety
15. Exception Handling
16. Synchronous and Asynchronous Programming
17. Classes and Objects
18. Constructors
19. Static Members
20. Inheritance
21. Polymorphism and Method Overriding
22. Abstraction
23. Quick Reference and Important Reminders

---

# Chapter 1: Introduction to Dart and Flutter

## 1.1 What is Dart?

Dart is an open-source, general-purpose programming language developed by Google. It is commonly used to build mobile, web, desktop, and server-side applications.

Dart supports object-oriented programming (OOP), including classes, objects, inheritance, polymorphism, and abstraction.

### Important facts

- **Developed by:** Google
- **Announced:** 2011
- **Programming paradigm:** Object-oriented, with support for functional programming patterns
- **Common use:** Application development with Flutter
- **Type system:** Statically typed, with type inference and support for dynamic typing

## 1.2 What is Flutter?

Flutter is an open-source UI framework developed by Google for building applications from a shared codebase.

- **Introduced:** 2017
- **Primary language:** Dart
- **Platforms:** Android, iOS, web, Windows, macOS, and Linux
- **Purpose:** Building user interfaces and applications across multiple platforms

**Important distinction:** Dart is the programming language; Flutter is the framework that uses Dart to build applications.

## 1.3 Dart compilation: JIT and AOT

Dart supports two major compilation approaches.

### A. JIT — Just-in-Time compilation

JIT compilation compiles code during execution.

It is particularly useful during development because it supports features such as hot reload, allowing developers to see changes without restarting the entire application.

**Common use:** Development and debugging workflows.

### B. AOT — Ahead-of-Time compilation

AOT compilation compiles code before execution.

It is commonly used to produce optimized native machine code for release builds.

**Common use:** Production applications where startup performance and execution efficiency matter.

| Feature | JIT | AOT |
| --- | --- | --- |
| Full form | Just-in-Time | Ahead-of-Time |
| Compilation | During execution | Before execution |
| Common use | Development | Production releases |
| Development flexibility | Supports hot reload workflows | Optimized for deployment |

---

# Chapter 2: The `main()` Function

## 2.1 What is `main()`?

In a Dart application, execution normally begins at the top-level `main()` function.

A top-level function is declared outside a class or another function.

### Syntax

```
void main() {
  // Write your code here.
}
```

### Example

```
void main() {
  print("Hello, Dart!");
}
```

**Output:**

```
Hello, Dart!
```

## 2.2 Understanding the syntax

- `void`: Indicates that the function does not return a meaningful value.
- `main`: The entry-point function name.
- `()`: Contains the function's parameter list.
- `{}`: Encloses the function body.
- `print()`: Displays information in the console.

The `main()` function does not have to contain every line of code in a program. It can call other functions, create objects, and execute additional logic.

---

# Chapter 3: Variables and Data Types

## 3.1 What is a variable?

A variable is a named storage location used to hold a value.

### General syntax

```
dataType variableName = value;
```

### Example

```
void main() {
  int age = 20;
  double price = 99.50;
  String name = "Tahmid";
  bool isStudent = true;

  print(age);
  print(price);
  print(name);
  print(isStudent);
}
```

## 3.2 Basic data types

| Data type | Description | Example |
| --- | --- | --- |
| `int` | Whole numbers | `int age = 20;` |
| `double` | Decimal numbers | `double price = 10.5;` |
| `num` | Integers or decimal numbers | `num value = 10.5;` |
| `String` | Text | `String name = "Dart";` |
| `bool` | Boolean values | `bool active = true;` |
| `List` | Ordered collection | `List<int> numbers = [1, 2, 3];` |
| `Map` | Key-value collection | `Map<String, int> scores = {'Ali': 90};` |
| `Set` | Collection of unique elements | `Set<int> numbers = {1, 2, 3};` |
| `Runes` | Unicode code points of a string | `Runes symbols = Runes('\u{1F62B}');` |

Note that Dart uses `double`, not `float`, as its standard floating-point type.

## 3.3 The `List` data type

A `List` is an ordered collection of elements. It is similar to an array in many other programming languages.

### Syntax

```
List<int> numbers = [10, 20, 30, 40];
```

Elements are accessed using zero-based indexes:

```
void main() {
  List<String> names = ["Ali", "Sara", "John"];

  print(names[0]); // Ali
  print(names[1]); // Sara
  print(names[2]); // John
}
```

## 3.4 The `Map` data type

A `Map` stores data as key-value pairs. It is similar to a dictionary in Python.

### Syntax

```
Map<String, String> countries = {
  'BD': 'Bangladesh',
  'US': 'United States',
  'JP': 'Japan',
};
```

The syntax is:

```
Map<KeyType, ValueType> variableName = {
  key1: value1,
  key2: value2,
};
```

**Important:** The key appears before the colon, and its associated value appears after the colon.

### Accessing values

```
void main() {
  Map<String, String> countries = {
    'BD': 'Bangladesh',
    'US': 'United States',
  };

  print(countries['BD']); // Bangladesh
}
```

### Important rules

- Map keys must be unique according to the map's key-equality rules.
- If a map literal contains the same key more than once, the later entry replaces the earlier entry's value.
- Values do not have to be unique.
- Explicit key and value types are recommended for type safety.
- If a map's type is omitted, Dart may infer it from the entries or infer broader types depending on the context.

For example:

```
Map<String, String> users = {
  'user1': 'Ali',
  'user2': 'Sara',
  'user3': 'Ali',
};
```

This is valid because values can be repeated.

## 3.5 The `Set` data type

A `Set` is a collection of unique elements. Duplicate elements are not stored as separate entries.

### Syntax

```
Set<int> numbers = {10, 20, 30, 40};
```

### Example

```
void main() {
  Set<int> numbers = {1, 2, 2, 3, 3, 4};

  print(numbers);        // {1, 2, 3, 4}
  print(numbers.length); // 4
}
```

**Important:** A set does not provide list-style indexing. Its primary purpose is to store unique elements and support set operations.

## 3.6 The `Runes` data type

Dart represents strings using UTF-16 code units. A Unicode character may require one or more UTF-16 code units.

`Runes` provides access to the Unicode code points represented by a string. This is particularly useful when working with emojis and other Unicode characters.

### Example

```
void main() {
  Runes x = Runes('\u{1F62B}');

  print(String.fromCharCodes(x));
}
```

**Output:**

```
😫
```

### Understanding the code

- `Runes('\u{1F62B}')` creates a sequence containing the specified Unicode code point.
- `String.fromCharCodes(x)` converts the code points back into a string.
- `print()` displays the resulting character.

**Note:** Dart uses a backslash in Unicode escape sequences, such as `\u{1F62B}`, not a forward slash.

### The `.codeUnits` property

The `.codeUnits` property returns the UTF-16 code units of a string.

```
void main() {
  String text = "A";

  print(text.codeUnits);
}
```

**Output:**

```
[65]
```

For a character outside the Basic Multilingual Plane, `.codeUnits` may return two UTF-16 code units, whereas `.runes` iterates over Unicode code points.

```
void main() {
  String emoji = '😫';

  print(emoji.codeUnits);
  print(emoji.runes.toList());
}
```

## 3.7 The `var` keyword

`var` allows Dart to infer a variable's type from its initial value.

### Example

```
void main() {
  var age = 20;

  print(age);
  print(age.runtimeType);
}
```

Dart infers `age` to be an `int`.

Once inferred, the variable's static type does not change.

```
var age = 20;

age = 25;       // Valid
// age = "Dart"; // Compile-time error
```

Use `var` when the type is obvious and you want to avoid repeating it.

## 3.8 The `dynamic` type

`dynamic` allows a variable to hold values of different types and disables many compile-time type checks for operations involving that variable.

### Example

```
void main() {
  dynamic value = 10;
  print(value);

  value = "Dart";
  print(value);

  value = true;
  print(value);
}
```

**Output:**

```
10
Dart
true
```

### `var` vs. `dynamic`

| Feature | `var` | `dynamic` |
| --- | --- | --- |
| Purpose | Infers a static type | Allows dynamic typing |
| Type after initialization | Fixed statically | Can change between assignments |
| Compile-time type checking | Preserved | Many checks are bypassed |
| Type of operations | Checked using inferred type | Some invalid operations fail at runtime |

For example:

```
var x = 10;
// x = "Hello"; // Compile-time error

dynamic y = 10;
y = "Hello";    // Valid
```

**Best practice:** Prefer explicit types or `var` in ordinary application code. Use `dynamic` only when dynamic typing is genuinely needed.

## 3.9 Checking a variable's type

Use `.runtimeType` to inspect the runtime type of a value.

### Syntax

```
print(variableName.runtimeType);
```

### Example

```
void main() {
  int x = 10;
  String name = "Dart";

  print(x.runtimeType);    // int
  print(name.runtimeType); // String
}
```

## 3.10 Null safety

Dart's null-safety system helps prevent errors caused by accidentally using `null` where a real value is required.

By default, ordinary types such as `String` and `int` are non-nullable.

```
String name = "Tahmid";

// name = null; // Compile-time error
```

Adding `?` makes a type nullable.

```
String? middleName;

middleName = "Marie"; // Valid
middleName = null;    // Valid
```

Here, `String?` means that the variable may contain either a string or `null`.

---

# Chapter 4: Operators in Dart

Operators perform operations on values and variables.

## 4.1 Arithmetic operators

| Operator | Meaning | Example |
| --- | --- | --- |
| `+` | Addition | `10 + 5` |
| `-` | Subtraction | `10 - 5` |
| `*` | Multiplication | `10 * 5` |
| `/` | Division | `10 / 5` |
| `~/` | Truncating division | `10 ~/ 3` |
| `%` | Remainder | `10 % 3` |
| `++` | Increment | `x++` |
| `--` | Decrement | `x--` |

### Truncating division (`~/`)

The `~/` operator divides two numbers and truncates the result toward zero.

```
void main() {
  print(10 / 3);  // 3.3333333333333335
  print(10 ~/ 3); // 3
  print(-10 ~/ 3); // -3
}
```

## 4.2 Bitwise operators

Bitwise operators work on the binary representation of integers.

| Operator | Meaning |
| --- | --- |
| `&` | Bitwise AND |
| `\|` | Bitwise OR |
| `^` | Bitwise XOR |
| `<<` | Left shift |
| `>>` | Right shift |

Example:

```
void main() {
  print(5 & 3);  // 1
  print(5 | 3);  // 7
  print(5 ^ 3);  // 6
  print(5 << 1); // 10
  print(5 >> 1); // 2
}
```

## 4.3 Assignment operators

| Operator | Meaning |
| --- | --- |
| `=` | Assign a value |
| `+=` | Add and assign |
| `-=` | Subtract and assign |
| `*=` | Multiply and assign |
| `/=` | Divide and assign |
| `??=` | Assign only if the current value is `null` |

### Example

```
void main() {
  int x = 10;

  x += 5;
  print(x); // 15

  x -= 3;
  print(x); // 12
}
```

### The null-aware assignment operator (`??=`)

The `??=` operator assigns a value only when the variable is currently `null`.

```
void main() {
  String? username;

  username ??= 'Guest';
  print(username); // Guest

  username ??= 'Admin';
  print(username); // Guest
}
```

**Explanation:**

1. `username` initially contains `null`.
2. The first `??=` assigns `'Guest'`.
3. The second `??=` does nothing because `username` is no longer `null`.

## 4.4 Comparison operators

Comparison operators compare values and return a Boolean result (`true` or `false`).

| Operator | Meaning |
| --- | --- |
| `==` | Equal to |
| `!=` | Not equal to |
| `<` | Less than |
| `>` | Greater than |
| `<=` | Less than or equal to |
| `>=` | Greater than or equal to |

Example:

```
void main() {
  int a = 10;
  int b = 20;

  print(a == b); // false
  print(a < b);  // true
  print(a != b); // true
}
```

## 4.5 Type-test operators

Dart provides `is` and `is!` for checking whether a value is compatible with a type.

- `is`: Returns `true` if the value is of the specified type.
- `is!`: Returns `true` if the value is not of the specified type.

```
void main() {
  dynamic value = 10;

  print(value is int);    // true
  print(value is String); // false
  print(value is! String); // true
}
```

These operators can also promote a variable's type within a conditional branch.

---

# Chapter 5: Conditional Statements

Conditional statements allow a program to execute different blocks of code depending on whether conditions are true or false.

Dart supports `if`, `else if`, and `else`.

## 5.1 The `if` statement

### Syntax

```
if (condition) {
  // Execute when the condition is true.
}
```

### Example

```
void main() {
  int age = 20;

  if (age >= 18) {
    print("You are an adult.");
  }
}
```

## 5.2 The `if-else` statement

```
void main() {
  int age = 16;

  if (age >= 18) {
    print("You are an adult.");
  } else {
    print("You are not an adult.");
  }
}
```

## 5.3 The `else if` statement

Use `else if` when multiple conditions must be checked.

### Syntax

```
if (condition1) {
  // Statement 1
} else if (condition2) {
  // Statement 2
} else {
  // Default statement
}
```

### Example

```
void main() {
  int marks = 75;

  if (marks >= 80) {
    print("Grade A");
  } else if (marks >= 60) {
    print("Grade B");
  } else if (marks >= 40) {
    print("Grade C");
  } else {
    print("Fail");
  }
}
```

**Important:** Dart uses `else { ... }`, not `else: { ... }`.

---

# Chapter 6: Switch Statements

A `switch` statement selects a branch based on the value of an expression.

It is useful when comparing one value against several possible cases.

## 6.1 Traditional switch syntax

```
void main() {
  String day = "Monday";

  switch (day) {
    case "Monday":
      print("Start of the workweek");
      break;

    case "Friday":
      print("End of the workweek");
      break;

    case "Sunday":
      print("Weekend");
      break;

    default:
      print("Another day");
  }
}
```

### Important keywords

- `switch`: Starts the selection statement.
- `case`: Defines a possible matching value.
- `break`: Exits the switch statement.
- `default`: Defines the fallback branch when no case matches.

In traditional switch statements, `break` is commonly used to end a case. Dart also supports newer switch syntax and switch expressions, so the exact syntax depends on the form being used.

---

# Chapter 7: String Concatenation and Interpolation

String concatenation means combining multiple strings into one string.

Dart provides several ways to combine strings.

## 7.1 Using the `+` operator

### Syntax

```
string1 + string2 + string3;
```

### Example

```
void main() {
  String a = 'Tahmid';
  String b = 'TAzowar';
  String c = 'Sachhya';
  String d = 'Best';

  print(a + b + c + d);
}
```

**Output:**

```
TahmidTAzowarSachhyaBest
```

Add spaces explicitly when needed.

```
print(a + " " + b);
```

## 7.2 Using string interpolation

String interpolation inserts the value of a variable or expression into a string.

The `$` symbol is used for simple variable interpolation.

### Syntax

```
print("$variableName");
```

### Example

```
void main() {
  String a = 'Tahmid';
  String b = 'TAzowar';
  String c = 'Sachhya';
  String d = 'Best';

  print("$a $b $c $d");
}
```

**Output:**

```
Tahmid TAzowar Sachhya Best
```

For expressions, use `${...}`.

```
void main() {
  int a = 10;
  int b = 20;

  print("The sum is ${a + b}");
}
```

**Output:**

```
The sum is 30
```

## 7.3 Using a list of strings

You can collect strings in a list and combine them with `.join()`.

```
void main() {
  List<String> words = ['Tahmid', 'TAzowar', 'Sachhya', 'Best'];

  print(words.join());
  print(words.join(' '));
  print(words.join(', '));
}
```

**Output:**

```
TahmidTAzowarSachhyaBest
Tahmid TAzowar Sachhya Best
Tahmid, TAzowar, Sachhya, Best
```

## 7.4 Using `.join()` directly

The `.join()` method is useful when you want a separator between strings.

```
void main() {
  List<String> names = ['Ali', 'Sara', 'John'];

  String result = names.join(' - ');

  print(result);
}
```

**Output:**

```
Ali - Sara - John
```

## 7.5 Complete example

```
void main() {
  String a = 'Tahmid';
  String b = 'TAzowar';
  String c = 'Sachhya';
  String d = 'Best';

  // Concatenation using +
  print(a + b + c + d);

  // Concatenation using interpolation
  print("$a$b$c$d");

  // Store the concatenated result in a variable
  String e = a + b + c + d;
  print(e);

  // Concatenation using a list and join()
  List<String> words = [a, b, c, d];
  print(words.join(' '));
}
```

---

# Chapter 8: Compile-Time and Runtime Errors

Errors can occur at different stages of a program.

## 8.1 Compile-time errors

A compile-time error occurs when the code violates language rules or fails static checks.

Examples include:

- Syntax errors
- Invalid type assignments
- Undefined identifiers
- Incorrect function calls

Example:

```
void main() {
  // int x = "Hello"; // Compile-time error
}
```

The value `"Hello"` is a string, but `x` is declared as an integer.

## 8.2 Runtime errors

Runtime errors occur while the program is executing.

Examples include:

- Parsing invalid input
- Accessing an invalid list index
- Using `!` on a null value
- Calling an unsupported operation on a value

Example:

```
void main() {
  String value = "hello";

  int number = int.parse(value);
  print(number);
}
```

This code compiles, but it throws a `FormatException` at runtime because `"hello"` is not a valid integer representation.

**Important:** A syntax error is a compile-time error, but not every runtime error is a syntax error.

---

# Chapter 9: `final` and `const`

Both `final` and `const` prevent a variable from being reassigned after initialization. Their main difference is when the value must be determined.

## 9.1 The `final` keyword

A `final` variable can be assigned only once. Its value may be determined at runtime.

### Example

```
void main() {
  int a = 10;
  int b = 20;

  final double x = 3.131;
  final int g = a;

  print(x);
  print(g);
}
```

The following is invalid:

```
final int age = 20;

// age = 25; // Compile-time error
```

A `final` variable does not have to be a compile-time constant.

```
final currentTime = DateTime.now();
```

This is valid because the value is determined at runtime.

## 9.2 The `const` keyword

A `const` variable must be initialized with a compile-time constant.

### Example

```
void main() {
  const double y = 43894.239858;

  print(y);
}
```

A normal runtime variable cannot be used as a compile-time constant.

```
void main() {
  int b = 20;

  // const int g = b; // Compile-time error
}
```

Use `final` instead:

```
void main() {
  int b = 20;

  final int g = b;
  print(g);
}
```

## 9.3 Comparison table

| Feature | `final` | `const` |
| --- | --- | --- |
| Reassignment | Not allowed | Not allowed |
| Value determined | May be at runtime | Must be known at compile time |
| Runtime values | Allowed | Not allowed unless compile-time constant |
| Initialization | Once | With a compile-time constant |
| Common use | Values assigned once | Constants known before execution |

**Correction to remember:** It is inaccurate to say that `final` does not allocate memory at runtime or that `const` directly allocates memory. Both describe variable/value semantics, not a simple distinction in memory allocation.

## 9.4 Instance variables and constants

An ordinary instance variable belongs to an object and may vary between objects.

You cannot declare an ordinary instance variable as `const`. You can use `final` for an instance field that is assigned once.

```
class Student {
  final String name;

  Student(this.name);
}

void main() {
  var student = Student("Ali");

  print(student.name);
}
```

A `const` constructor can be used to create compile-time constant objects when the class is designed to support them.

---

# Chapter 10: Lists and List Methods

A `List` is an ordered collection of values. Lists are commonly used to store multiple items in a single variable.

## 10.1 List syntax

```
List<int> numbers = [10, 20, 30, 40];
```

You can also use type inference:

```
var numbers = [10, 20, 30, 40];
```

Dart infers the list's element type from the values.

## 10.2 Accessing list elements

Lists use zero-based indexes.

```
void main() {
  List<String> names = ['Ali', 'Sara', 'John'];

  print(names[0]); // Ali
  print(names[1]); // Sara
  print(names[2]); // John
}
```

Accessing an invalid index throws a runtime error.

## 10.3 Common list properties and methods

### 1\. `length`

Returns the number of elements in the list.

```
print(list.length);
```

Example:

```
List<int> numbers = [10, 20, 30];

print(numbers.length); // 3
```

### 2\. `add()`

Appends one element to the end of a growable list.

```
list.add(value);
```

Example:

```
List<int> numbers = [1, 2, 3];

numbers.add(4);

print(numbers); // [1, 2, 3, 4]
```

### 3\. `elementAt()`

Returns the element at the specified index.

```
list.elementAt(index);
```

Example:

```
List<String> names = ['Ali', 'Sara', 'John'];

print(names.elementAt(1)); // Sara
```

### 4\. `addAll()`

Appends all elements from another iterable.

```
list.addAll(iterable);
```

Example:

```
List<int> numbers = [1, 2, 3];

numbers.addAll([4, 5, 6]);

print(numbers); // [1, 2, 3, 4, 5, 6]
```

### 5\. `reversed`

Returns an iterable that provides the elements in reverse order. It does not modify the original list.

```
list.reversed;
```

Example:

```
void main() {
  List<int> numbers = [1, 2, 3, 4];

  print(numbers.reversed); // (4, 3, 2, 1)
  print(numbers);          // [1, 2, 3, 4]
}
```

To create a reversed list:

```
List<int> reversedNumbers = numbers.reversed.toList();
```

### 6\. `indexOf()`

Returns the index of the first occurrence of an element. If the element is not found, it returns `-1`.

```
list.indexOf(element);
```

Example:

```
List<String> names = ['Ali', 'Sara', 'John'];

print(names.indexOf('Sara'));  // 1
print(names.indexOf('David')); // -1
```

### 7\. `insert()`

Inserts an element at a specified index.

```
list.insert(index, element);
```

Example:

```
List<int> numbers = [1, 2, 4];

numbers.insert(2, 3);

print(numbers); // [1, 2, 3, 4]
```

Existing elements at and after the specified index shift to the right.

### 8\. `replaceRange()`

Replaces a range of list elements with the elements from another iterable.

```
list.replaceRange(start, end, replacementIterable);
```

The start index is inclusive, and the end index is exclusive.

Example:

```
void main() {
  List<int> numbers = [1, 2, 3, 4, 5];

  numbers.replaceRange(1, 3, [20, 30]);

  print(numbers); // [1, 20, 30, 4, 5]
}
```

The original elements at indexes `1` and `2` were replaced.

**Note:** Methods such as `add()`, `addAll()`, `insert()`, and `replaceRange()` require a growable list. Fixed-length or unmodifiable lists restrict certain modifications.

---

# Chapter 11: Enumerations (`enum`)

## 11.1 What is an enum?

An enumeration, or `enum`, defines a fixed set of named constant values.

Enums make code more readable and reduce errors caused by arbitrary strings or numbers.

### Syntax

```
enum EnumName {
  value1,
  value2,
  value3,
}
```

## 11.2 Example: Gender enum

```
enum Gender {
  male,
  female,
  unknown,
}

void main() {
  Gender x = Gender.female;

  if (x == Gender.male) {
    print('X is male');
  } else if (x == Gender.female) {
    print('X is female');
  } else {
    print('X is unknown');
  }
}
```

**Output:**

```
X is female
```

### Understanding the example

- `enum Gender` declares an enumeration.
- `male`, `female`, and `unknown` are its values.
- `Gender.female` refers to one specific enum value.
- `==` compares the selected value against another enum value.

Enums can also be used in `switch` statements.

```
void main() {
  Gender gender = Gender.male;

  switch (gender) {
    case Gender.male:
      print("Male");
    case Gender.female:
      print("Female");
    case Gender.unknown:
      print("Unknown");
  }
}
```

This example uses modern Dart switch-case syntax. Traditional switch statements may use `break` after each case.

---

# Chapter 12: Functions in Dart

A function is a reusable block of code that performs a task. Functions help organize programs, reduce duplication, and make code easier to maintain.

## 12.1 Normal function

A normal function has a body enclosed in curly braces.

### Syntax

```
returnType functionName() {
  // Statements
}
```

Example:

```
void greet() {
  print("Hello, Dart!");
}

void main() {
  greet();
}
```

### Nested or local functions

A function declared inside another function is called a local or nested function.

```
void main() {
  void addSum() {
    print(10 + 20);
  }

  addSum();
}
```

The function `addSum()` is local to `main()` and cannot be called directly from outside its enclosing scope.

## 12.2 Arrow functions

Arrow syntax (`=>`) provides a concise way to define a function with a single expression.

### Syntax

```
returnType functionName() => expression;
```

Example:

```
void arrFunc() => print("This is an arrow function");

void main() {
  arrFunc();
}
```

An arrow function has an expression body. It does not use a statement block in that form.

For a value-returning arrow function:

```
int add(int a, int b) => a + b;
```

## 12.3 Value-returning functions

A function can return a value to its caller using `return`.

### Syntax

```
returnType functionName() {
  return value;
}
```

Example:

```
int testFunc() {
  return 20 + 29;
}

void main() {
  print(testFunc()); // 49

  int result = testFunc();
  print(result);     // 49
}
```

If a function returns a value and you neither print it nor store or use it, the returned value may simply be discarded.

## 12.4 Parameterized functions: positional parameters

Positional parameters are passed according to their order.

```
int sumTwo(int a, int b) {
  return a + b;
}

void main() {
  print(sumTwo(10, 20)); // 30
}
```

Here:

- `a` receives `10`.
- `b` receives `20`.

The order matters.

## 12.5 Optional positional parameters

Optional positional parameters are enclosed in square brackets (`[]`).

### Syntax

```
void functionName(
  requiredParameter, [
  optionalParameter1,
  optionalParameter2,
]) {
  // Statements
}
```

Example:

```
void nFunc(int a, int b, int c, [int? d, int? e]) {
  print(a);
  print(b);
  print(c);
  print(d);
  print(e);
}

void main() {
  nFunc(10, 20, 30);
}
```

Because `d` and `e` are optional and nullable, they default to `null` when omitted.

You can also specify a default value:

```
void greet(String name, [String greeting = "Hello"]) {
  print("$greeting, $name!");
}

void main() {
  greet("Ali");           // Hello, Ali!
  greet("Sara", "Hi");    // Hi, Sara!
}
```

## 12.6 Optional named parameters

Named parameters are enclosed in curly braces (`{}`) and passed by name.

### Syntax

```
void functionName({
  required String name,
  int age = 18,
}) {
  // Statements
}
```

Example:

```
void opFunc(int a, int b, int c, {int? d, int? e}) {
  print(a + b + c);
  print(d);
  print(e);
}

void main() {
  opFunc(12, 43, 2, d: 9, e: 98);
}
```

### Using `required` with named parameters

```
void printUser({required String name, required int age}) {
  print("Name: $name, Age: $age");
}

void main() {
  printUser(name: "Ali", age: 20);
}
```

Here, the caller must supply both named parameters.

Without `required`, a named parameter is optional. If it is nullable, it can default to `null`; if it is non-nullable, you generally need to supply a default value or otherwise ensure that it receives a value.

## 12.7 Higher-order functions

A higher-order function is a function that does at least one of the following:

1. Accepts another function as an argument.
2. Returns a function as its result.

### Example: A function accepting another function

```
void executeTask(void Function() task) {
  task();
}

void main() {
  executeTask(() {
    print("Task executed");
  });
}
```

**Output:**

```
Task executed
```

The `task` parameter holds a function. Calling `task()` executes that function.

### Example: A function returning another function

```
Function s() {
  return () {
    print("Hello");
  };
}

void main() {
  s()();
}
```

**Output:**

```
Hello
```

## 12.8 Understanding `()()`

Consider a normal function call:

```
void s() {
  print("Hello");
}

void main() {
  s();
}
```

Output:

```
Hello
```

Now consider:

```
Function s() {
  return () {
    print("Hello");
  };
}

void main() {
  s()();
}
```

The expression `s()()` contains two function calls.

1. `s()` calls `s` and receives another function.
2. The second `()` immediately calls the returned function.

This is equivalent to:

```
Function result = s();
result();
```

### When is this useful?

This pattern can appear with:

- Higher-order functions
- Closures
- Callbacks
- Functions that create and return other functions

A closure can access variables from the surrounding scope in which it was created.

**Important:** The following is not valid Dart syntax for declaring a function that returns another function:

```
// Invalid:
// void s() ()
```

If a function returns another function, its return type must represent a function, for example `Function` or a more specific function type.

---

# Chapter 13: Loops in Dart

Loops repeatedly execute a block of code while a condition or iteration rule allows it.

## 13.1 The `for` loop

A `for` loop is useful when you know how to initialize a counter, check a condition, and update the counter.

### Syntax

```
for (int i = 0; i < maxValue; i++) {
  // Statements
}
```

### Example

```
void main() {
  for (int i = 0; i < 5; i++) {
    print(i);
  }
}
```

**Output:**

```
0
1
2
3
4
```

## 13.2 The `for` loop with `break`

The `break` statement immediately exits the nearest enclosing loop.

```
void main() {
  for (int i = 0; i < 10; i++) {
    if (i == 5) {
      break;
    }

    print(i);
  }
}
```

**Output:**

```
0
1
2
3
4
```

When `i` reaches `5`, the loop stops.

## 13.3 The `for` loop with `continue`

The `continue` statement skips the remainder of the current iteration and proceeds to the next iteration.

```
void main() {
  for (int i = 0; i < 10; i++) {
    if (i == 5) {
      continue;
    }

    print(i);
  }
}
```

The output contains every number from `0` through `9` except `5`.

**Difference:**

- `break`: Ends the loop.
- `continue`: Skips the current iteration.

## 13.4 The `for-in` loop

A `for-in` loop iterates over the elements of an iterable, such as a list or set.

### Syntax

```
for (var item in collection) {
  // Statements
}
```

### Example with a list

```
void main() {
  List<int> numbers = [10, 20, 30, 40];

  for (var number in numbers) {
    print(number);
  }
}
```

Each iteration assigns the next element to `number`.

### Example with a set

```
void main() {
  Set<String> names = {'Ali', 'Sara', 'John'};

  for (var name in names) {
    print(name);
  }
}
```

A `Map` can also be iterated over, but a `for-in` loop iterates over the map's entries, which contain a key and a value.

```
void main() {
  Map<String, int> scores = {
    'Ali': 90,
    'Sara': 95,
  };

  for (var entry in scores.entries) {
    print('${entry.key}: ${entry.value}');
  }
}
```

## 13.5 The `forEach()` method

Lists, sets, and maps provide `forEach()` methods for processing their elements.

### Example with a list

```
void main() {
  List<int> numbers = [10, 20, 30];

  numbers.forEach((number) {
    print(number);
  });
}
```

The callback is executed once for each element.

You can also use arrow syntax:

```
numbers.forEach((number) => print(number));
```

### Example with a map

```
void main() {
  Map<String, int> scores = {
    'Ali': 90,
    'Sara': 95,
  };

  scores.forEach((name, score) {
    print('$name: $score');
  });
}
```

**Correction:** A list of maps is written using valid key-value pairs. For example:

```
void main() {
  List<Map<String, String>> users = [
    {'name': 'Name1'},
    {'name': 'Name2'},
  ];

  users.forEach((user) {
    print(user['name']);
  });
}
```

In your original example, `"name : Name1"` was a string rather than a map entry.

## 13.6 The `while` loop

A `while` loop executes as long as its condition is true.

### Syntax

```
while (condition) {
  // Statements
}
```

### Example

```
void main() {
  int i = 0;

  while (i < 10) {
    print(i);
    i += 1;
  }
}
```

The variable must be updated correctly to avoid an infinite loop.

## 13.7 The `do-while` loop

A `do-while` loop executes its body before checking the condition. Therefore, the body executes at least once.

### Syntax

```
do {
  // Statements
} while (condition);
```

### Example

```
void main() {
  int i = 0;

  do {
    print(i);
    i += 1;
  } while (i < 10);
}
```

**Output:**

```
0
1
2
3
4
5
6
7
8
9
```

**Important correction:** In the original example, `j` was declared but the loop used `i`. Each loop should consistently use its own counter variable.

---

# Chapter 14: Runtime Safety and Null Safety

Null safety is a core feature of Dart's type system. It helps prevent errors that occur when code tries to use a missing value as though it were present.

## 14.1 The nullable operator (`?`)

Adding `?` to a type makes it nullable.

```
int? x;
```

Because `x` is nullable and has not been assigned another value, it defaults to `null`.

```
void main() {
  int? x;

  print(x); // null
}
```

Without `?`, an ordinary non-nullable variable cannot contain `null`.

## 14.2 The null assertion operator (`!`)

The `!` operator tells Dart to treat a nullable value as non-nullable.

It does not verify the value safely before use. If the value is actually `null`, the program throws a runtime error.

### Example

```
void main() {
  String? x;

  x = "17";

  int number = int.parse(x!);

  print(number);
}
```

**Output:**

```
17
```

Here, `x!` asserts that `x` is not null. Because `x` contains `"17"`, the assertion succeeds.

If `x` were `null`, `x!` would fail at runtime.

### Safer alternative

When possible, check the value first:

```
void main() {
  String? x = "17";

  if (x != null) {
    int number = int.parse(x);
    print(number);
  }
}
```

## 14.3 The `late` keyword

The `late` keyword is used for non-nullable variables that will be initialized later.

It tells Dart that you will initialize the variable before reading it.

```
void main() {
  late String name;

  name = "Tahmid";

  print(name);
}
```

This is valid because `name` is assigned before it is accessed.

If a `late` variable is read before initialization, a `LateInitializationError` occurs.

### Example with a class

```
class Student {
  late String name;

  void setName(String value) {
    name = value;
  }
}

void main() {
  var student = Student();

  student.setName("Ali");

  print(student.name);
}
```

**Important:** `late` does not mean that a variable can contain `null`. It means initialization is deferred. A `late` non-nullable variable must still receive a valid non-null value before it is read.

## 14.4 Quick comparison

| Syntax | Meaning |
| --- | --- |
| `String name` | Non-nullable string |
| `String? name` | String or `null` |
| `name!` | Assert that `name` is not null |
| `late String name` | Non-nullable variable initialized later |

---

# Chapter 15: Exception Handling

Exception handling allows a program to respond to errors without immediately terminating normal control flow.

Dart provides `try`, `catch`, `on`, `finally`, and `throw`.

## 15.1 The `try` block

The `try` block contains code that may throw an exception.

```
try {
  // Code that may throw an exception
}
```

## 15.2 The `catch` block

The `catch` block handles an exception thrown from the associated `try` block.

```
try {
  // Risky code
} catch (e) {
  print("Error: $e");
}
```

The variable `e` contains the exception object or thrown value.

You can also capture a stack trace:

```
try {
  // Risky code
} catch (e, stackTrace) {
  print("Error: $e");
  print("Stack trace: $stackTrace");
}
```

A stack trace helps identify the sequence of calls leading to the error. It does not simply mean that a library is broken.

## 15.3 The `on` keyword

Use `on` when you want to handle a specific exception type.

```
void main() {
  try {
    int.parse("hello");
  } on FormatException {
    print("Not possible: Invalid number format");
  }
}
```

This handles a `FormatException` specifically.

You can combine `on` and `catch` when you want both type-specific handling and access to the exception details.

```
void main() {
  try {
    int.parse("hello");
  } on FormatException catch (e, stackTrace) {
    print("Invalid number: $e");
    print("Stack trace: $stackTrace");
  }
}
```

**Important correction:** `on` does not automatically prevent `catch` from working. They can be used together, as shown above.

## 15.4 The `finally` block

A `finally` block runs after the associated `try` and exception-handling blocks, whether or not an exception was thrown.

It is commonly used for cleanup operations.

```
void main() {
  try {
    print("Executing code");
  } catch (e) {
    print("An error occurred");
  } finally {
    print("Always executed");
  }
}
```

## 15.5 The `throw` keyword

Use `throw` to raise an exception or another Dart object.

```
void checkValue(int value) {
  if (value < 5) {
    throw Exception("Value is less than 5");
  }
}
```

The thrown exception can then be handled by a surrounding `try-catch` block.

## 15.6 Custom exceptions

Your original `Value` class contains methods that return messages. However, returning a string and throwing that string is different from defining and throwing a proper exception object.

A more structured implementation is:

```
class ValueException implements Exception {
  final String message;

  ValueException(this.message);

  @override
  String toString() => message;
}

void checkValue(num value) {
  if (value < 5) {
    throw ValueException("Value is less than 5");
  } else if (value > 5) {
    throw ValueException("Value is greater than 5");
  } else {
    print("Successful");
  }
}

void main() {
  try {
    checkValue(3);
  } catch (e) {
    print("Caught custom exception: $e");
  }

  print("-------------------");

  try {
    String? x = "55s";

    int.parse(x);
  } on FormatException {
    print("Not possible: Invalid number format");
  } catch (e, stackTrace) {
    print("General exception: $e");
    print("Stack trace: $stackTrace");
  } finally {
    print("Always executed (cleanup code goes here)");
  }
}
```

### Explanation

- `implements Exception` declares that the class implements the exception interface.
- `ValueException` stores a descriptive error message.
- `throw ValueException(...)` throws a custom exception object.
- `catch (e)` captures the thrown object.
- `on FormatException` handles invalid number formatting.
- `catch (e, stackTrace)` captures other exceptions reaching that block.
- `finally` executes cleanup code.

The `else` branch in `checkValue()` is reached when the value equals `5`.

---

# Chapter 16: Synchronous and Asynchronous Programming

## 16.1 Synchronous programming

Synchronous code normally executes sequentially. Each statement runs as control reaches it, and a function call generally completes before the caller continues.

Example:

```
void main() {
  print("First");
  print("Second");
  print("Third");
}
```

**Output:**

```
First
Second
Third
```

## 16.2 Asynchronous programming

Asynchronous programming allows an operation to complete later without requiring the surrounding code to block while waiting for its result.

It is useful for operations such as:

- Fetching data from an API
- Reading files
- Performing database operations
- Waiting for timers
- Other I/O tasks

**Important correction:** Asynchronous programming does not necessarily mean that code executes on a separate thread. Dart commonly uses an event loop and Futures to manage asynchronous operations. Isolates provide separate execution contexts for parallel work.

## 16.3 Important asynchronous keywords and types

| Keyword or type | Purpose |
| --- | --- |
| `Future<T>` | Represents a result or error that will become available later |
| `async` | Marks a function as asynchronous |
| `await` | Waits for a Future's result inside an asynchronous function |

## 16.4 What is a `Future`?

A `Future<T>` represents an asynchronous result that will become available later, or an error if the operation fails.

A Future can be pending or completed. A completed Future has either a value or an error.

### Syntax

```
Future<DataType> functionName() {
  // Asynchronous operation
}
```

### Examples

```
Future<String> getName() async {
  return "John";
}

Future<int> getNumber() async {
  return 10;
}
```

Common Future types include:

- `Future<String>`: Completes with a string.
- `Future<int>`: Completes with an integer.
- `Future<void>`: Completes without returning a meaningful value.

## 16.5 What is `async`?

The `async` keyword marks a function as asynchronous. An `async` function returns a Future.

### Syntax

```
Future<void> functionName() async {
  // Asynchronous code
}
```

Example:

```
Future<String> getName() async {
  return "John";
}
```

Even though the function returns `"John"`, its return type is `Future<String>`, because the result is delivered through a Future.

## 16.6 What is `await`?

The `await` keyword waits for a Future to complete before continuing execution within the asynchronous function.

### Example

```
Future<String> getName() async {
  return "John";
}

Future<void> main() async {
  String name = await getName();

  print(name);
}
```

**Output:**

```
John
```

### Remember

- `Future`: Represents a result available later.
- `async`: Marks a function as asynchronous.
- `await`: Waits for the Future's result before continuing inside that function.

## 16.7 Using `Future.delayed()`

`Future.delayed()` creates a Future that completes after a specified duration.

### Example

```
Future<void> main() async {
  print("Hello");

  await Future.delayed(Duration(seconds: 3));

  print("World");
}
```

**Output:**

```
Hello
```

After approximately three seconds:

```
World
```

### Syntax with a callback

```
Future.delayed(Duration(seconds: 3), () {
  // Code to execute after the delay
});
```

You can also use arrow syntax:

```
Future.delayed(
  Duration(seconds: 3),
  () => print("Hello"),
);
```

**Important:** `Future.delayed()` does not automatically pause the surrounding function. Use `await` when you want the function to wait for the delayed Future to complete.

## 16.8 Why do we use `() =>` in `Future.delayed()`?

Consider:

```
Future.delayed(
  Duration(seconds: 3),
  () => print("Hello"),
);
```

There are three important parts.

### A. `Duration(seconds: 3)`

This specifies the delay duration.

```
Duration(seconds: 3)
```

It represents three seconds.

### B. `() => print("Hello")`

This is an anonymous arrow function.

- `()` means the function accepts no parameters.
- `=>` separates the function signature from its expression.
- `print("Hello")` is the expression executed when the function is called.

It is equivalent to:

```
() {
  print("Hello");
}
```

Both forms define a function that prints `"Hello"` when invoked.

### C. Why pass a function?

```
Future.delayed(
  Duration(seconds: 3),
  () => print("Hello"),
);
```

The callback tells Dart what to execute after the delay.

Compare the two examples:

**Example A — Pass a function to execute later**

```
Future.delayed(
  Duration(seconds: 3),
  () => print("Hello"),
);
```

The callback executes after approximately three seconds.

**Example B — Execute immediately**

```
print("Hello");
```

The message is printed immediately.

The difference is that `() => print("Hello")` creates and passes a function, whereas `print("Hello")` executes the print operation immediately.

### D. Using a regular function instead

```
Future.delayed(Duration(seconds: 3), () {
  print("Hello");
});
```

Both versions define a callback to be executed after the delay.

**Key takeaway:** `() =>` defines a function. It does not execute the function immediately. `Future.delayed()` invokes the callback after the specified delay.

---

# Chapter 17: Classes and Objects

## 17.1 What is a class?

A class is a blueprint for creating objects. It defines the data and behavior that its instances can have.

A class can contain:

- Fields (instance variables)
- Methods
- Constructors
- Getters and setters
- Static members

### Syntax

```
class ClassName {
  // Fields and methods
}
```

## 17.2 What is an object?

An object is an instance of a class.

### Example

```
class Student {
  String name = "Ali";
  int age = 20;

  void display() {
    print(name);
    print(age);
  }
}

void main() {
  var student = Student();

  print(student.name);
  print(student.age);

  student.display();
}
```

### Explanation

- `class Student` defines a class.
- `name` and `age` are instance fields.
- `display()` is an instance method.
- `Student()` creates a new object.
- `student.name` accesses the object's `name` field.
- `student.display()` calls the object's method.

The general pattern is:

```
ClassName objectName = ClassName();
```

You can also use type inference:

```
var objectName = ClassName();
```

**Correction:** To create an object, use the class's constructor, such as `Student()`. Simply assigning the class name without calling its constructor does not create an instance.

---

# Chapter 18: Constructors

## 18.1 What is a constructor?

A constructor is a special member used to initialize a new object.

In Dart:

- A generative constructor has the same name as its class.
- Constructors do not declare a return type.
- Constructors are invoked when an object is created.
- Constructors can accept parameters.
- Constructors can initialize instance fields.

## 18.2 Default constructor

If a class does not declare any constructor, Dart provides an implicit no-argument constructor.

Example:

```
class A {
  A() {
    print("Default constructor called");
  }
}

void main() {
  var object = A();
}
```

**Output:**

```
Default constructor called
```

Here, `A()` is an explicitly declared no-argument constructor.

**Important:** A constructor written explicitly is not the same thing as the implicit default constructor provided when no constructor is declared.

## 18.3 Parameterized constructor

A parameterized constructor accepts arguments when an object is created.

```
class Student {
  String name;
  int age;

  Student(String studentName, int studentAge)
      : name = studentName,
        age = studentAge;
}

void main() {
  var student = Student("Ali", 20);

  print(student.name);
  print(student.age);
}
```

The initializer list (`:`) initializes the fields before the constructor body executes.

## 18.4 Positional parameters

Positional parameters are passed in the order in which they are declared.

```
class Student {
  String name;
  int age;

  Student(this.name, this.age);
}

void main() {
  var student = Student("Sara", 21);

  print(student.name);
  print(student.age);
}
```

The syntax `this.name` is shorthand for initializing the instance field `name` from the constructor parameter.

## 18.5 Named parameters in constructors

Curly braces (`{}`) create named parameters, not positional parameters.

```
class Student {
  String name;
  int age;

  Student({
    required this.name,
    required this.age,
  });
}

void main() {
  var student = Student(
    name: "Ali",
    age: 20,
  );

  print(student.name);
  print(student.age);
}
```

### Understanding the syntax

- `Student`: The constructor name, matching the class name.
- `{}`: Declares named parameters.
- `required`: Makes a named parameter mandatory.
- `this.name`: Initializes the instance field from the named parameter.
- `Student(name: "Ali", age: 20)`: Creates an object using named arguments.

### What happens if `required` is removed?

If `required` is removed from a named parameter, that parameter becomes optional.

For a non-nullable field, you must still initialize it through a default value, an initializer, or another valid initialization strategy.

For example:

```
class Student {
  String name;

  Student({this.name = "Unknown"});
}

void main() {
  var first = Student(name: "Ali");
  var second = Student();

  print(first.name);  // Ali
  print(second.name); // Unknown
}
```

Alternatively, the field can be nullable:

```
class Student {
  String? name;

  Student({this.name});
}
```

In this case, omitting `name` leaves it as `null`.

## 18.6 Summary of constructor types

| Constructor style | Example |
| --- | --- |
| No-argument constructor | `Student()` |
| Positional constructor | `Student("Ali", 20)` |
| Named-parameter constructor | `Student(name: "Ali", age: 20)` |
| Named constructor | `Student.guest()` |

A class can also define named constructors for creating objects in different ways.

Example:

```
class Student {
  String name;

  Student(this.name);

  Student.guest() : name = "Guest";
}

void main() {
  var first = Student("Ali");
  var second = Student.guest();

  print(first.name);
  print(second.name);
}
```

---

# Chapter 19: Static Members

## 19.1 What is `static`?

The `static` keyword declares a class-level member rather than an instance-level member.

Static fields and methods belong to the class itself and can be accessed without creating an object.

This is similar to static members in Java.

## 19.2 Example

```
class T {
  static void ex() {
    print("Example");
  }
}

void main() {
  T.ex();
}
```

**Output:**

```
Example
```

### Explanation

- `static` makes `ex()` a class-level method.
- `T.ex()` calls the method using the class name.
- Creating an instance of `T` is unnecessary.

## 19.3 Static fields

```
class AppConfig {
  static String appName = "My Application";
}

void main() {
  print(AppConfig.appName);
}
```

Static members are useful for shared constants, utility methods, and values that logically belong to the class rather than individual objects.

**Important:** Static members cannot directly access instance members because instance members belong to a particular object.

---

# Chapter 20: Inheritance

## 20.1 What is inheritance?

Inheritance allows one class to derive behavior and fields from another class.

The class being inherited from is called the **parent class**, **base class**, or **superclass**.

The class that inherits from it is called the **child class**, **derived class**, or **subclass**.

In Dart, the `extends` keyword is used for class inheritance.

### Syntax

```
class A {
  // Parent class members
}

class B extends A {
  // Child class members
}
```

## 20.2 Example

```
class A {
  void example() {
    print("This is from the parent class");
  }
}

class B extends A {
  void test() {
    print("This is from the child class");
  }
}

void main() {
  var s = B();

  s.example();
  s.test();
}
```

**Output:**

```
This is from the parent class
This is from the child class
```

### Explanation

- `class B extends A` means that `B` inherits from `A`.
- The object `s` is an instance of `B`.
- The child class can access inherited public members.
- The child class can also define its own methods.

Dart uses single class inheritance: a class can extend only one superclass, although it can implement multiple interfaces and use mixins.

---

# Chapter 21: Polymorphism and Method Overriding

## 21.1 What is polymorphism?

Polymorphism means "many forms." In object-oriented programming, it allows the same interface or method call to produce different behavior depending on the object involved.

Method overriding is one important way Dart supports polymorphism.

**Important correction:** Dart does support method overriding. Your original code demonstrates this correctly.

## 21.2 What is method overriding?

Method overriding occurs when a subclass provides its own implementation of an inherited instance method.

The `@override` annotation tells Dart that a method is intended to override an inherited member.

### Example

```
class A {
  void example() {
    print("This is from the parent class");
  }
}

class B extends A {
  void test() {
    print("This is from the child class");
  }

  @override
  void example() {
    print("Parent function has been overridden");
  }
}

void main() {
  var s = B();

  s.example();
  s.test();
}
```

**Output:**

```
Parent function has been overridden
This is from the child class
```

### Explanation

1. Class `A` defines `example()`.
2. Class `B` extends `A`.
3. Class `B` overrides `example()` with a new implementation.
4. When `s.example()` is called, Dart executes the overridden implementation in `B`.

The inherited implementation can also be accessed using `super`:

```
class A {
  void example() {
    print("Parent implementation");
  }
}

class B extends A {
  @override
  void example() {
    super.example();
    print("Child implementation");
  }
}

void main() {
  B().example();
}
```

**Output:**

```
Parent implementation
Child implementation
```

## 21.3 Polymorphism through a superclass reference

```
class Animal {
  void sound() {
    print("Animal sound");
  }
}

class Dog extends Animal {
  @override
  void sound() {
    print("Bark");
  }
}

class Cat extends Animal {
  @override
  void sound() {
    print("Meow");
  }
}

void main() {
  Animal first = Dog();
  Animal second = Cat();

  first.sound();
  second.sound();
}
```

**Output:**

```
Bark
Meow
```

Although both variables have the static type `Animal`, Dart executes the overridden method corresponding to the actual object.

---

# Chapter 22: Abstraction

## 22.1 What is abstraction?

Abstraction is an object-oriented programming concept that exposes essential behavior while hiding unnecessary implementation details.

In Dart, the `abstract` keyword can be used to declare an abstract class.

An abstract class:

- Cannot be instantiated directly.
- Can contain concrete methods with implementations.
- Can declare abstract methods without implementations.
- Can be extended by concrete subclasses.

## 22.2 Abstract class syntax

```
abstract class ClassName {
  void methodName();
}
```

A method declaration ending in a semicolon has no implementation in that declaration.

## 22.3 Example based on your original code

```
abstract class A {
  void example() {
    print("This is from the parent class");
  }
}

class B extends A {
  void test() {
    print("This is from the child class");
  }

  @override
  void example() {
    print("Parent function has been overridden");
  }
}

void main() {
  var s = B();

  s.example();
  s.test();
}
```

**Output:**

```
Parent function has been overridden
This is from the child class
```

### Explanation

- `abstract class A` declares an abstract class.
- `example()` has a concrete implementation, even though the class is abstract.
- `B extends A` creates a subclass.
- `B` overrides `example()`.
- `B` can be instantiated because it provides a concrete implementation of the inherited behavior.

**Important:** An abstract class does not have to contain only abstract methods. It can contain both implemented and unimplemented methods.

## 22.4 Example with an abstract method

```
abstract class Animal {
  void makeSound();
}

class Dog extends Animal {
  @override
  void makeSound() {
    print("Bark");
  }
}

void main() {
  var dog = Dog();

  dog.makeSound();
}
```

**Output:**

```
Bark
```

The `Animal` class defines the required behavior without specifying how it must be implemented. `Dog` provides the implementation.

You cannot create an object directly from `Animal`:

```
// Animal animal = Animal(); // Compile-time error
```

---

# Quick Reference and Important Reminders

## 1\. Variables and types

```
int age = 20;
double price = 10.5;
String name = "Ali";
bool active = true;

var inferred = 10;
dynamic flexible = 10;

String? nullableName;
late String initializedLater;
```

## 2\. Collections

```
List<int> numbers = [1, 2, 3];

Set<int> uniqueNumbers = {1, 2, 3};

Map<String, int> scores = {
  'Ali': 90,
  'Sara': 95,
};

Runes symbols = Runes('\u{1F62B}');
```

## 3\. Operators

```
int sum = 10 + 5;
int difference = 10 - 5;
int product = 10 * 5;

double division = 10 / 3;
int truncatedDivision = 10 ~/ 3;

bool result = 10 > 5;

String? username;
username ??= "Guest";
```

## 4\. Conditions

```
if (condition) {
  // Code
} else if (anotherCondition) {
  // Code
} else {
  // Code
}
```

## 5\. Loops

```
for (int i = 0; i < 5; i++) {
  print(i);
}

for (var item in collection) {
  print(item);
}

while (condition) {
  // Code
}

do {
  // Code
} while (condition);
```

## 6\. Functions

```
void greet() {
  print("Hello");
}

int add(int a, int b) {
  return a + b;
}

int multiply(int a, int b) => a * b;
```

## 7\. Null safety

```
String? name; // Nullable

name = "Ali";

if (name != null) {
  print(name);
}

late String message;
message = "Hello";

print(message);
```

## 8\. Exception handling

```
try {
  // Code that may throw
} on FormatException {
  // Handle a specific exception
} catch (e, stackTrace) {
  // Handle other exceptions reaching this block
} finally {
  // Cleanup code
}
```

## 9\. Asynchronous programming

```
Future<String> getName() async {
  return "John";
}

Future<void> main() async {
  String name = await getName();

  print(name);
}
```

## 10\. Classes and constructors

```
class Student {
  final String name;

  Student(this.name);

  void display() {
    print(name);
  }
}

void main() {
  var student = Student("Ali");

  student.display();
}
```

## 11\. Object-oriented programming

| Concept | Dart syntax or feature |
| --- | --- |
| Class | `class A {}` |
| Object creation | `A()` |
| Constructor | `A()` or a named constructor |
| Inheritance | `extends` |
| Method overriding | `@override` |
| Abstraction | `abstract class` |
| Interface implementation | `implements` |
| Class-level members | `static` |

---

# Final Learning Notes

As you continue learning Dart, keep these distinctions in mind:

1. **Dart vs. Flutter:** Dart is a programming language; Flutter is a UI framework built around Dart.
2. **JIT vs. AOT:** JIT is useful during development, while AOT is commonly used for optimized release builds.
3. **`var`****vs.****`dynamic`****:** `var` infers a static type; `dynamic` permits changing types and bypasses many static checks.
4. **`final`****vs.****`const`****:** `final` allows runtime initialization; `const` requires a compile-time constant.
5. **`List`****,****`Set`****, and****`Map`****:** Lists are ordered collections, sets contain unique elements, and maps associate keys with values.
6. **`break`****vs.****`continue`****:** `break` exits a loop; `continue` skips the current iteration.
7. **`?`****vs.****`!`****:** `?` makes a type nullable; `!` asserts that a nullable value is non-null.
8. **`async`****vs.****`await`****:** `async` marks an asynchronous function; `await` waits for a Future's completion inside that function.
9. **Constructors:** Constructors initialize new objects and do not declare return types.
10. **Inheritance vs. overriding:** Inheritance reuses or extends behavior; overriding replaces an inherited method's implementation.
11. **Abstract classes:** They cannot be instantiated directly but can provide shared implementations and define required behavior.
12. **Exceptions:** Use typed exceptions and appropriate `try-catch` handling to make failures easier to understand and manage.

**Recommended next topics:** Encapsulation and access control, getters and setters, named constructors, factory constructors, interfaces and `implements`, mixins, extension methods, generics, records, sealed classes, streams, isolates, packages, and unit testing.

These topics build naturally on the fundamentals covered in this guide and will prepare you for writing larger Dart programs and developing Flutter applications.
