class BloodRequestModel {
  BloodRequestModel(this.data);
  final Map<String, dynamic> data;
  String get id => text('id');
  String text(String key) => data[key]?.toString() ?? '';
}
