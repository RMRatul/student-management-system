import 'dart:io';
import 'dart:convert';

// Color codes
const String reset = "\x1B[0m";
const String green = "\x1B[32m";
const String red = "\x1B[31m";
const String yellow = "\x1B[33m";

void main() {
  List<Map<String, dynamic>> students = loadFromFile();

  while (true) {
    print("\n===== Student Management System =====");
    print("1. Add Student");
    print("2. Display All Students");
    print("3. Search Student by ID");
    print("4. Update Student Info");
    print("5. Delete Student by ID");
    print("6. Sort by Total Marks");
    print("7. Show Top Student");
    print("8. Save to File");
    print("9. Exit");

    stdout.write("Enter your choice: ");
    String? choice = stdin.readLineSync();

    switch (choice) {
      case '1':
        addStudent(students);
        break;
      case '2':
        displayStudents(students);
        break;
      case '3':
        searchStudent(students);
        break;
      case '4':
        updateStudent(students);
        break;
      case '5':
        deleteStudent(students);
        break;
      case '6':
        sortStudents(students);
        break;
      case '7':
        showTopStudent(students);
        break;
      case '8':
        saveToFile(students);
        break;
      case '9':
        saveToFile(students);
        print("${green}Program exited.$reset");
        return;
      default:
        print("${red}Invalid choice! Try again.$reset");
    }
  }
}

//=========================
// Add Student
//=========================
void addStudent(List<Map<String, dynamic>> students) {
  stdout.write("Enter ID: ");
  String? id = stdin.readLineSync()?.trim();

  if (id == null || id.isEmpty) {
    print("${yellow}⚠ ID cannot be empty!${reset}");
    return;
  }

  for (var s in students) {
    if (s['id'] == id) {
      print("${red}❌ ID already exists!${reset}");
      return;
    }
  }

  stdout.write("Enter Name: ");
  String? name = stdin.readLineSync()?.trim();

  if (name == null || name.isEmpty) {
    print("${yellow}⚠ Name cannot be empty!${reset}");
    return;
  }

  // Capitalize each word
  name = name.split(' ').map((e) => e.isEmpty ? e : '${e[0].toUpperCase()}${e.substring(1).toLowerCase()}').join(' ');

  int bangla = getValidNumber("Enter Bangla Marks: ");
  int english = getValidNumber("Enter English Marks: ");
  int math = getValidNumber("Enter Math Marks: ");

  int total = bangla + english + math;
  double average = total / 3;

  students.add({
    "id": id,
    "name": name,
    "bangla": bangla,
    "english": english,
    "math": math,
    "total": total,
    "average": average
  });

  print("${green}✅ Student added successfully!${reset}");
}

//=========================
// Display Students (Professional Table)
//=========================
void displayStudents(List<Map<String, dynamic>> students) {
  if (students.isEmpty) {
    print("${yellow}No students available.${reset}");
    return;
  }

  // Determine max width for each column
  int idWidth = 2;
  int nameWidth = 4;
  int banglaWidth = "Bangla".length;
  int englishWidth = "English".length;
  int mathWidth = "Math".length;
  int totalWidth = "Total".length;
  int avgWidth = "Average".length;

  for (var s in students) {
    if (s['id'].length > idWidth) idWidth = s['id'].length;
    if (s['name'].length > nameWidth) nameWidth = s['name'].length;
    if (s['bangla'].toString().length > banglaWidth) banglaWidth = s['bangla'].toString().length;
    if (s['english'].toString().length > englishWidth) englishWidth = s['english'].toString().length;
    if (s['math'].toString().length > mathWidth) mathWidth = s['math'].toString().length;
    if (s['total'].toString().length > totalWidth) totalWidth = s['total'].toString().length;
    if (s['average'].toStringAsFixed(2).length > avgWidth) avgWidth = s['average'].toStringAsFixed(2).length;
  }

  // Print header
  print("\n" + "=" * (idWidth+nameWidth+banglaWidth+englishWidth+mathWidth+totalWidth+avgWidth+25));
  print(
    "${pad('ID', idWidth)} | "
    "${pad('Name', nameWidth)} | "
    "${pad('Bangla', banglaWidth)} | "
    "${pad('English', englishWidth)} | "
    "${pad('Math', mathWidth)} | "
    "${pad('Total', totalWidth)} | "
    "${pad('Average', avgWidth)}"
  );
  print("-" * (idWidth+nameWidth+banglaWidth+englishWidth+mathWidth+totalWidth+avgWidth+25));

  for (var s in students) {
    print(
      "${pad(s['id'], idWidth)} | "
      "${pad(s['name'], nameWidth)} | "
      "${pad(s['bangla'].toString(), banglaWidth)} | "
      "${pad(s['english'].toString(), englishWidth)} | "
      "${pad(s['math'].toString(), mathWidth)} | "
      "${pad(s['total'].toString(), totalWidth)} | "
      "${pad(s['average'].toStringAsFixed(2), avgWidth)}"
    );
  }
  print("=" * (idWidth+nameWidth+banglaWidth+englishWidth+mathWidth+totalWidth+avgWidth+25));
}

//=========================
// Search Student
//=========================
void searchStudent(List<Map<String, dynamic>> students) {
  stdout.write("Enter ID to search: ");
  String? searchId = stdin.readLineSync()?.trim();

  for (var s in students) {
    if (s['id'] == searchId) {
      print("\n🎯 Student Found:");
      print("Name: ${s['name']}");
      print("Bangla: ${s['bangla']}");
      print("English: ${s['english']}");
      print("Math: ${s['math']}");
      print("Total: ${s['total']}");
      print("Average: ${s['average'].toStringAsFixed(2)}");
      return;
    }
  }
  print("${red}❌ Student not found.${reset}");
}

//=========================
// Update Student
//=========================
void updateStudent(List<Map<String, dynamic>> students) {
  stdout.write("Enter ID to update: ");
  String? id = stdin.readLineSync()?.trim();

  for (var s in students) {
    if (s['id'] == id) {
      print("Enter new marks:");
      int bangla = getValidNumber("Bangla: ");
      int english = getValidNumber("English: ");
      int math = getValidNumber("Math: ");

      s['bangla'] = bangla;
      s['english'] = english;
      s['math'] = math;
      s['total'] = bangla + english + math;
      s['average'] = s['total'] / 3;

      print("${green}✅ Student updated successfully!${reset}");
      return;
    }
  }
  print("${red}❌ Student not found.${reset}");
}

//=========================
// Delete Student
//=========================
void deleteStudent(List<Map<String, dynamic>> students) {
  stdout.write("Enter ID to delete: ");
  String? id = stdin.readLineSync()?.trim();

  int before = students.length;
  students.removeWhere((s) => s['id'] == id);

  if (students.length < before) {
    print("${green}✅ Student deleted successfully!${reset}");
  } else {
    print("${red}❌ Student not found.${reset}");
  }
}

//=========================
// Sort Students
//=========================
void sortStudents(List<Map<String, dynamic>> students) {
  if (students.isEmpty) {
    print("${yellow}No students to sort.${reset}");
    return;
  }
  students.sort((a, b) => b['total'].compareTo(a['total']));
  print("${green}✅ Students sorted by total marks (High to Low).${reset}");
}

//=========================
// Show Top Student
//=========================
void showTopStudent(List<Map<String, dynamic>> students) {
  if (students.isEmpty) {
    print("${yellow}No students available.${reset}");
    return;
  }

  students.sort((a, b) => b['total'].compareTo(a['total']));
  var top = students.first;

  print("\n🏆 Top Student");
  print("ID: ${top['id']}");
  print("Name: ${top['name']}");
  print("Total: ${top['total']}");
  print("Average: ${top['average'].toStringAsFixed(2)}");
}

//=========================
// Save Data to File with Backup
//=========================
void saveToFile(List<Map<String, dynamic>> students) {
  File file = File('students.json');

  // Backup
  if (file.existsSync()) {
    String backupName = 'students_backup_${DateTime.now().millisecondsSinceEpoch}.json';
    file.copySync(backupName);
    print("${green}✅ Backup saved as $backupName${reset}");
  }

  file.writeAsStringSync(jsonEncode(students));
  print("${green}✅ Data saved to students.json${reset}");
}

//=========================
// Load Data from File
//=========================
List<Map<String, dynamic>> loadFromFile() {
  File file = File('students.json');
  if (!file.existsSync()) return [];

  String content = file.readAsStringSync();
  List data = jsonDecode(content);
  return data.cast<Map<String, dynamic>>();
}

//=========================
// Input Validation
//=========================
int getValidNumber(String message) {
  while (true) {
    stdout.write(message);
    String? input = stdin.readLineSync();

    if (int.tryParse(input ?? "") != null) {
      return int.parse(input!);
    }
    print("${yellow}⚠ Please enter a valid number.${reset}");
  }
}

//=========================
// Padding Helper for Table
//=========================
String pad(String text, int width) {
  return text.padRight(width);
}
