class SearchFilter {
  SearchFilter(this.bloodGroup, this.component, this.districtId);
  final String bloodGroup;
  final String component;
  final int districtId;

  Map<String, dynamic> toQuery() => {
    'bloodGroup': bloodGroup,
    'component': component,
    'districtId': districtId,
  };
}
