import 'dart:io';

void main() {
  List<String> studentNames = [];
  List<List<double>> studentGrades = [];

 
  int? numberOfStudents;
  while (numberOfStudents == null) {
    print('Enter the number of students:');
    String? input = stdin.readLineSync();
    numberOfStudents = int.tryParse(input ?? '');
    if (numberOfStudents == null) print('Invalid input. Please enter a number.');
  }

 
  for (int i = 0; i < numberOfStudents; i++) {
    print('\n--- Student ${i + 1} ---');
     
    print('Enter student name:');
    String name = stdin.readLineSync() ?? 'Unknown';
    studentNames.add(name);
 
    int? numSubjects;
    while (numSubjects == null) {
      print('Enter number of subjects for $name:');
      numSubjects = int.tryParse(stdin.readLineSync() ?? '');
      if (numSubjects == null) print('Invalid number of subjects.');
    }

   
    List<double> grades = [];
    for (int j = 0; j < numSubjects; j++) {
      double? grade;
      while (grade == null) {
        print('Enter grade for subject ${j + 1}:');
        grade = double.tryParse(stdin.readLineSync() ?? '');
        if (grade == null) print('Invalid grade. Enter a number.');
      }
      grades.add(grade);
    }
    studentGrades.add(grades);
  }

 
  while (true) {
    print('\n********** MENU **********');
    print('1. Show All Results');
    print('2. Search Student');
    print('3. Exit');
    print('Choose an option:');
    
    String? choice = stdin.readLineSync();

    if (choice == '1') {
    
      print('\n--- All Student Results ---');
      for (int i = 0; i < studentNames.length; i++) {
        double average = studentGrades[i].reduce((a, b) => a + b) / studentGrades[i].length;
        
        
        String letterGrade = switch (average) {
          >= 90 => 'A',
          >= 80 => 'B',
          >= 70 => 'C',
          _     => 'F',
        };

        print('Name: ${studentNames[i].toUpperCase()} | Average: ${average.toStringAsFixed(2)} | Grade: $letterGrade');
      }

    } else if (choice == '2') {
    
      print('\nEnter student name to search:');
      String searchName = stdin.readLineSync() ?? '';
      int index = studentNames.indexWhere((name) => name.toLowerCase() == searchName.toLowerCase());

      if (index != -1) {
        double average = studentGrades[index].reduce((a, b) => a + b) / studentGrades[index].length;
        print('Student found: ${studentNames[index]}');
        print('Average Grade (Rounded): ${average.round()}');
      } else {
        print('Error: Student name not found.');
      }

    } else if (choice == '3') {
     
      print('Exiting program');
      break;
    } else {
      print('Invalid choice. Please try again.');
    }
  }
}