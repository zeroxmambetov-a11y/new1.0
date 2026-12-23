import '../domain/news_article.dart';
import '../domain/news_repository.dart';
import 'news_article_entity.dart';

class NewsRepositoryImpl implements NewsRepository {
  final List<NewsArticleEntity> _mockEntities = const [
    NewsArticleEntity(
      id: 1,
      title: 'No Friend But the Mountains',
      author: 'Behrouz Boochani',
      imageUrl: 'https://covers.openlibrary.org/b/id/9254571-L.jpg',
      shortDescription: 'A powerful memoir of exile and survival.',
      fullDescription:
          'An intimate, powerful, and inspiring memoir by the former First Lady of the United States...',
      category: 'Biography\nAutobiography\nMemoirs',
      date: '2018\nNovember',
      readTime: '448\nPáginas',
    ),
    NewsArticleEntity(
      id: 2,
      title: 'Becoming',
      author: 'Michelle Obama',
      imageUrl: 'https://covers.openlibrary.org/b/id/8941221-L.jpg',
      shortDescription: 'An intimate, powerful, and inspiring memoir.',
      fullDescription:
          'An intimate, powerful, and inspiring memoir by the former First Lady of the United States, now a No.1 Sunday Times bestseller.\n\nIn a life filled with meaning and accomplishment, Michelle Obama has emerged as one of the most iconic...',
      category: 'Biography\nAutobiography\nMemoirs',
      date: '2018\nNovember',
      readTime: '448\nPáginas',
    ),
    NewsArticleEntity(
      id: 3,
      title: 'This is going to hurt',
      author: 'Adam Kay',
      imageUrl: 'https://covers.openlibrary.org/b/id/10412693-L.jpg',
      shortDescription: 'Secret diaries of a junior doctor.',
      fullDescription:
          'Hilarious, horrifying and heartbreaking, this diary is everything you wanted to know about life on and off the hospital ward.',
      category: 'Humor\nMedicine\nMemoir',
      date: '2017\nSeptember',
      readTime: '282\nPáginas',
    ),
    NewsArticleEntity(
      id: 4,
      title: 'Ordinary people',
      author: 'Diana Evans',
      imageUrl: 'https://covers.openlibrary.org/b/id/9256139-L.jpg',
      shortDescription: 'A novel about love, marriage and modern life.',
      fullDescription:
          'A beautifully observed novel about two couples navigating love and life in London.',
      category: 'Fiction\nNovel',
      date: '2018\nMay',
      readTime: '336\nPáginas',
    ),
    // --- Новые 4 новости ---
    NewsArticleEntity(
      id: 5,
      title: 'The Silent Patient',
      author: 'Alex Michaelides',
      imageUrl: 'https://covers.openlibrary.org/b/id/10412709-L.jpg',
      shortDescription:
          'A psychological thriller about a woman who stops speaking.',
      fullDescription:
          'Alicia Berenson’s life is seemingly perfect. A famous painter married to an in-demand fashion photographer, she lives in a grand house in one of London’s most desirable areas. One evening her husband Gabriel returns home late from a fashion shoot, and Alicia shoots him five times in the face, and then never speaks another word.',
      category: 'Thriller\nMystery\nFiction',
      date: '2019\nFebruary',
      readTime: '336\nPáginas',
    ),
    NewsArticleEntity(
      id: 6,
      title: 'Normal People',
      author: 'Sally Rooney',
      imageUrl: 'https://covers.openlibrary.org/b/id/10386587-L.jpg',
      shortDescription: 'A story of mutual fascination, friendship and love.',
      fullDescription:
          'Connell and Marianne grew up in the same small town in the west of Ireland, but the similarities end there. In school, Connell is popular and well-liked, while Marianne is lonely and isolated. But when Connell comes to pick his mother up from her cleaning job at Marianne’s house, a strange and indelible connection grows between the two teenagers.',
      category: 'Fiction\nRomance\nNovel',
      date: '2018\nAugust',
      readTime: '266\nPáginas',
    ),
    NewsArticleEntity(
      id: 7,
      title: 'Educated',
      author: 'Tara Westover',
      imageUrl: 'https://covers.openlibrary.org/b/id/8951083-L.jpg',
      shortDescription:
          'A memoir about self-invention and the power of education.',
      fullDescription:
          'Born to survivalists in the mountains of Idaho, Tara Westover was seventeen the first time she set foot in a classroom. Her family was so isolated from mainstream society that there was no one to ensure the children received an education, and no one to intervene when one of Tara’s older brothers became violent.',
      category: 'Biography\nMemoir\nEducation',
      date: '2018\nFebruary',
      readTime: '352\nPáginas',
    ),
    NewsArticleEntity(
      id: 8,
      title: 'The Midnight Library',
      author: 'Matt Haig',
      imageUrl: 'https://covers.openlibrary.org/b/id/10521215-L.jpg',
      shortDescription: 'A novel about all the lives you could have lived.',
      fullDescription:
          'Between life and death there is a library, and within that library, the shelves go on forever. Every book provides a chance to try another life you could have lived. To see how things would be if you had made other choices... Would you have done anything different, if you had the chance to undo your regrets?',
      category: 'Fiction\nFantasy\nContemporary',
      date: '2020\nAugust',
      readTime: '304\nPáginas',
    ),
  ];

  @override
  List<NewsArticle> getNewsList() {
    return _mockEntities.map((e) => e.toDomain()).toList();
  }

  @override
  NewsArticle? getNewsById(int id) {
    try {
      return _mockEntities.firstWhere((e) => e.id == id).toDomain();
    } catch (_) {
      return null;
    }
  }
}
