import 'package:flutter/foundation.dart';
import '../data/donation_request_repository.dart';
import '../models/donation_request_model.dart';

class DonationRequestProvider extends ChangeNotifier {
  DonationRequestProvider(this.repo);
  final DonationRequestRepository repo;
  List<DonationRequestModel> items = [];
  String? error;
  bool loading = false;

  Future<void> load(String box) async {
    items = [];
    error = null;
    loading = true;
    notifyListeners();
    try {
      items = await repo.list(box);
    } catch (e) {
      error = '$e';
    }
    loading = false;
    notifyListeners();
  }

  Future<void> respond(String id, String status) async {
    try {
      await repo.respond(id, status);
      await load('incoming');
    } catch (e) {
      error = '$e';
      notifyListeners();
    }
  }
}
