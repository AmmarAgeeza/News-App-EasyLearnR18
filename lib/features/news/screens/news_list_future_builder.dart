// import 'package:flutter/material.dart';
// import 'package:news_app/features/news/components/article_card.dart';
// import 'package:news_app/features/news/models/article_model.dart';
// import 'package:news_app/features/news/services/news_service.dart';

// class NewsViewFutureBuilder extends StatefulWidget {
//   const NewsViewFutureBuilder({super.key, required this.category});
//   final String category;
//   @override
//   State<NewsViewFutureBuilder> createState() => _NewsViewFutureBuilderState();
// }

// class _NewsViewFutureBuilderState extends State<NewsViewFutureBuilder> {
//   List<ArticleModel> articels = [];

//   @override
//   Widget build(BuildContext context) {
//     return FutureBuilder(
//       future: NewsService.getNews(widget.category),
//       builder: (context, snapshot) {
//         //loading
//         if (snapshot.connectionState == ConnectionState.waiting) {
//           return Center(child: CircularProgressIndicator());
//         }
//         //success
//         else if (snapshot.hasData) {
//           List<ArticleModel> articles = snapshot.data!;
//           return NewsViewList(articels: articles);
//         } else if (snapshot.hasError) {
//           return Center(child: Text("Error happened"));
//         } else {
//           return Center(child: CircularProgressIndicator());
//         }
//       },
//     );
//   }
// }

// class NewsViewList extends StatelessWidget {
//   const NewsViewList({super.key, required this.articels});

//   final List<ArticleModel> articels;

//   @override
//   Widget build(BuildContext context) {
//     return ListView.builder(
//       itemCount: articels.length,
//       itemBuilder: (context, index) {
//         return ArticleCard(model: articels[index]);
//       },
//     );
//   }
// }

// //states:
// //loading
// //success
// //error
