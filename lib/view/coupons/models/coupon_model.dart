class CouponModel {
  bool? status;
  List<CouponModelData>? data;
  String? message;

  CouponModel({this.status, this.data, this.message});

  CouponModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <CouponModelData>[];
      json['data'].forEach((v) {
        data!.add(new CouponModelData.fromJson(v));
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

class CouponModelData {
  String? id;
  String? couponCode;
  String? couponType;
  String? amount;
  String? titleName;
  String? description;

  CouponModelData(
      {
        this.id,
        this.couponCode,
        this.couponType,
        this.amount,
        this.titleName,
        this.description});

  CouponModelData.fromJson(Map<String, dynamic> json) {
    id = json['coupon_id'];
    couponCode = json['coupon_code'];
    couponType = json['coupon_type'];
    amount = json['amount'];
    titleName = json['title_name'];
    description = json['description'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['coupon_id'] = this.id;
    data['coupon_code'] = this.couponCode;
    data['coupon_type'] = this.couponType;
    data['amount'] = this.amount;
    data['title_name'] = this.titleName;
    data['description'] = this.description;
    return data;
  }
}
