import 'package:equatable/equatable.dart';
import 'package:pulse/data/models/rss_article.dart';

class RssChannel with EquatableMixin {
  const RssChannel({
    required this.title,
    required this.link,
    required this.articles,
  });

  final String title;
  final Uri link;
  final List<RssArticle> articles;

  @override
  List<Object?> get props => [title, link, articles];
}
