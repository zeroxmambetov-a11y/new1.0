class NewsArticle {
  final int id;
  final String title;
  final String author;
  final String imageUrl;
  final String shortDescription;
  final String fullDescription;
  final String category;
  final String date;
  final String readTime;

  const NewsArticle({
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
}
