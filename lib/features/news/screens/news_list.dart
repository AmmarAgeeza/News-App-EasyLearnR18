import 'package:flutter/material.dart';
import 'package:news_app/features/news/components/article_card.dart';
import 'package:news_app/features/news/models/article_model.dart';

class NewsList extends StatefulWidget {
  const NewsList({super.key});

  @override
  State<NewsList> createState() => _NewsListState();
}

class _NewsListState extends State<NewsList> {
  List<ArticleModel> articels = [
    ArticleModel(
      title: "title",
      content: "content",
      desc: "desc",
      imageUrl:
          "https://a3.espncdn.com/combiner/i?img=%2Fphoto%2F2026%2F0424%2Fr1648329_1296x729_16%2D9.jpg",
      author: "author",
      publishedAt: "publishedAt",
    ),
    ArticleModel(
      title: "title",
      content: "content",
      desc: "desc",
      imageUrl:
          "https://a3.espncdn.com/combiner/i?img=%2Fphoto%2F2026%2F0424%2Fr1648329_1296x729_16%2D9.jpg",
      author: "author",
      publishedAt: "publishedAt",
    ),
    ArticleModel(
      title: "title",
      content: "content",
      desc: "desc",
      imageUrl:
          "https://a3.espncdn.com/combiner/i?img=%2Fphoto%2F2026%2F0424%2Fr1648329_1296x729_16%2D9.jpg",
      author: "author",
      publishedAt: "publishedAt",
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        itemCount: articels.length,
        itemBuilder: (context, index) {
          return ArticleCard(model: articels[index]);
        },
      ),
    );
  }
}
