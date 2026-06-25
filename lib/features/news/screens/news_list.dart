import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:news_app/features/news/components/article_card.dart';
import 'package:news_app/features/news/models/article_model.dart';
import 'package:news_app/features/news/services/news_service.dart';
import 'package:url_launcher/url_launcher.dart';

class NewsList extends StatefulWidget {
  const NewsList({super.key, required this.category});
  final String category;
  @override
  State<NewsList> createState() => _NewsListState();
}

class _NewsListState extends State<NewsList> {
  List<ArticleModel> articels = [];
  bool loading = false;
  int page = 1;
 final int pageSize = 10;
  int totalResult = 0;
  bool hasMore = true;
  bool loadingMore = false;
  Future<void> getNewsByCategory() async {
    setState(() {
      loading = true;
      page = 1;
    });
    final response = await NewsService.getNews(widget.category, pageSize, page);

    setState(() {
      totalResult = response.totalResult;
      articels = response.articels;
      hasMore = totalResult > articels.length;
      loading = false;
    });
  }

  @override
  void initState() {
    super.initState();
    getNewsByCategory();
    controller.addListener(() {
      if (controller.position.pixels >= controller.position.maxScrollExtent*.3) {
        fetchMoreArticels();
      }
    });
  }

  void fetchMoreArticels() async {
    if (!hasMore || loadingMore || loading) return;
    setState(() {
      loadingMore = true;
    });
    // await Future.delayed(Duration(seconds: 3));
    int nextPage = page + 1;
    final response = await NewsService.getNews(
      widget.category,
      pageSize,
      nextPage,
    );
    setState(() {
      page = nextPage;
      articels.addAll(response.articels);
      totalResult = response.totalResult;
      hasMore = totalResult > articels.length;
      loadingMore = false;
    });
  }

  ScrollController controller = ScrollController();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (loading && articels.isEmpty) {
      return Center(child: CircularProgressIndicator());
    }
    return Scaffold(
      body: ListView.builder(
        controller: controller,
        itemCount: articels.length + (loadingMore ? 1 : 0),
        itemBuilder: (context, index) {
          if (index < articels.length) {
            return InkWell(
              onTap: () {
                _lancuhUrl(articels[index].url);
              },
              child: ArticleCard(model: articels[index]),
            );
          }
          return Center(child: CircularProgressIndicator());
        },
      ),
    );
  }

  void _lancuhUrl(String url) async {
    final Uri url0 = Uri.parse(url);
    if (!await launchUrl(url0, mode: LaunchMode.externalApplication)) {
      log('Could not launch $url0');
    }
  }
}


//loading
//success
//error