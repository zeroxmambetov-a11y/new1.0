import 'package:flutter/material.dart';
import '../domain/news_article.dart';

class NewsDetailScreen extends StatelessWidget {
  final NewsArticle article;

  const NewsDetailScreen({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 8),

              // Обложка по центру
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: Image.network(
                  article.imageUrl,
                  width: 180,
                  height: 260,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    width: 180,
                    height: 260,
                    color: Colors.grey.shade200,
                    child: const Icon(Icons.image_not_supported),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Заголовок
              Text(
                article.title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),

              const SizedBox(height: 4),

              // Автор
              Text(
                article.author,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16, color: Colors.grey),
              ),

              const SizedBox(height: 16),
              const Divider(color: Colors.black12),
              const SizedBox(height: 16),

              // 3 колонки характеристик
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 5,
                    child: _InfoColumn(
                      label: 'Género',
                      value: article.category,
                    ),
                  ),
                  Expanded(
                    flex: 4,
                    child: _InfoColumn(label: 'Launched', value: article.date),
                  ),
                  Expanded(
                    flex: 4,
                    child: _InfoColumn(label: 'Size', value: article.readTime),
                  ),
                ],
              ),

              const SizedBox(height: 16),
              const Divider(color: Colors.black12),
              const SizedBox(height: 16),

              // Synopsis
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Synopsis',
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ),
              const SizedBox(height: 8),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  article.fullDescription,
                  style: const TextStyle(
                    fontSize: 14,
                    height: 1.5,
                    color: Colors.black87,
                  ),
                ),
              ),

              const SizedBox(height: 32),

              // Стрелка "Назад" внизу слева (как на макете)
              Align(
                alignment: Alignment.centerLeft,
                child: IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.black),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoColumn extends StatelessWidget {
  final String label;
  final String value;

  const _InfoColumn({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 11, color: Colors.grey)),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            height: 1.3,
            color: Colors.black,
          ),
        ),
      ],
    );
  }
}
