class AboutUsModel {
  bool? error;
  String? message;
  Data? data;
  int? code;

  AboutUsModel({this.error, this.message, this.data, this.code});

  AboutUsModel.fromJson(Map<String, dynamic> json) {
    error = json['error'];
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
    code = json['code'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['error'] = this.error;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['code'] = this.code;
    return data;
  }
}

class Data {
  String? aboutUs;
  bool? demoMode;
  List<Languages>? languages;
  Admin? admin;

  Data({this.aboutUs, this.demoMode, this.languages, this.admin});

  Data.fromJson(Map<String, dynamic> json) {
    aboutUs = json['about_us'];
    demoMode = json['demo_mode'];
    if (json['languages'] != null) {
      languages = <Languages>[];
      json['languages'].forEach((v) {
        languages!.add(new Languages.fromJson(v));
      });
    }
    admin = json['admin'] != null ? new Admin.fromJson(json['admin']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['about_us'] = this.aboutUs;
    data['demo_mode'] = this.demoMode;
    if (this.languages != null) {
      data['languages'] = this.languages!.map((v) => v.toJson()).toList();
    }
    if (this.admin != null) {
      data['admin'] = this.admin!.toJson();
    }
    return data;
  }
}

class Languages {
  int? id;
  String? code;
  String? name;
  String? nameInEnglish;
  String? appFile;
  String? panelFile;
  String? webFile;
  bool? rtl;
  String? image;
  String? createdAt;
  String? updatedAt;
  String? countryCode;

  Languages(
      {this.id,
        this.code,
        this.name,
        this.nameInEnglish,
        this.appFile,
        this.panelFile,
        this.webFile,
        this.rtl,
        this.image,
        this.createdAt,
        this.updatedAt,
        this.countryCode});

  Languages.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    code = json['code'];
    name = json['name'];
    nameInEnglish = json['name_in_english'];
    appFile = json['app_file'];
    panelFile = json['panel_file'];
    webFile = json['web_file'];
    rtl = json['rtl'];
    image = json['image'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    countryCode = json['country_code'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['code'] = this.code;
    data['name'] = this.name;
    data['name_in_english'] = this.nameInEnglish;
    data['app_file'] = this.appFile;
    data['panel_file'] = this.panelFile;
    data['web_file'] = this.webFile;
    data['rtl'] = this.rtl;
    data['image'] = this.image;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['country_code'] = this.countryCode;
    return data;
  }
}

class Admin {
  String? name;
  String? profile;

  Admin({this.name, this.profile});

  Admin.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    profile = json['profile'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['profile'] = this.profile;
    return data;
  }
}
