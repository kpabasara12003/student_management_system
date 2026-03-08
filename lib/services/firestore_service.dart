import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/student_model.dart';

class FirestoreService {
  final CollectionReference<Map<String, dynamic>> studentsRef =
  FirebaseFirestore.instance.collection('students');

  Future<void> addStudent(StudentModel student) async {
    await studentsRef.add(student.toMap());
  }

  Stream<List<StudentModel>> getStudents() {
    return studentsRef.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return StudentModel.fromMap(doc.data(), doc.id);
      }).toList();
    });
  }

  Future<void> updateStudent(StudentModel student) async {
    if (student.docId == null || student.docId!.isEmpty) {
      throw Exception("Student document ID is missing");
    }

    await studentsRef.doc(student.docId).update(student.toMap());
  }

  Future<void> deleteStudent(String docId) async {
    if (docId.isEmpty) {
      throw Exception("Document ID is empty");
    }

    await studentsRef.doc(docId).delete();
  }

  Future<void> deleteStudentByStudentId(String studentId) async {
    final querySnapshot = await studentsRef
        .where('studentId', isEqualTo: studentId)
        .get();

    if (querySnapshot.docs.isEmpty) {
      throw Exception("Student not found");
    }

    for (final doc in querySnapshot.docs) {
      await doc.reference.delete();
    }
  }
}