import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pulse/presentation/feed/cubit/feed_cubit.dart';
import 'package:pulse/presentation/feed/widgets/feed_article_list.dart';

class FeedPage extends StatelessWidget {
  const FeedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(create: (create) => FeedCubit());
  }
}

class FeedPageView extends StatelessWidget {
  @visibleForTesting
  const FeedPageView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: FeedArticleList());
  }
}
