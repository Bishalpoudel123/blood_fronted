class DonorModel {
  DonorModel(this.data);

  /// Keys match the API body for /donors/me.
  final Map<String, dynamic> data;

  String text(String key) => data[key]?.toString() ?? '';
  bool flag(String key) => data[key] == true;
  DateTime? date(String key) => DateTime.tryParse(text(key));
}
