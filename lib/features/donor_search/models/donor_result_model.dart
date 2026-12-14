class DonorResult {
  DonorResult.fromJson(Map<String, dynamic> j)
      : id = j['id'].toString(),
        name = j['fullName'] as String,
        bloodGroup = j['bloodGroup'] as String,
        district = j['district'] as String,
        lastDonation = j['lastDonationDate']?.toString(),
        status = j['availability'] as String;

  final String id, name, bloodGroup, district, status;
  final String? lastDonation;
}
