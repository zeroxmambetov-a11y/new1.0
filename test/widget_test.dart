import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_new/features/news/domain/entities/news_article_entity.dart';
import 'package:flutter_new/features/news/domain/repositories/news_repository.dart';
import 'package:flutter_new/features/news/domain/usecases/get_news.dart';
import 'package:flutter_new/features/news/presentation/screens/home_screen.dart';

// Подменяем бэкенд: тест не ходит в сеть
class FakeNewsRepository implements NewsRepository {
  @override
  Future<List<NewsArticleEntity>> getNews({int limit = 100}) async {
    return [
      NewsArticleEntity(
        id: 1,
        title: 'Тестовая новость',
        description: 'Описание тестовой новости',
        imageUrl: 'https://example.com/1.jpg',
        publishedAt: DateTime(2026, 12, 12),
        author: 'Автор',
        source: 'Источник',
        url: 'https://example.com',
      ),
    ];
  }
}

void main() {
  testWidgets('Показывает список новостей после загрузки', (tester) async {
    await tester.pumpWidget(
      MaterialApp(home: HomeScreen(getNews: GetNews(FakeNewsRepository()))),
    );

    // Сначала крутится индикатор загрузки
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    await tester.pumpAndSettle();

    expect(find.text('Новости'), findsOneWidget);
    expect(find.text('Тестовая новость'), findsOneWidget);
  });
}
