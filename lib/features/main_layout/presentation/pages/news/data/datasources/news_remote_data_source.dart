import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:injectable/injectable.dart';
import 'package:news/core/error/exceptions.dart';
import 'package:news/core/network/api_constants.dart';
import 'package:news/features/main_layout/presentation/pages/news/data/models/article_model.dart';
import 'package:news/features/main_layout/presentation/pages/news/data/models/source_model.dart';

abstract class NewsRemoteDataSource {
  Future<List<SourceModel>> getSources(String categoryId);

  Future<List<ArticleModel>> getArticlesBySource(String sourceId);

  Future<List<ArticleModel>> searchArticles(String query);
}

@LazySingleton(as: NewsRemoteDataSource)
class NewsRemoteDataSourceImpl implements NewsRemoteDataSource {
  final http.Client _client;

  const NewsRemoteDataSourceImpl(this._client);

  @override
  Future<List<SourceModel>> getSources(String categoryId) async {
    final uri = Uri.https(
      ApiConstants.baseUrl,
      ApiConstants.sourcesEndpoint,
      {
        'apiKey': ApiConstants.apiKey,
        'category': categoryId,
      },
    );

    final json = await _getJson(uri);
    final rawSources = json['sources'] as List<dynamic>? ?? [];
    return rawSources
        .whereType<Map<String, dynamic>>()
        .map(SourceModel.fromJson)
        .toList();
  }

  @override
  Future<List<ArticleModel>> getArticlesBySource(String sourceId) async {
    final uri = Uri.https(
      ApiConstants.baseUrl,
      ApiConstants.articlesEndpoint,
      {
        'apiKey': ApiConstants.apiKey,
        'sources': sourceId,
      },
    );

    final json = await _getJson(uri);
    final rawArticles = json['articles'] as List<dynamic>? ?? [];
    return rawArticles
        .whereType<Map<String, dynamic>>()
        .map(ArticleModel.fromJson)
        .toList();
  }

  @override
  Future<List<ArticleModel>> searchArticles(String query) async {
    final uri = Uri.https(
      ApiConstants.baseUrl,
      ApiConstants.articlesEndpoint,
      {
        'apiKey': ApiConstants.apiKey,
        'q': query,
      },
    );

    final json = await _getJson(uri);
    final rawArticles = json['articles'] as List<dynamic>? ?? [];
    return rawArticles
        .whereType<Map<String, dynamic>>()
        .map(ArticleModel.fromJson)
        .toList();
  }

  Future<Map<String, dynamic>> _getJson(Uri uri) async {
    try {
      final response = await _client.get(uri);
      final decoded = jsonDecode(response.body);

      if (decoded is! Map<String, dynamic>) {
        throw ServerException(
          message: 'Invalid server response format.',
          statusCode: response.statusCode,
        );
      }

      if (response.statusCode != 200 || decoded['status'] == 'error') {
        throw ServerException(
          message: (decoded['message'] as String?) ??
              'Server error (${response.statusCode}).',
          statusCode: response.statusCode,
        );
      }

      return decoded;
    } on SocketException {
      throw const NetworkException();
    } on http.ClientException catch (e) {
      throw NetworkException(message: e.message);
    } on FormatException {
      throw const ServerException(message: 'Failed to parse server response.');
    }
  }
}
