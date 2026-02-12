class MyEarningModel {
  bool? status;
  List<MyEarningModelData>? data;
  String? referralAmount;
  String? message;

  MyEarningModel({this.status, this.data, this.referralAmount, this.message});

  MyEarningModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <MyEarningModelData>[];
      json['data'].forEach((v) {
        data!.add(new MyEarningModelData.fromJson(v));
      });
    }
    referralAmount = json['referral_amount'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['referral_amount'] = this.referralAmount;
    data['message'] = this.message;
    return data;
  }
}

class MyEarningModelData {
  String? id;
  String? subject;
  String? txnId;
  String? creditDebitType;
  String? addDate;
  String? txnAmt;

  MyEarningModelData(
      {this.id,
        this.subject,
        this.txnId,
        this.creditDebitType,
        this.addDate,
        this.txnAmt});

  MyEarningModelData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    subject = json['subject'];
    txnId = json['txn_id'];
    creditDebitType = json['credit_debit_type'];
    addDate = json['add_date'];
    txnAmt = json['txn_amt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['subject'] = this.subject;
    data['txn_id'] = this.txnId;
    data['credit_debit_type'] = this.creditDebitType;
    data['add_date'] = this.addDate;
    data['txn_amt'] = this.txnAmt;
    return data;
  }
}
