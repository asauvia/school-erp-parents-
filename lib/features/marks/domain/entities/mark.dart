import 'package:equatable/equatable.dart';

class SubjectMark extends Equatable {
  final String subject;
  final double marksObtained;
  final double maxMarks;
  final String grade;
  final String remarks;

  const SubjectMark({
    required this.subject,
    required this.marksObtained,
    required this.maxMarks,
    required this.grade,
    required this.remarks,
  });

  @override
  List<Object?> get props => [subject, marksObtained, maxMarks, grade, remarks];
}

class ExamResultReport extends Equatable {
  final String examId;
  final String examTitle;
  final List<SubjectMark> results;

  const ExamResultReport({
    required this.examId,
    required this.examTitle,
    required this.results,
  });

  @override
  List<Object?> get props => [examId, examTitle, results];
}
