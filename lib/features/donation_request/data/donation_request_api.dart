import 'package:dio/dio.dart';
import '../../../core/config/api_endpoints.dart';

class DonationRequestApi {
  DonationRequestApi(this.dio);
  final Dio dio;
  Future<Response> send(String donorId, String bloodRequestId) => dio.post(
    Api.donations,
    data: {'donorId': donorId, 'bloodRequestId': bloodRequestId},
  );
  Future<Response> list(String box) => dio.get('${Api.donations}/$box');
  Future<Response> respond(String id, String status) =>
      dio.patch('${Api.donations}/$id', data: {'status': status});
}
