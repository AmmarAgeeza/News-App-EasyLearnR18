import 'package:flutter/material.dart';
import 'package:news_app/app/app.dart';

import 'features/news/services/news_service.dart';

void main() async {
  NewsService.getNews('sports');
  runApp(const MyApp());
}
