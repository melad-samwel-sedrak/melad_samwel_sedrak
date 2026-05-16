// import 'dart:math';

// void main() {

//   int degree = Random().nextInt(101);

//   print('the degree : $degree');

//   String grade;

//   if (degree >= 95) {
//     grade = '+A';
//   } else if (degree >= 90) {
//     grade = '-A';
//   } else if (degree >= 85) {
//     grade = '+B';
//   } else if (degree >= 80) {
//     grade = '-B';
//   } else if (degree >= 75) {
//     grade = '+C';
//   } else if (degree >= 70) {
//     grade = '-C';
//   } else if (degree >= 65) {
//     grade = '+D';
//   } else if (degree >= 60) {
//     grade = '-D';
//   } else {
//     grade = 'F';
//   }

//   print('the grade : $grade');
// }
    

  //  switch استخدام طريقة 
  
import 'dart:math';

void main() {
  int degree = Random().nextInt(101);

  print('the degree : $degree');

  
  String grade = switch (degree) {
    >= 95         => '+A',
    >= 90 && < 95 => '-A',
    >= 85 && < 90 => '+B',
    >= 80 && < 85 => '-B',
    >= 75 && < 80 => '+C',
    >= 70 && < 75 => '-C',
    >= 65 && < 70 => '+D',
    >= 60 && < 65 => '-D',
    _             => 'F',  
  };

 
  print('the grade : $grade');
}