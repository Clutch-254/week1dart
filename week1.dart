void main() {
  print('=' * 60);
  print('DART DATA TYPES AND CONTROL FLOW');
  print('=' * 60);
  
  print('\n--- PART 1: DEFINE VARIABLES ---');
  defineVariables();
  
  print('\n--- PART 2: TYPE CONVERSION ---');
  typeConversion();
  
  print('\n--- PART 3: CONVERT AND DISPLAY FUNCTION ---');
  convertAndDisplay('123');
  convertAndDisplay('45.67');
  
  print('\n--- PART 4: CONTROL FLOW ---');
  controlFlow();
  
  print('\n--- PART 5: COMBINING DATA TYPES AND CONTROL FLOW ---');
  complexExample();
  
  print('\n' + '=' * 60);
  print('PROGRAM COMPLETED SUCCESSFULLY');
  print('=' * 60);
}

void defineVariables() {
  int age = 25;
  double price = 99.99;
  String name = 'John Doe';
  bool isStudent = true;
  List<int> numbers = [1, 2, 3, 4, 5];
  
  print('int: $age');
  print('double: $price');
  print('String: $name');
  print('bool: $isStudent');
  print('List<int>: $numbers');
}

void typeConversion() {
  print('\nString to int and double:');
  String numberStr = '42';
  int convertedInt = int.parse(numberStr);
  double convertedDouble = double.parse(numberStr);
  print('String "$numberStr" -> int: $convertedInt');
  print('String "$numberStr" -> double: $convertedDouble');
  
  print('\nString to double (with decimals):');
  String decimalStr = '3.14';
  double decimalValue = double.parse(decimalStr);
  print('String "$decimalStr" -> double: $decimalValue');
  
  print('\nint to String and double:');
  int originalInt = 100;
  String intToString = originalInt.toString();
  double intToDouble = originalInt.toDouble();
  print('int $originalInt -> String: "$intToString"');
  print('int $originalInt -> double: $intToDouble');
}

void convertAndDisplay(String number) {
  print('\nConverting: "$number"');
  
  try {
    int intValue = int.parse(number);
    print('  As int: $intValue');
  } catch (e) {
    print('  Cannot convert to int (not a whole number)');
  }
  
  try {
    double doubleValue = double.parse(number);
    print('  As double: $doubleValue');
  } catch (e) {
    print('  Cannot convert to double');
  }
}

void controlFlow() {
  print('\n1. IF-ELSE: Check if number is positive, negative, or zero');
  checkNumber(5);
  checkNumber(-3);
  checkNumber(0);
  
  print('\n2. IF-ELSE: Check voting eligibility');
  checkVotingEligibility(20);
  checkVotingEligibility(16);
  checkVotingEligibility(18);
  
  print('\n3. SWITCH CASE: Days of the week');
  for (int day = 1; day <= 7; day++) {
    printDayOfWeek(day);
  }
  printDayOfWeek(8);
  
  print('\n4. FOR LOOP: Print 1 to 10');
  for (int i = 1; i <= 10; i++) {
    print('  $i');
  }
  
  print('\n5. WHILE LOOP: Print 10 to 1');
  int counter = 10;
  while (counter >= 1) {
    print('  $counter');
    counter--;
  }
  
  print('\n6. DO-WHILE LOOP: Print 1 to 5');
  int num = 1;
  do {
    print('  $num');
    num++;
  } while (num <= 5);
}

void checkNumber(int number) {
  if (number > 0) {
    print('  $number is positive');
  } else if (number < 0) {
    print('  $number is negative');
  } else {
    print('  $number is zero');
  }
}

void checkVotingEligibility(int age) {
  if (age >= 18) {
    print('  Age $age: Eligible to vote');
  } else {
    print('  Age $age: Not eligible to vote (must be 18 or older)');
  }
}

void printDayOfWeek(int day) {
  String dayName;
  
  switch (day) {
    case 1:
      dayName = 'Monday';
      break;
    case 2:
      dayName = 'Tuesday';
      break;
    case 3:
      dayName = 'Wednesday';
      break;
    case 4:
      dayName = 'Thursday';
      break;
    case 5:
      dayName = 'Friday';
      break;
    case 6:
      dayName = 'Saturday';
      break;
    case 7:
      dayName = 'Sunday';
      break;
    default:
      dayName = 'Invalid day';
  }
  
  print('  Day $day: $dayName');
}

void complexExample() {
  List<int> numbers = [3, 15, 42, 7, 99, 150, 8, 23, 105, 1, 67, 200];
  
  print('Processing list: $numbers\n');
  
  for (int number in numbers) {
    print('Number: $number');
    
    if (number % 2 == 0) {
      print('  - Even');
    } else {
      print('  - Odd');
    }
    
    String category;
    switch (number) {
      case >= 1 && <= 10:
        category = 'small';
        break;
      case >= 11 && <= 100:
        category = 'medium';
        break;
      case >= 101:
        category = 'large';
        break;
      default:
        category = 'invalid';
    }
    
    print('  - Category: $category');
    print('');
  }
  
  print('Summary Statistics:');
  int evenCount = 0;
  int oddCount = 0;
  int smallCount = 0;
  int mediumCount = 0;
  int largeCount = 0;
  
  for (int number in numbers) {
    if (number % 2 == 0) {
      evenCount++;
    } else {
      oddCount++;
    }
    
    if (number >= 1 && number <= 10) {
      smallCount++;
    } else if (number >= 11 && number <= 100) {
      mediumCount++;
    } else if (number >= 101) {
      largeCount++;
    }
  }
  
  print('  Even numbers: $evenCount');
  print('  Odd numbers: $oddCount');
  print('  Small (1-10): $smallCount');
  print('  Medium (11-100): $mediumCount');
  print('  Large (101+): $largeCount');
}