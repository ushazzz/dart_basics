import 'dart:io';

void main() {
  print("=== User Registration and Number Analysis Program ===\n");
  
  stdout.write("Enter your name: ");
  String? name = stdin.readLineSync();
  
  if (name == null || name.trim().isEmpty) {
    print("Invalid name entered. Exiting program.");
    return;
  }
  
  stdout.write("Enter your age: ");
  String? ageInput = stdin.readLineSync();
  
  final age = int.tryParse(ageInput ?? '');
  if (age == null) {
    print("Invalid age entered. Please enter a valid number.");
    return;
  }
  
  if (age < 18) {
    print("Sorry $name, you are not eligible to register.");
    return;
  }
  
  print("Welcome $name! You are eligible to proceed.\n");
  
  stdout.write("How many numbers do you want to enter? ");
  String? countInput = stdin.readLineSync();
  
  final count = int.tryParse(countInput ?? '');
  if (count == null || count <= 0) {
    print("Please enter a positive number.");
    return;
  }
  
  List<int> numbers = [];
  print("\nPlease enter $count numbers:");
  
  for (int i = 1; i <= count; i++) {
    stdout.write("Enter number $i: ");
    String? numberInput = stdin.readLineSync();
    
    try {
      int number = int.parse(numberInput ?? '');
      numbers.add(number);
    } catch (e) {
      print("Invalid number entered. Please enter a valid integer.");
      i--;
      continue;
    }
  }
  
  int sumEven = 0;
  int sumOdd = 0;
  int largest = numbers[0];
  int smallest = numbers[0];
  
  for (int number in numbers) {
    if (number % 2 == 0) {
      sumEven += number;
    } else {
      sumOdd += number;
    }
    
    if (number > largest) {
      largest = number;
    }
    if (number < smallest) {
      smallest = number;
    }
  }
  
  final separator = List.filled(50, '=').join('');
  print("\n$separator");
  print("RESULTS FOR $name");
  print(separator);
  print("Numbers entered: $numbers");
  print("Total numbers: ${numbers.length}");
  print("");
  print("Sum of even numbers: $sumEven");
  print("Sum of odd numbers: $sumOdd");
  print("Largest number: $largest");
  print("Smallest number: $smallest");
  print(separator);
  
  print("\nThank you for using the program!");
}
