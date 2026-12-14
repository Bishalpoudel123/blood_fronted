import 'package:flutter/foundation.dart';
import '../data/donor_search_repository.dart';
import '../models/donor_result_model.dart';
import '../models/search_filter_model.dart';

class DonorSearchProvider extends ChangeNotifier {
  DonorSearchProvider(this.repo);
  final DonorSearchRepository repo;
  List<DonorResult> results = [];
  String? error;
  bool loading = false;

  Future<void> search(SearchFilter filter) async {
    results = [];
    error = null;
    loading = true;
    notifyListeners();
    try {
      results = await repo.search(filter);
    } catch (e) {
      error = '$e';
    }
    loading = false;
    notifyListeners();
  }
}
