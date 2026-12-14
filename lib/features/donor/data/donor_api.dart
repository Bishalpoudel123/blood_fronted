import 'package:dio/dio.dart';
import '../../../core/config/api_endpoints.dart';

class DonorApi {
  DonorApi(this.dio);
  final Dio dio;
  Future<Response> mine() => dio.get(Api.donor);
  Future<Response> save(Map<String, dynamic> body) =>
      dio.put(Api.donor, data: body);
  Future<Response> districts() => dio.get(Api.districts);
}
