import 'package:dio/dio.dart';
import '../../../core/errors/api_exception.dart';
import '../models/donor_model.dart';
import 'donor_api.dart';

class DonorRepository {
  DonorRepository(this.api);
  final DonorApi api;

  Future<DonorModel?> mine() async {
    try {
      return DonorModel(Map.from((await api.mine()).data));
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) return null;
      throw ApiException.from(e);
    }
  }

  Future<DonorModel> save(Map<String, dynamic> body) async {
    try {
      return DonorModel(Map.from((await api.save(body)).data));
    } on DioException catch (e) {
      throw ApiException.from(e);
    }
  }

  Future<List<Map<String, dynamic>>> districts() async {
    try {
      final rows = (await api.districts()).data as List;
      return [for (final r in rows) Map<String, dynamic>.from(r)];
    } on DioException catch (e) {
      throw ApiException.from(e);
    }
  }
}
