class NotificationModel {
  bool? status;
  List<NotificationData>? data;
  String? message;

  NotificationModel({this.status, this.data, this.message});

  NotificationModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <NotificationData>[];
      json['data'].forEach((v) {
        data!.add(new NotificationData.fromJson(v));
      });
    }
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['message'] = this.message;
    return data;
  }
}

class NotificationData {
  String? title;
  String? shortDescription;
  String? date;
  String? time;
  String? image;

  NotificationData({this.title, this.shortDescription,this.date,this.time, this.image});

  NotificationData.fromJson(Map<String, dynamic> json) {
    title = json['title'];
    shortDescription = json['short_description'];
    date = json['date'];
    time = json['time'];
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['title'] = this.title;
    data['short_description'] = this.shortDescription;
    data['date'] = this.date;
    data['time'] = this.time;
    data['image'] = this.image;
    return data;
  }
}
