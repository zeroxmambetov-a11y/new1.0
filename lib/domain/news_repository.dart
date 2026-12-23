import 'news_article.dart';

abstract class NewsRepository {
  List<NewsArticle> getNewsList();
  NewsArticle? getNewsById(int id);
}
