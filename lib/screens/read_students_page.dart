import 'package:flutter/material.dart';
import '../models/student_model.dart';
import '../services/firestore_service.dart';
import 'update_student_page.dart';

class ReadStudentsPage extends StatelessWidget {
  const ReadStudentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final FirestoreService firestoreService = FirestoreService();

    return Scaffold(
      backgroundColor: const Color(0xFFF5FFF5),
      appBar: AppBar(
        title: const Text("Read Students"),
        backgroundColor: Colors.green,
        centerTitle: true,
      ),
      body: StreamBuilder<List<StudentModel>>(
        stream: firestoreService.getStudents(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          }

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final students = snapshot.data ?? [];

          if (students.isEmpty) {
            return const Center(child: Text("No students found"));
          }

          return ListView.builder(
            itemCount: students.length,
            itemBuilder: (context, index) {
              final student = students[index];

              return Container(
                margin: const EdgeInsets.all(8),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.green, width: 1.5),
                  borderRadius: BorderRadius.circular(4),
                  color: Colors.white,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Name: ${student.name}"),
                    Text("ID: ${student.studentId}"),
                    Text("Email: ${student.email}"),
                    Text("Course: ${student.course}"),
                    Text("Age: ${student.age}"),
                    Text("DocID: ${student.docId ?? 'NULL'}"),

                    const SizedBox(height: 10),

                    Row(
                      children: [
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                          ),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    UpdateStudentPage(student: student),
                              ),
                            );
                          },
                          child: const Text("Update"),
                        ),

                        const SizedBox(width: 10),

                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red,
                          ),
                          onPressed: () async {
                            try {
                              if (student.docId == null ||
                                  student.docId!.isEmpty) {
                                throw Exception("docId is null");
                              }

                              await firestoreService
                                  .deleteStudent(student.docId!);

                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                    content: Text("Student deleted")),
                              );
                            } catch (e) {
                              debugPrint("DELETE ERROR: $e");
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                    content: Text("Delete failed: $e")),
                              );
                            }
                          },
                          child: const Text("Delete"),
                        ),
                      ],
                    )
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}