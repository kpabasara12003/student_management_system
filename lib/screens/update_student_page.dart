import 'package:flutter/material.dart';
import '../models/student_model.dart';
import '../services/firestore_service.dart';

class UpdateStudentPage extends StatefulWidget {
  final StudentModel student;

  const UpdateStudentPage({super.key, required this.student});

  @override
  State<UpdateStudentPage> createState() => _UpdateStudentPageState();
}

class _UpdateStudentPageState extends State<UpdateStudentPage> {
  late TextEditingController _nameController;
  late TextEditingController _studentIdController;
  late TextEditingController _emailController;
  late TextEditingController _courseController;
  late TextEditingController _ageController;

  final FirestoreService _firestoreService = FirestoreService();

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.student.name);
    _studentIdController =
        TextEditingController(text: widget.student.studentId);
    _emailController = TextEditingController(text: widget.student.email);
    _courseController = TextEditingController(text: widget.student.course);
    _ageController =
        TextEditingController(text: widget.student.age.toString());
  }

  Future<void> _update() async {
    final updatedStudent = StudentModel(
      docId: widget.student.docId,
      name: _nameController.text.trim(),
      studentId: _studentIdController.text.trim(),
      email: _emailController.text.trim(),
      course: _courseController.text.trim(),
      age: int.tryParse(_ageController.text.trim()) ?? 0,
    );

    await _firestoreService.updateStudent(updatedStudent);

    if (mounted) {
      Navigator.pop(context);
    }
  }

  InputDecoration _input(String label) {
    return InputDecoration(
      labelText: label,
      border: const OutlineInputBorder(),
      enabledBorder: const OutlineInputBorder(
        borderSide: BorderSide(color: Colors.green, width: 1.5),
      ),
      focusedBorder: const OutlineInputBorder(
        borderSide: BorderSide(color: Colors.green, width: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5FFF5),
      appBar: AppBar(
        title: const Text('Update Student'),
        centerTitle: true,
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: _nameController, decoration: _input('Name')),
            const SizedBox(height: 12),

            TextField(
                controller: _studentIdController,
                decoration: _input('Student ID')),
            const SizedBox(height: 12),

            TextField(
                controller: _emailController,
                decoration: _input('Email')),
            const SizedBox(height: 12),

            TextField(
                controller: _courseController,
                decoration: _input('Course')),
            const SizedBox(height: 12),

            TextField(
              controller: _ageController,
              keyboardType: TextInputType.number,
              decoration: _input('Age'),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              height: 45,
              child: ElevatedButton(
                onPressed: _update,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                ),
                child: const Text("Update"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}