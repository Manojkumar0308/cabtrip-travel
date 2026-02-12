import 'dart:convert';

Data dataFromJson(String str) => Data.fromJson(json.decode(str));
String dataToJson(Data data) => json.encode(data.toJson());
class Data {
  Data({
      this.id, 
      this.package,});

  Data.fromJson(dynamic json) {
    id = json['id'];
    package = json['package'];
  }
  String? id;
  String? package;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['package'] = package;
    return map;
  }

}