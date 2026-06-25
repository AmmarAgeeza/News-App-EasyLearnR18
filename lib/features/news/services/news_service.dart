import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:news_app/features/news/models/article_model.dart';

import '../models/news_response.dart';

class NewsService {
  // get news

  //1. http method [Get]
  //2. url [base url + endpoints + query parameter]
  static Future<NewsResponse> getNews(
    String category,
    int pageSize,
    int page,
  ) async {
    String baseUrl = 'https://newsapi.org/v2/';
    String endpoints = 'top-headlines';
    String apiKey = '4a86ade36cd34a4a87f71eb435b4ff33';
    String url =
        "$baseUrl$endpoints?apiKey=$apiKey&category=$category&pageSize=$pageSize&page=$page";
    final dio = Dio();
    Response response = await dio.get(url);
    // response [status code + body[data] ]
    // log(response.data.toString());
   return NewsResponse.fromJson(response.data);
  }
}
