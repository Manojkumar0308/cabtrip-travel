class TripModel {
  bool? status;
  List<TripModelData>? data;
  String? message;

  TripModel({this.status, this.data, this.message});

  TripModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <TripModelData>[];
      json['data'].forEach((v) {
        data!.add(new TripModelData.fromJson(v));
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

class TripModelData {
  String? bookingId;
  String? pickupAddress;
  String? dropAddress;
  String? pickupOn;
  String? dropOn;
  String? amount;
  String? vendorId;
  String? vehicleId;
  String? vehicle;
  String? tripType;
  String? vendorName;
  String? vendorMobile;
  String? modelName;
  String? image;
  String? rating;
  String? bookingCode;

  TripModelData(
      {this.bookingId,
        this.pickupAddress,
        this.dropAddress,
        this.pickupOn,
        this.dropOn,
        this.amount,
        this.vendorId,
        this.vehicleId,
        this.vehicle,
        this.tripType,
        this.vendorName,
        this.vendorMobile,
        this.modelName,
        this.image,
      this.rating,this.bookingCode
      });

  TripModelData.fromJson(Map<String, dynamic> json) {
    bookingId = json['booking_id'];
    pickupAddress = json['pickup_address'];
    dropAddress = json['drop_address'];
    pickupOn = json['pickup_on'];
    dropOn = json['drop_on'];
    amount = json['amount'];
    vendorId = json['vendor_id'];
    vehicleId = json['vehicle_id'];
    vehicle = json['vehicle'];
    tripType = json['trip_type'];
    vendorName = json['vendor_name'];
    vendorMobile = json['vendor_mobile'];
    modelName = json['model_name'];
    image = json['image'];
    rating = json['rating'];
    bookingCode = json['booking_code'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['booking_id'] = this.bookingId;
    data['pickup_address'] = this.pickupAddress;
    data['drop_address'] = this.dropAddress;
    data['pickup_on'] = this.pickupOn;
    data['drop_on'] = this.dropOn;
    data['amount'] = this.amount;
    data['vendor_id'] = this.vendorId;
    data['vehicle_id'] = this.vehicleId;
    data['vehicle'] = this.vehicle;
    data['trip_type'] = this.tripType;
    data['vendor_name'] = this.vendorName;
    data['vendor_mobile'] = this.vendorMobile;
    data['model_name'] = this.modelName;
    data['image'] = this.image;
    data['rating'] = this.rating;
    data['booking_code'] = this.bookingCode;
    return data;
  }
}
