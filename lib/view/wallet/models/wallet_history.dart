class WalletHistoryModel {
  bool? status;
  List<WalletHistoryData>? data;
  String? message;

  WalletHistoryModel({this.status, this.data, this.message});

  WalletHistoryModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <WalletHistoryData>[];
      json['data'].forEach((v) {
        data!.add(WalletHistoryData.fromJson(v));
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

class WalletHistoryData {
  String? id;
  String? subject;
  String? txnId;
  String? creditDebitType;
  String? addDate;
  String? txnAmt;

  WalletHistoryData(
      {this.id,
        this.subject,
        this.txnId,
        this.creditDebitType,
        this.addDate,
        this.txnAmt});

  WalletHistoryData.fromJson(Map<String, dynamic> json) {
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
