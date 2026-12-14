import 'package:flutter/foundation.dart';
import '../data/donor_repository.dart';
import '../models/donor_model.dart';

class DonorProvider extends ChangeNotifier {
  DonorProvider(this.repo);
  final DonorRepository repo;
  DonorModel? donor;
  String? error;
  bool loading = false;

  Future<void> load() async {
    donor = null;
    error = null;
    loading = true;
    notifyListeners();
    try {
      donor = await repo.mine();
    } catch (e) {
      error = '$e';
    }
    loading = false;
    notifyListeners();
  }

  Future<void> save(Map<String, dynamic> body) async {
    donor = await repo.save(body);
    notifyListeners();
  }
}
