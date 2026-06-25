import 'package:news_app/features/news/models/article_model.dart';

class NewsResponse {
  final int totalResult;
  final List<ArticleModel> articels;

  NewsResponse({required this.totalResult, required this.articels});

  factory NewsResponse.fromJson(Map<String, dynamic> json) {
    return NewsResponse(
      totalResult: json['totalResults'],
      articels: (json['articles'] as List)
          .map((e) => ArticleModel.fromJson(e))
          .toList(),
    );
  }
}
