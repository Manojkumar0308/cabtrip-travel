class ConfirmBookingModel {
  bool? status;
  Data? data;
  String? message;

  ConfirmBookingModel({this.status, this.data, this.message});

  ConfirmBookingModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['message'] = this.message;
    return data;
  }
}

class Data {
  String? bookingId;
  String? vendorId;
  String? vendorName;
  String? baseFare;
  String? totalFare;
  String? gstAmount;
  String? date;

  Data(
      {this.bookingId,
        this.vendorId,
        this.baseFare,
        this.totalFare,
        this.gstAmount,
        this.date,this.vendorName

      });

  Data.fromJson(Map<String, dynamic> json) {
    bookingId = json['booking_id'];
    vendorName = json['vendor_name'];
    vendorId = json['vendor_id'];
    baseFare = json['base_fare'];
    totalFare = json['total_fare'];
    gstAmount = json['gst_amount'];
    date = json['date'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['booking_id'] = this.bookingId;
    data['vendor_id'] = this.vendorId;
    data['base_fare'] = this.baseFare;
    data['total_fare'] = this.totalFare;
    data['gst_amount'] = this.gstAmount;
    data['date'] = this.date;
    data['vendor_name'] = this.vendorName;
    return data;
  }
}
