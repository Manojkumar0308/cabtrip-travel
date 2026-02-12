import 'dart:convert';

Data dataFromJson(String str) => Data.fromJson(json.decode(str));
String dataToJson(Data data) => json.encode(data.toJson());
class Data {
  Data({
      this.id, 
      this.category, 
      this.imagePath,
    this.seatingCapacity
  });

  Data.fromJson(dynamic json) {
    id = json['id'];
    category = json['category'];
    imagePath = json['image_path'];
    seatingCapacity = json['seat_segment'];
  }
  String? id;
  String? category;
  String? imagePath;
  String? seatingCapacity;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['category'] = category;
    map['image_path'] = imagePath;
    map['seat_segment'] = seatingCapacity;
    return map;
  }

}