import 'package:dio/dio.dart';
import '../../../core/errors/api_exception.dart';
import '../models/blood_request_model.dart';
import 'blood_request_api.dart';

class BloodRequestRepository {
  BloodRequestRepository(this.api);
  final BloodRequestApi api;

  Future<dynamic> _data(Future<Response> Function() call) async {
    try {
      return (await call()).data;
    } on DioException catch (e) {
      throw ApiException.from(e);
    }
  }

  Future<void> create(Map<String, dynamic> body) =>
      _data(() => api.create(body));
  Future<List<BloodRequestModel>> mine() async => [
    for (final r in await _data(api.mine) as List)
      BloodRequestModel(Map<String, dynamic>.from(r))
  ];
  Future<BloodRequestModel> one(String id) async => BloodRequestModel(
      Map<String, dynamic>.from(await _data(() => api.one(id))));
  Future<void> cancel(String id) => _data(() => api.cancel(id));
}
