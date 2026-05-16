 
class Person {
  String name;
  int _age; 
 
  Person(this.name, this._age);
  int get age => _age;
 
  set age(int value) {
    if (value > 0) {
      _age = value;
    } else {
      print('Age must be positive!');
    }
  }
}
 
abstract class Skills {
  void programming();
  void communication();
}
 
class Employee extends Person {
  double salary;
   
  static String universityName = "Sohag University";
 
  Employee(String name, int age, this.salary) : super(name, age);
 
  void showInfo() {
    print('University: $universityName');
    print('Name: $name');
    print('Age: $age');
    print('Salary: ${salary.round()}');
  }
}
 
class Developer extends Employee implements Skills {
  
  Developer({required String name, required int age, required double salary}) 
      : super(name, age, salary);

 
  @override
  void programming() {
    print('Programming skill: Dart developer');
  }

  @override
  void communication() {
    print('Communication skill: Good team communication');
  }
}

void main() {
  
  Developer dev = Developer(name: 'Melad', age: 22, salary: 5000.0);
 
  dev.showInfo();
  dev.programming();
  dev.communication();
}