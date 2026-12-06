import '../../domain/entities/child.dart';

class ChildModel extends Child {
  const ChildModel({
    required super.id,
    required super.name,
    required super.className,
    required super.section,
    required super.rollNumber,
    required super.profileImage,
    required super.attendancePercentage,
    required super.performancePercentage,
  });

  factory ChildModel.fromJson(Map<String, dynamic> json) {
    return ChildModel(
      id: json['id'] as String,
      name: json['name'] as String,
      className: json['className'] as String,
      section: json['section'] as String,
      rollNumber: json['rollNumber'] as int,
      profileImage: json['profileImage'] as String,
      attendancePercentage: (json['attendancePercentage'] as num).toDouble(),
      performancePercentage: (json['performancePercentage'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'className': className,
      'section': section,
      'rollNumber': rollNumber,
      'profileImage': profileImage,
      'attendancePercentage': attendancePercentage,
      'performancePercentage': performancePercentage,
    };
  }
}
