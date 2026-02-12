class AssignedVendorModel {
  bool? status;
  AssignedVendorData? data;
  String? message;

  AssignedVendorModel({this.status, this.data, this.message});

  AssignedVendorModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? new AssignedVendorData.fromJson(json['data']) : null;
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

class AssignedVendorData {
  String? betId;
  String? vendorId;
  String? assignedDate;
  String? bookingStatus;
  String? vendorStatus;
  String? estimatedAmount;
  String? bookingAmount;
  String? gstAmount;

  AssignedVendorData(
      {this.betId,
        this.vendorId,
        this.assignedDate,
        this.bookingStatus,
        this.vendorStatus,
        this.estimatedAmount,
        this.bookingAmount,
        this.gstAmount});

  AssignedVendorData.fromJson(Map<String, dynamic> json) {
    betId = json['bet_id'];
    vendorId = json['vendor_id'];
    assignedDate = json['assigned_date'];
    bookingStatus = json['booking_status'];
    vendorStatus = json['vendor_status'];
    estimatedAmount = json['estimated_amount'];
    bookingAmount = json['booking_amount'];
    gstAmount = json['gst_amount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['bet_id'] = this.betId;
    data['vendor_id'] = this.vendorId;
    data['assigned_date'] = this.assignedDate;
    data['booking_status'] = this.bookingStatus;
    data['vendor_status'] = this.vendorStatus;
    data['estimated_amount'] = this.estimatedAmount;
    data['booking_amount'] = this.bookingAmount;
    data['gst_amount'] = this.gstAmount;
    return data;
  }
}
