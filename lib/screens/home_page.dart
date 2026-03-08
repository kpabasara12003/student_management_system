import 'package:flutter/material.dart';
import 'create_student_page.dart';
import 'read_students_page.dart';
import 'delete_student_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    CreateStudentPage(),
    ReadStudentsPage(),
    DeleteStudentPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.black54,
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: SizedBox(),
            label: 'Create',
          ),
          BottomNavigationBarItem(
            icon: SizedBox(),
            label: 'Read',
          ),
          BottomNavigationBarItem(
            icon: SizedBox(),
            label: 'Delete',
          ),
        ],
      ),
    );
  }
}