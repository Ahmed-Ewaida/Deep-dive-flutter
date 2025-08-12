import 'dart:io';

void main() {
  int choice;
  bool cont = true;
  print('Choose an operation:');
  print('1. Add');
  print('2. Subtract');
  print('3. Multiply');
  print('0. Exit');

  print("Enter number 1:");
  int num1 = int.parse(
    stdin.readLineSync()!,
  ); // Example number, replace with actual input logic
  print("Enter number 2:");
  int num2 = int.parse(stdin.readLineSync()!);
  while (cont) {
    print('Enter your choice:');
    choice = int.parse(stdin.readLineSync()!);
    switch (choice) {
      case 1:
        addNumber(num1, num2);
      case 2:
        subtractNumber(num1, num2);
      case 3:
        multiplyNumber(num1, num2);
      case 0:
        cont = false;
    }
    print("To continue press y");
    String? input = stdin.readLineSync();
    if (input != null && input.toLowerCase() == 'y') {
      cont = true;
    } else {
      cont = false;
    }
  }
}

void addNumber(int num1, int num2) {
  int result = num1 + num2;
  print('Addition Result: $result');
}

void subtractNumber(int num1, int num2) {
  int result = num1 - num2;
  print('Subtraction Result: $result');
}

void multiplyNumber(int num1, int num2) {
  int result = num1 * num2;
  print('Multiplication Result: $result');
}
