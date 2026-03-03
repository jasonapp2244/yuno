import 'dart:io';

void main() {
  int times = 0;
  stdout.writeln("Multiplication Table of");
  int table = int.parse(stdin.readLineSync()!);
  stdout.writeln("Enter the number of times to multiply:");
  times = int.parse(stdin.readLineSync()!);

  for (int i = 0; i <= times; i++) {
    print("$table x $i = ${table * i}");
  }
}
