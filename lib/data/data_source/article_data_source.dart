import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart';
import 'package:new_up/core/exceptions/exceptions.dart';
import 'package:new_up/data/models/article_model.dart';

String base = 'https://newsapi.org/v2';
String apikey = '4272499deada4ed0996de569af116bce';

abstract class ArticleDataSource {
  Future<List<ArticleModel>> getArticles();
}

class ArticleDataSourceImpl implements ArticleDataSource {
  final Client client = Client();

  @override
  Future<List<ArticleModel>> getArticles() async {
    try {
      final response = await client
          .get(Uri.parse('$base/top-headlines?country=us&apiKey=$apikey'))
          .timeout(
            const Duration(seconds: 10),
            onTimeout: () {
              throw TimeoutException('Request timed out after 10 seconds');
            },
          );

      if (response.statusCode == 200) {
        final body = json.decode(response.body);

        if (body['status'] == 'error') {
          throw Exception('API Error: ${body['message'] ?? 'Unknown error'}');
        }

        final articles = body['articles'] as List?;
        if (articles == null) {
          throw Exception('Invalid response format: articles field is missing');
        }

        return articles.map((article) {
          try {
            return ArticleModel.fromJson(article as Map<String, dynamic>);
          } catch (e) {
            throw Exception('Failed to parse article: $e');
          }
        }).toList();
      } else if (response.statusCode == 401) {
        throw Exception('Unauthorized: Invalid API key');
      } else if (response.statusCode == 429) {
        throw Exception('Too many requests: Rate limit exceeded');
      } else if (response.statusCode >= 500) {
        throw Exception('Server error: ${response.statusCode}');
      } else {
        throw Exception('Failed to load articles: ${response.statusCode}');
      }
    } on SocketException {
      throw Exception('No internet connection');
    } on TimeoutException catch (e) {
      throw Exception(e.message);
    } on FormatException {
      throw Exception('Invalid response format');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }
}
