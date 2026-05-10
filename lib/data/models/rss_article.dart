import 'package:equatable/equatable.dart';

class RssArticle with EquatableMixin {
  const RssArticle({
    required this.title,
    required this.description,
    required this.link,
    required this.publishedAt,
  });

  final String title;
  final String description;
  final Uri link;
  final DateTime publishedAt;

  @override
  List<Object?> get props => [title, description, link];
}
