import 'package:flutter/foundation.dart';
import '../data/blood_request_repository.dart';
import '../models/blood_request_model.dart';

class BloodRequestProvider extends ChangeNotifier {
  BloodRequestProvider(this.repo);
  final BloodRequestRepository repo;
  List<BloodRequestModel> items = [];
  String? error;
  bool loading = false;

  Future<void> load() async {
    items = [];
    error = null;
    loading = true;
    notifyListeners();
    try {
      items = await repo.mine();
    } catch (e) {
      error = '$e';
    }
    loading = false;
    notifyListeners();
  }
}
