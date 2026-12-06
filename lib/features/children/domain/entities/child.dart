import 'package:equatable/equatable.dart';

class Child extends Equatable {
  final String id;
  final String name;
  final String className;
  final String section;
  final int rollNumber;
  final String profileImage;
  final double attendancePercentage;
  final double performancePercentage;

  const Child({
    required this.id,
    required this.name,
    required this.className,
    required this.section,
    required this.rollNumber,
    required this.profileImage,
    required this.attendancePercentage,
    required this.performancePercentage,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        className,
        section,
        rollNumber,
        profileImage,
        attendancePercentage,
        performancePercentage,
      ];
}
