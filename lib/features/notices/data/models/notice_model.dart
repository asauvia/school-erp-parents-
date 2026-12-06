import '../../domain/entities/notice.dart';

class NoticeModel extends Notice {
  const NoticeModel({
    required super.id,
    required super.title,
    required super.content,
    required super.date,
    required super.category,
    required super.author,
    super.attachmentUrl,
  });

  factory NoticeModel.fromJson(Map<String, dynamic> json) {
    return NoticeModel(
      id: json['id'] as String,
      title: json['title'] as String,
      content: json['content'] as String,
      date: DateTime.parse(json['date'] as String),
      category: json['category'] as String,
      author: json['author'] as String,
      attachmentUrl: json['attachmentUrl'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'content': content,
      'date': date.toIso8601String().substring(0, 10),
      'category': category,
      'author': author,
      'attachmentUrl': attachmentUrl,
    };
  }
}
