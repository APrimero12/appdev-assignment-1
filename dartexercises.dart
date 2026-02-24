import 'package:flutter/material.dart';
import 'package:untitled/BankAccount.dart';
import 'package:untitled/Person.dart';

void main() {

  // 1.
  List<String> fruits = ['apple', 'banana', 'orange', 'grapes', 'mango'];
  String lengthStr = fruits.reduce((a, b) => a.length > b.length ? a : b );
  print(lengthStr);

  //2.
  print(sumOfSquares([1, 2, 4, 5]));

  //3.
  var person = Person('Angelo', 21);
  print('${person.name},  ${person.age}');

  //4.
  // optional positional paramters is when it is not required to have a paramter
  // when calling the method.
  print(sum([1, 2, 3]));
  print(sum());

  //5.
  // optional named arguments can have a set value in the paramaters
  // we are required to provide for the params
  print(calculateArea(length: 5, width: 10));
  print(calculateArea(length: 10));

  //6.
  // delays when we print the message
  // I did 5 seconds
  delayedPrints("Hello World", 5000);

  //7.
  var account = Bankaccount();
  account.deposit(500);
  account.withdraw(250);
  account.withdraw(1000);

  //8.
  // removes duplicates numbers in the array
  print(findUniqueElements([1, 2, 3, 2, 4, 4, 5, 7, 8, 5, 5, 4]));

  //9.
  // checks if string reads the same forwards as backwards
  print(isPalindrome('hello'));
  print(isPalindrome('radar'));

  //10.
  //printing the salaries of people between 50,000 and 75,000
  Map<String, double> workerSalaries = {
    'Angelo': 70000,
    'Marc': 10000,
    'Ethan': 4000,
    'Erwen': 55000,
  };

  workerSalaries.forEach((name, salary) {
    if (salary >= 50000 && salary <= 75000) {
      print(name);
    }
  });
}

int sumOfSquares(List<int> numbers) {
  int sum = 0;
  for (var num in numbers) {
    sum += num * num;
  }
  return sum;
}

int sum([List<int> nums  = const []]) {
  int total = 0;
  for (var num in nums) {
    total += num;
  }
  return total;
}

double calculateArea({double length = 0, double width = 0}) {
  if (width < 0) {
    return length * width;
  } else {
    return length * length;
  }
}

Future<void> delayedPrints(String message, int delay) async {
  await Future.delayed(Duration(microseconds: delay));
  print(message);
}

List<int> findUniqueElements(List<int> nums) {
  return nums.toSet().toList();
}

bool isPalindrome(String str) {
  return str == str.split('').reversed.join('');
}
