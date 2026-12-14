int monthsSince(DateTime d, [DateTime? now]) {
  final n = now ?? DateTime.now();
  return (n.year - d.year) * 12 + n.month - d.month - (n.day < d.day ? 1 : 0);
}

int ageFrom(DateTime dob) => monthsSince(dob) ~/ 12;

String ymd(DateTime d) => d.toIso8601String().substring(0, 10);
