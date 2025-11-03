class RegionModel {
  final String id;
  final String name;
  final String cutoff;
  final String icon;

  RegionModel(
      {required this.id,
      required this.name,
      required this.cutoff,
      required this.icon});

  factory RegionModel.fromJson(Map<String, dynamic> json) {
    return RegionModel(
        id: json['id'],
        name: json['region'],
        cutoff: json['cutoff'],
        icon: 'regions/${json['region']}.png'.toLowerCase());
  }
}