import '../domain/news_article.dart';

class NewsArticleEntity {
  final int id;
  final String title;
  final String author;
  final String imageUrl;
  final String shortDescription;
  final String fullDescription;
  final String category;
  final String date;
  final String readTime;

  const NewsArticleEntity({
    required this.id,
    required this.title,
    required this.author,
    required this.imageUrl,
    required this.shortDescription,
    required this.fullDescription,
    required this.category,
    required this.date,
    required this.readTime,
  });

  // Маппер Entity -> Domain
  NewsArticle toDomain() {
    return NewsArticle(
      id: id,
      title: title,
      author: author,
      imageUrl: imageUrl,
      shortDescription: shortDescription,
      fullDescription: fullDescription,
      category: category,
      date: date,
      readTime: readTime,
    );
  }
}
