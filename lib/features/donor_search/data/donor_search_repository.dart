import 'package:dio/dio.dart';
import '../../../core/errors/api_exception.dart';
import '../models/donor_result_model.dart';
import '../models/search_filter_model.dart';
import 'donor_search_api.dart';

class DonorSearchRepository {
  DonorSearchRepository(this.api);
  final DonorSearchApi api;

  Future<List<DonorResult>> search(SearchFilter f) async {
    try {
      final rows = (await api.search(f.toQuery())).data as List;
      return [
        for (final r in rows) DonorResult.fromJson(Map<String, dynamic>.from(r))
      ];
    } on DioException catch (e) {
      throw ApiException.from(e);
    }
  }
}
