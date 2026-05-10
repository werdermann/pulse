import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pulse/data/apis/rss_api.dart';
import 'package:pulse/data/repositories/rss_repository.dart';
import 'package:pulse/routing/router.dart';

class App extends StatelessWidget {
  const App({required this.rssApi, super.key});

  final RssApi rssApi;

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider(
      create: (_) => RssRepository(rssApi: rssApi),
      child: MaterialApp.router(routerConfig: router),
    );
  }
}
