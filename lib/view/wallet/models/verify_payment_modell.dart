class VerifyPaymentModel {
  bool? status;
  String? message;
  String? transactionId;
  String? date;

  VerifyPaymentModel({this.status, this.message, this.transactionId,this.date});

  VerifyPaymentModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    transactionId = json['transaction_id'];
    date = json['date'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    data['transaction_id'] = this.transactionId;
    data['date'] = this.date;
    return data;
  }
}
