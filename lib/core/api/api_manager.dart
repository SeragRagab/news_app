import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../models/article.dart';
import '../../models/source.dart';
import 'api_constants.dart';

class ApiManager {
  static Future<List<Source>> getSources(
      String categoryId, String language) async {
    final json = await _get(EndPoints.sourceApi, {
      if (categoryId != 'all') 'category': categoryId,
      'language': language,
    });
    return (json['sources'] as List).map((e) => Source.fromJson(e)).toList();
  }

  static Future<List<Article>> getNewsBySourceId({
    required String sourceId,
    required String language,
    int page = 1,
    int pageSize = 20,
    String? query,
  }) async {
    final json = await _get(EndPoints.newsApi, {
      'sources': sourceId,
      'language': language,
      'page': '$page',
      'pageSize': '$pageSize',
      if (query != null && query.isNotEmpty) 'q': query,
    });
    return (json['articles'] as List).map((e) => Article.fromJson(e)).toList();
  }

  static Future<Map<String, dynamic>> _get(
      String path, Map<String, String> params) async {
    final url = Uri.https(ApiConstants.baseUrl, path, {
      ...params,
      'apiKey': ApiConstants.apiKey,
    });
    final response = await http.get(url);
    final json = jsonDecode(response.body) as Map<String, dynamic>;
    if (json['status'] != 'ok') {
      throw Exception(json['message'] ?? 'Request failed');
    }
    return json;
  }
}