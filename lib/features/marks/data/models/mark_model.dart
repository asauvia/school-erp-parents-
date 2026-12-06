import '../../domain/entities/mark.dart';

class SubjectMarkModel extends SubjectMark {
  const SubjectMarkModel({
    required super.subject,
    required super.marksObtained,
    required super.maxMarks,
    required super.grade,
    required super.remarks,
  });

  factory SubjectMarkModel.fromJson(Map<String, dynamic> json) {
    return SubjectMarkModel(
      subject: json['subject'] as String,
      marksObtained: (json['marksObtained'] as num).toDouble(),
      maxMarks: (json['maxMarks'] as num).toDouble(),
      grade: json['grade'] as String,
      remarks: json['remarks'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'subject': subject,
      'marksObtained': marksObtained,
      'maxMarks': maxMarks,
      'grade': grade,
      'remarks': remarks,
    };
  }
}

class ExamResultReportModel extends ExamResultReport {
  const ExamResultReportModel({
    required super.examId,
    required super.examTitle,
    required List<SubjectMarkModel> super.results,
  });

  factory ExamResultReportModel.fromJson(Map<String, dynamic> json) {
    final list = (json['results'] as List? ?? []);
    return ExamResultReportModel(
      examId: json['examId'] as String,
      examTitle: json['examTitle'] as String,
      results: list.map((item) => SubjectMarkModel.fromJson(item as Map<String, dynamic>)).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'examId': examId,
      'examTitle': examTitle,
      'results': results.map((item) => (item as SubjectMarkModel).toJson()).toList(),
    };
  }
}
