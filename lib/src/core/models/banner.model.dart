class BannerModel {
  final String id;
  final String name;
  final String link;
  final String icon;
  final String target;
  final String description;
  final String title;
  final String type;
  final Map<String, int?> position;

  BannerModel({
    required this.id,
    required this.name,
    required this.link,
    required this.icon,
    required this.target,
    required this.description,
    required this.title,
    required this.type,
    required this.position,
  });

  factory BannerModel.fromJson(Map<String, dynamic> json) {
    final Map<String, int?> defaultPosition = {
      "top": null,
      "bottom": -5,
      "right": -9,
      "left": null
    };
    if (!json.containsKey('position')) {
      json['position'] = defaultPosition;
    }
    return BannerModel(
        id: json["id"],
        name: json["name"],
        link: json["link"].toString(),
        title: json['title'],
        description: json['description'],
        target: json['target'],
        position: {
          "top": json['position']["top"],
          "bottom": json['position']["bottom"],
          "left": json['position']["left"],
          "right": json['position']["right"]
        },
        type: json['type'],
        icon: json['icon']);
  }
}