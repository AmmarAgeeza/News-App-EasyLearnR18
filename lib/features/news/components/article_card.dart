import 'package:flutter/material.dart';
import 'package:news_app/features/news/models/article_model.dart';

class ArticleCard extends StatelessWidget {
  const ArticleCard({super.key, required this.model});
  final ArticleModel model;
  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        side: BorderSide(color: Color(0xff131629)),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: .start, //CrossAxisAlignment.start,
          children: [
            //image
            Image.network(model.imageUrl),
            //title
            Text(model.title),
            //desc
            Text(model.desc),
            //author
            Text(model.author),
            //source
            //  Text(model.title),
            //published
            Text(model.publishedAt),
          ],
        ),
      ),
    );
  }
}
