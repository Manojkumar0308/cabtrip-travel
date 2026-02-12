class ReferEarnModel {
  bool? status;
  List<ReferEarnData>? data;
  String? totalEarning;
  String? message;

  ReferEarnModel({this.status, this.data, this.totalEarning, this.message});

  ReferEarnModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <ReferEarnData>[];
      json['data'].forEach((v) {
        data!.add(new ReferEarnData.fromJson(v));
      });
    }
    totalEarning = json['total_earning'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['total_earning'] = this.totalEarning;
    data['message'] = this.message;
    return data;
  }
}

class ReferEarnData {
  String? fullName;
  String? referralCode;
  String? amount;
  String? date;

  ReferEarnData({this.fullName, this.referralCode, this.amount, this.date});

  ReferEarnData.fromJson(Map<String, dynamic> json) {
    fullName = json['full_name'];
    referralCode = json['referral_code'];
    amount = json['amount'];
    date = json['date'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['full_name'] = this.fullName;
    data['referral_code'] = this.referralCode;
    data['amount'] = this.amount;
    data['date'] = this.date;
    return data;
  }
}
