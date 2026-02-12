class PaymentTokenModel {
  bool? status;
  String? razorpayOrderId;
  String? amount;
  String? keyId;
  String? message;
  String? orderId;
  String? tableId;
  String? bookingId;

  PaymentTokenModel(Map<String, Object> map, 
      {this.status,
        this.razorpayOrderId,
        this.amount,
        this.keyId,
        this.message,
        this.orderId,
        this.tableId,
        this.bookingId});

  PaymentTokenModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    razorpayOrderId = json['razorpay_order_id'];
    amount = json['amount'];
    keyId = json['key_id'];
    message = json['message'];
    orderId = json['order_id'];
    tableId = json['table_id'];
    bookingId = json['booking_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['razorpay_order_id'] = this.razorpayOrderId;
    data['amount'] = this.amount;
    data['key_id'] = this.keyId;
    data['message'] = this.message;
    data['order_id'] = this.orderId;
    data['table_id'] = this.tableId;
    data['booking_id'] = this.bookingId;
    return data;
  }

}
