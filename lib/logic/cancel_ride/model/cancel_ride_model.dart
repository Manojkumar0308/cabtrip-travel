class CancelRideReasonModel {
  bool? status;
  List<CancelRideData>? data;
  String? message;

  CancelRideReasonModel({this.status, this.data, this.message});

  CancelRideReasonModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <CancelRideData>[];
      json['data'].forEach((v) {
        data!.add(new CancelRideData.fromJson(v));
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

class CancelRideData {
  String? id;
  String? reason;

  CancelRideData({this.id, this.reason});

  CancelRideData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    reason = json['reason'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['reason'] = this.reason;
    return data;
  }
}
