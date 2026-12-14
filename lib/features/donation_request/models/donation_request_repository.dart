class DonationRequestModel {
  DonationRequestModel.fromJson(Map<String, dynamic> j)
    : id = j['id'].toString(),
      name = j['name'] as String,
      bloodGroup = j['bloodGroup'] as String,
      hospital = j['hospitalName'] as String,
      status = j['status'] as String,
      phone = j['phone'] as String?;

  final String id, name, bloodGroup, hospital, status;

  /// The API sends this only when consent allows it.
  final String? phone;
}
