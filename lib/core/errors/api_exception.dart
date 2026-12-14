import 'package:dio/dio.dart';

class ApiException implements Exception {
  ApiException(this.message);
  final String message;

  factory ApiException.from(DioException e) {
    final data = e.response?.data;
    if (data is Map && data['message'] != null) {
      return ApiException(data['message'].toString());
    }
    return ApiException('Cannot reach the server. Check your connection.');
  }

  @override
  String toString() => message;
}
