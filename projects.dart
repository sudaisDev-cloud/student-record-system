import 'dart:io';

class students {
  String? name;
  int? id;
  int? age;
  String? grade;
  students(this.name, this.id, this.age, this.grade);
  void display() {
    print("name: $name");
    print("id: $id");
    print("age: $age");
    print("grade: $grade");
  }
}

void main() {
  // students s = students();
  // s.display();
  var student = [];
  while (true) {
    print("*********student record system*******");
    print("1. add student");
    print("2. view all student");
    print("3. remove student");
    print("4. exit the system");
    stdout.write("enter you choice: ");
    int choice = int.parse(stdin.readLineSync()!);
    if (choice == 1) {
      //add student
      stdout.write("enter name of student: ");
      String name = stdin.readLineSync()!;
      stdout.write("enter the id of the student: ");
      int id = int.parse(stdin.readLineSync()!);
      stdout.write("enter age of the student: ");
      int age = int.parse(stdin.readLineSync()!);
      stdout.write("enter the grade of the student: ");
      String garde = stdin.readLineSync()!;
      student.add(students(name, age, id, garde));

      print("****student add successfully*****");

      //view all student
    } else if (choice == 2) {
      if (student.isEmpty) {
        print("no student record");
      } else {
        for (var s in student) {
          s.display();
        }
      }

      //remove student
    } else if (choice == 3) {
      if (student.isEmpty) {
        print("no student record ");
      } else {
        stdout.write("enter the name of student to remove: ");
        String name = stdin.readLineSync()!;
        student.removeWhere((s) => s.name == name);
        print("student remove");
      }
    } else if (choice == 4) {
      print("the program is finish");
      break;
    } else {
      print('enter valid choice');
    }
  }
}
