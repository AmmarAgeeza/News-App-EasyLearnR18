import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:news_app/features/news/models/article_model.dart';

class NewsService {
  // get news

  //1. http method [Get]
  //2. url [base url + endpoints + query parameter]
  static Future<List<ArticleModel>> getNews(String category) async {
    String baseUrl = 'https://newsapi.org/v2/';
    String endpoints = 'top-headlines';
    String apiKey = '4a86ade36cd34a4a87f71eb435b4ff33';
    String url = "$baseUrl$endpoints?apiKey=$apiKey&category=$category";
    final dio = Dio();
    Response response = await dio.get(url);
    // response [status code + body[data] ]
    // log(response.data.toString());
    log(response.data['articles'][0]['title']);
    List articesAsMap = response.data['articles'];
    //list <map> or list <json>
    // to
    //List<ArticleModel>
    List<ArticleModel> articles = [];
    for (var item in articesAsMap) {
      // articles.add(
      //   ArticleModel(
      //     title: item['title'],
      //     content: content,
      //     desc: desc,
      //     imageUrl: imageUrl,
      //     author: author,
      //     publishedAt: publishedAt,
      //   ),
      // );

      articles.add(ArticleModel.fromJson(item));
    }
    log(articles.length.toString());
    return articles;
  }
}
