enum RegionCheckStatus {
    notFound('NOT_FOUND'),
    mismatch('MISMATCH'),
    ok('OK');

    final String value;
    const RegionCheckStatus(this.value);

    static RegionCheckStatus fromString(String value) {
        return RegionCheckStatus.values.firstWhere(
            (e) => e.value == value,
            orElse: () => RegionCheckStatus.notFound, // fallback if unknown
        );
    }
}

class RegionCheckModel {
  final RegionCheckStatus status;
  String? region;
  String? message;

  RegionCheckModel(
      {required this.status,
      this.region,
      this.message
  });

  factory RegionCheckModel.fromJson(Map<String, dynamic> json) {
    return RegionCheckModel(
        status: RegionCheckStatus.fromString(json['status']),
        region: json['region'],
        message: json['message']
    );
  }
}