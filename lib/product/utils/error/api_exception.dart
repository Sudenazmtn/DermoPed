/// Sunucu 200 dışında bir durum döndürdüğünde fırlatılır.
class ApiException implements Exception {
  final int statusCode;

  const ApiException(this.statusCode);

  @override
  String toString() => 'ApiException($statusCode)';
}
