import 'dart:convert';

ConsumerConfig consumerConfigFromJson(String str) =>
    ConsumerConfig.fromJson(json.decode(str));

String? consumerConfigToJson(ConsumerConfig data) => json.encode(data.toJson());

class ConsumerConfig {
  ConsumerConfig({
    this.themes,
    this.version,
    this.city,
    this.preferences,
    this.ctoken,
    this.basepath,
    this.imgpath,
    this.apipath,
    this.introimg,
    this.adurl,
    this.cutoff,
    this.productRefresh,
    this.regCutoff,
    this.appver,
    this.androidVer,
    this.type,
    this.releasePlatform,
    this.ccnumber,
    this.ccurl,
    this.productVersion,
  });

  List<AppTheme>? themes;
  String? version;
  List<City>? city;
  Preferences? preferences;
  String? ctoken;
  String? basepath;
  String? imgpath;
  String? apipath;
  List<String?>? introimg;
  String? adurl;
  String? cutoff;
  String? productRefresh;
  Map<String?, dynamic>? regCutoff;
  String? appver;
  String? androidVer;
  String? type;
  String? releasePlatform;
  String? ccnumber;
  String? ccurl;
  String? productVersion;

  factory ConsumerConfig.fromJson(Map<String, dynamic> json) => ConsumerConfig(
        themes: List<AppTheme>.from(
            json["Themes"]!.map((x) => AppTheme.fromJson(x))),
        version: json["version"],
        city: List<City>.from(json["city"]!.map((x) => City.fromJson(x))),
        preferences: Preferences.fromJson(json["preferences"]),
        ctoken: json["ctoken"],
        basepath: json["basepath"],
        imgpath: json["imgpath"],
        apipath: json["apipath"],
        introimg: List<String>.from(json["introimg"]!.map((x) => x)),
        adurl: json["adurl"] == null ? null : json["adurl"],
        cutoff: json["cutoff"] == null ? null : json["cutoff"],
        productRefresh:
            json["productRefresh"] == null ? null : json["productRefresh"],
        regCutoff: json["regCutoff"] == null ? null : json["regCutoff"],
        appver: json["appver"] == null ? null : json["appver"],
        androidVer: json["android_ver"] == null ? null : json["android_ver"],
        type: json["type"] == null ? null : json["type"],
        releasePlatform:
            json["releasePlatform"] == null ? null : json["releasePlatform"],
        ccnumber: json["ccnumber"] == null ? null : json["ccnumber"],
        ccurl: json["ccurl"] == null ? null : json["ccurl"],
        productVersion:
            json["productVersion"] == null ? null : json["productVersion"],
      );

  Map<String, dynamic> toJson() => {
        "Themes": List<dynamic>.from(themes!.map((x) => x.toJson())),
        "version": version,
        "city": List<dynamic>.from(city!.map((x) => x.toJson())),
        "preferences": preferences!.toJson(),
        "ctoken": ctoken,
        "basepath": basepath,
        "imgpath": imgpath,
        "apipath": apipath,
        "introimg": List<dynamic>.from(introimg!.map((x) => x)),
        "adurl": adurl == null ? null : adurl,
        "cutoff": cutoff == null ? null : cutoff,
        "productRefresh": productRefresh == null ? null : productRefresh,
        "regCutoff": regCutoff == null ? null : regCutoff,
        "android_ver": androidVer == null ? null : androidVer,
        "type": type == null ? null : type,
        "ccnumber": ccnumber == null ? null : ccnumber,
        "ccurl": ccurl == null ? null : ccurl,
        "productVersion": productVersion == null ? null : productVersion,
      };
}

class City {
  City({
    this.name,
    this.icon,
  });

  String? name;
  String? icon;

  factory City.fromJson(Map<String, dynamic> json) => City(
        name: json["name"],
        icon: json["icon"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "icon": icon,
      };
}

class Preferences {
  Preferences({
    this.animation,
  });

  int? animation;

  factory Preferences.fromJson(Map<String, dynamic> json) => Preferences(
        animation: json["animation"],
      );

  Map<String, dynamic> toJson() => {
        "animation": animation,
      };
}

class AppTheme {
  AppTheme({
    this.color,
  });

  AppColor? color;

  factory AppTheme.fromJson(Map<String, dynamic> json) => AppTheme(
        color: AppColor.fromJson(json["color"]),
      );

  Map<String, dynamic> toJson() => {
        "color": color!.toJson(),
      };
}

class AppColor {
  AppColor({
    this.primary,
    this.secondary,
  });

  String? primary;
  String? secondary;

  factory AppColor.fromJson(Map<String, dynamic> json) => AppColor(
        primary: json["primary"],
        secondary: json["secondary"],
      );

  Map<String, dynamic> toJson() => {
        "primary": primary,
        "secondary": secondary,
      };
}
