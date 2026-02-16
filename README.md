# 🎓 Student Management System

A comprehensive command-line Student Management System built with Dart that helps you manage student records, track academic performance, and maintain student data with ease.

## ✨ Features

- **Add Students** - Register new students with unique IDs
- **Display Records** - View all students in a professional table format
- **Search Functionality** - Find students by their ID
- **Update Records** - Modify student marks and information
- **Delete Students** - Remove student records
- **Sort by Performance** - Organize students by total marks
- **Top Student** - Quickly identify the highest-performing student
- **Data Persistence** - Save and load data from JSON file
- **Auto Backup** - Automatic backup creation before saving

## 🚀 Getting Started

### Prerequisites

- Dart SDK (2.12.0 or higher)
- Terminal/Command Prompt

### Installation

1. Clone the repository
```bash
git clone https://github.com/RMRatul/student-management-system.git
cd student-management-system
```

2. Run the application
```bash
dart run main.dart
```

## 📖 Usage

When you run the application, you'll see a menu with the following options:

```
===== Student Management System =====
1. Add Student
2. Display All Students
3. Search Student by ID
4. Update Student Info
5. Delete Student by ID
6. Sort by Total Marks
7. Show Top Student
8. Save to File
9. Exit
```

### Adding a Student

1. Select option `1`
2. Enter student ID (must be unique)
3. Enter student name
4. Enter marks for Bangla, English, and Math
5. The system automatically calculates total and average

### Viewing Students

Select option `2` to see all students in a formatted table showing:
- ID
- Name
- Bangla Marks
- English Marks
- Math Marks
- Total Marks
- Average

## 💾 Data Storage

- Student data is stored in `students.json`
- Automatic backups are created with timestamp when saving
- Data persists between sessions

## 🎨 Features Highlights

### Input Validation
- Ensures valid numeric input for marks
- Prevents duplicate student IDs
- Validates empty fields

### Name Formatting
- Automatically capitalizes names properly
- Example: "john doe" → "John Doe"

### Professional Display
- Color-coded messages (success, error, warning)
- Dynamic column width adjustment
- Clean table formatting

## 📁 File Structure

```
student-management-system/
│
├── main.dart           # Main application file
├── students.json       # Data storage (auto-generated)
└── README.md          # Documentation
```

## 🛠️ Technical Details

**Language:** Dart  
**Data Format:** JSON  
**Storage:** File-based persistence  
**UI:** Command-line interface with ANSI color codes

## 🤝 Contributing

Contributions are welcome! Feel free to:
1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📝 License

This project is open source and available under the [MIT License](LICENSE).

## 👨‍💻 Author

Raihan Mursalin Ratul - [@RMRatul](https://github.com/RMRatul)

## 🙏 Acknowledgments

- Built with Dart programming language
- Inspired by the need for simple student record management

---

⭐ If you find this project useful, please consider giving it a star on GitHub!
