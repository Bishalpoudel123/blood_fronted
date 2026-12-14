import 'package:dio/dio.dart';
import '../../../core/errors/api_exception.dart';
import '../models/donation_request_model.dart';
import 'donation_request_api.dart';

class DonationRequestRepository {
  DonationRequestRepository(this.api);
  final DonationRequestApi api;

  Future<dynamic> _data(Future<Response> Function() call) async {
    try {
      return (await call()).data;
    } on DioException catch (e) {
      throw ApiException.from(e);
    }
  }

  Future<void> send(String donorId, String requestId) =>
      _data(() => api.send(donorId, requestId));
  Future<List<DonationRequestModel>> list(String box) async => [
    for (final r in await _data(() => api.list(box)) as List)
      DonationRequestModel.fromJson(Map<String, dynamic>.from(r)),
  ];
  Future<void> respond(String id, String status) =>
      _data(() => api.respond(id, status));
}
