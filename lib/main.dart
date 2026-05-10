import 'package:flutter/material.dart';
import 'package:pulse/data/apis/rss_api.dart';
import 'package:pulse/presentation/app/app.dart';

void main() {
  final rssApi = RssApi();

  runApp(App(rssApi: rssApi));
}
