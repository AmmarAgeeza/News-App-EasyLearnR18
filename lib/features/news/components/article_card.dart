import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:news_app/features/news/models/article_model.dart';

class ArticleCard extends StatelessWidget {
  const ArticleCard({super.key, required this.model});
  final ArticleModel model;
  @override
  Widget build(BuildContext context) {
    final hasValidImage =
        model.imageUrl.isNotEmpty &&
        model.imageUrl != "No Image" &&
        Uri.tryParse(model.imageUrl)?.hasAbsolutePath == true;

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
            hasValidImage
                ? CachedNetworkImage(
                    fit: BoxFit.cover,
                    height: 250,
                    width: double.infinity,
                    imageUrl: model.imageUrl,
                    placeholder: (context, url) =>
                        Center(child: CircularProgressIndicator()),
                    errorWidget: (context, url, error) => ErrorImageComponent(),
                  )
                : ErrorImageComponent(),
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

class ErrorImageComponent extends StatelessWidget {
  const ErrorImageComponent({super.key});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      "assets/no_image.jpg",
      height: 250,
      width: double.infinity,
      fit: BoxFit.cover,
    );
  }
}
