import 'dart:math';

void main() {
  int studentScore = Random().nextInt(101);

  print("The Generated Degree is: $studentScore");
  String finalResult;

  if (studentScore >= 95) {
    finalResult = "A+";
  } else if (studentScore >= 90) {
    finalResult = "A-";
  } else if (studentScore >= 85) {
    finalResult = "B+";
  } else if (studentScore >= 80) {
    finalResult = "B-";
  } else if (studentScore >= 75) {
    finalResult = "C+";
  } else if (studentScore >= 70) {
    finalResult = "C-";
  } else if (studentScore >= 65) {
    finalResult = "D+";
  } else if (studentScore >= 60) {
    finalResult = "D-";
  } else {
    finalResult = "F";
  }

  print("The Final Grade is: $finalResult");
}
