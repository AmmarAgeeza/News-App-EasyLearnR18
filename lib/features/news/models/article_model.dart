class ArticleModel {
  final String title;
  final String content;
  final String desc;
  final String imageUrl;
  final String author;
  final String publishedAt;
  final String url;

  ArticleModel({
    required this.title,
    required this.content,
    required this.desc,
    required this.imageUrl,
    required this.author,
    required this.publishedAt,
    required this.url,
  });

  factory ArticleModel.fromJson(Map<String, dynamic> json) {
    return ArticleModel(
      title: json['title'] ?? "no title",
      content: json['content'] ?? "no content",
      desc: json['description'] ?? "no description",
      imageUrl: json['urlToImage'] ?? "no urlToImage",
      author: json['author'] ?? "no author",
      publishedAt: json['publishedAt'] ?? "no publishedAt",
      url: json['url'] ?? "no url",
    );
  }
}

// {
// "source": {
// "id": null,
// "name": "TMZ"
// },
// "author": "TMZ Staff",
// "title": "Kris Jenner Shouts Out Kardashians' Exes on Father’s Day - TMZ",
// "description": "Kris Jenner gave a wide-ranging Father’s Day tribute Sunday ... and it included several of her famous family’s exes, current co-parents, and loved ones in a single star-packed collage.",
// "url": "https://www.tmz.com/2026/06/21/kris-jenner-posts-for-her-kids-exes-on-fathers-day/",
// "urlToImage": "https://imagez.tmz.com/image/4c/16by9/2026/06/21/4c722d066dd7476ab97f87f722c79a19_xl.jpg",
// "publishedAt": "2026-06-21T17:59:20Z",
// "content": "Kris Jenner gave a wide-ranging Fathers Day tribute Sunday ... and it included several of her famous familys exes, current co-parents, and loved ones in a single star-packed collage. The Kardashian-… [+1191 chars]"
// },
