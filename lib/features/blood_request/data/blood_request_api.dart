import 'package:dio/dio.dart';
import '../../../core/config/api_endpoints.dart';

class BloodRequestApi {
  BloodRequestApi(this.dio);
  final Dio dio;
  Future<Response> create(Map<String, dynamic> body) =>
      dio.post(Api.requests, data: body);
  Future<Response> mine() => dio.get('${Api.requests}/mine');
  Future<Response> one(String id) => dio.get('${Api.requests}/$id');
  Future<Response> cancel(String id) => dio.patch('${Api.requests}/$id/cancel');
}
