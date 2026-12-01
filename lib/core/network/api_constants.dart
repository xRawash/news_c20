class ApiConstants {
  const ApiConstants._();

  static const String baseUrl = 'newsapi.org';
  static const String sourcesEndpoint = '/v2/top-headlines/sources';
  static const String articlesEndpoint = '/v2/everything';

  /// Override at build/run time with:
  /// `flutter run --dart-define=NEWS_API_KEY=your_api_key`
  static const String apiKey = String.fromEnvironment(
    'NEWS_API_KEY',
    defaultValue: '7312a0e4def844018909c8b3362cd697',
  );
}
