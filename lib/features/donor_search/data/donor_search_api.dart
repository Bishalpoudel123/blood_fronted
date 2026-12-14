import 'package:dio/dio.dart';
import '../../../core/config/api_endpoints.dart';

class DonorSearchApi {
  DonorSearchApi(this.dio);
  final Dio dio;
  Future<Response> search(Map<String, dynamic> query) =>
      dio.get(Api.search, queryParameters: query);
}
