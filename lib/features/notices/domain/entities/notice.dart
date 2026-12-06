import 'package:equatable/equatable.dart';

class Notice extends Equatable {
  final String id;
  final String title;
  final String content;
  final DateTime date;
  final String category;
  final String author;
  final String? attachmentUrl;

  const Notice({
    required this.id,
    required this.title,
    required this.content,
    required this.date,
    required this.category,
    required this.author,
    this.attachmentUrl,
  });

  @override
  List<Object?> get props => [id, title, content, date, category, author, attachmentUrl];
}
