import 'dart:io';

void main() {
  List<String> names = [];
  List<List<double>> grades = [];

  stdout.write("Enter the number of students: ");
  int n = int.parse(stdin.readLineSync()!);

  for (int i = 0; i < n; i++) {
    stdout.write("Enter student's name: ");
    String nm = stdin.readLineSync()!;
    names.add(nm);

    stdout.write("Enter the number of subjects: ");
    int subs = int.parse(stdin.readLineSync()!);

    List<double> subG = [];
    for (int j = 0; j < subs; j++) {
      stdout.write("Enter grade for subject ${j + 1}: ");
      double g = double.parse(stdin.readLineSync()!);
      subG.add(g);
    }
    grades.add(subG);
  }

  while (true) {
    print("\n1. Show All Results");
    print("2. Search Student");
    print("3. Exit");
    stdout.write("Choose an option: ");
    String ch = stdin.readLineSync()!;

    if (ch == "1") {
      for (int i = 0; i < names.length; i++) {
        double sum = 0;
        for (double g in grades[i]) {
          sum += g;
        }
        double avg = sum / grades[i].length;

        String sym;
        if (avg >= 90)
          sym = "A";
        else if (avg >= 80)
          sym = "B";
        else if (avg >= 70)
          sym = "C";
        else
          sym = "F";

        print(
          "Name: ${names[i].toUpperCase()}, Average: ${avg.toStringAsFixed(2)}, Grade: $sym",
        );
      }
    } else if (ch == "2") {
      stdout.write("Enter student name: ");
      String q = stdin.readLineSync()!;
      bool ok = false;

      for (int i = 0; i < names.length; i++) {
        if (names[i].toLowerCase() == q.toLowerCase()) {
          double sum = 0;
          for (double g in grades[i]) {
            sum += g;
          }
          double avg = sum / grades[i].length;
          print("Average: ${avg.round()}");
          ok = true;
          break;
        }
      }
      if (!ok) print("Student not found.");
    } else if (ch == "3") {
      break;
    }
  }
}
