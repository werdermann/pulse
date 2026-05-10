import 'package:go_router/go_router.dart';
import 'package:pulse/presentation/feed/feed_page.dart';

final router = GoRouter(
  routes: [GoRoute(path: '/', builder: (context, state) => const FeedPage())],
);
