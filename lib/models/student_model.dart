class StudentModel {
  String? docId;
  final String name;
  final String studentId;
  final String email;
  final String course;
  final int age;

  StudentModel({
    this.docId,
    required this.name,
    required this.studentId,
    required this.email,
    required this.course,
    required this.age,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'studentId': studentId,
      'email': email,
      'course': course,
      'age': age,
    };
  }

  factory StudentModel.fromMap(Map<String, dynamic> map, String documentId) {
    return StudentModel(
      docId: documentId,
      name: map['name'] ?? '',
      studentId: map['studentId'] ?? '',
      email: map['email'] ?? '',
      course: map['course'] ?? '',
      age: map['age'] ?? 0,
    );
  }
}