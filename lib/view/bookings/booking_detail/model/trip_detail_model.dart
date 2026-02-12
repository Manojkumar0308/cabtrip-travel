// To parse this JSON data, do
//
//     final tripDetailModel = tripDetailModelFromJson(jsonString);

import 'dart:convert';

TripDetailModel tripDetailModelFromJson(String str) => TripDetailModel.fromJson(json.decode(str));

String tripDetailModelToJson(TripDetailModel data) => json.encode(data.toJson());

class TripDetailModel {
  bool status;
  Data? data;
  List<PaymentOption>? paymentOptions;
  List<dynamic>? routeData;
  String message;

  TripDetailModel({
    required this.status,
    required this.data,
    required this.paymentOptions,
    required this.routeData,
    required this.message,
  });

  factory TripDetailModel.fromJson(Map<String, dynamic> json) => TripDetailModel(
    status: json["status"] ?? false,
    data: json["data"] != null ? Data.fromJson(json["data"]) : null,
    paymentOptions: json["payment_options"] == null
        ? []
        : List<PaymentOption>.from(
        json["payment_options"].map((x) => PaymentOption.fromJson(x))),
    routeData: json["route_data"] == null
        ? []
        : List<dynamic>.from(json["route_data"].map((x) => x)),
    message: json["message"] ?? '',
  );


  Map<String, dynamic> toJson() => {
    "status": status,
    "data": data?.toJson(),
    "payment_options": paymentOptions == null
        ? []
        : List<dynamic>.from(paymentOptions!.map((x) => x.toJson())),
    "route_data": routeData == null ? [] : List<dynamic>.from(routeData!),
    "message": message,
  };

}

class Data {
  String? vendorName;
  String? vendorMobile;
  String? vendorEmailId;
  String? vendorProfileImage;
  String? vehicleImage;
  String? vehicleModelName;
  String? vehicleCategoryName;
  String? pickupAddress;
  String? dropAddress;
  String? tripType;
  String? noOfDays;
  String? noOfPerson;
  String? pickupCityId;
  String? pickupStateId;
  String? dropCityId;
  String? dropStateId;
  String? pickupCityName;
  String? pickupStateName;
  String? dropCityName;
  String? dropStateName;
  String? pickupDate;
  String? pickupTime;
  String? dropDate;
  String? dropTime;
  String? remark;
  String? tripMode;
  String? routeCities;
  String? perKmCharge;
  String? packageId;
  String? packageName;
  String? totalAmount;
  String? bookingAmount;
  String? estimatedAmount;
  String? gstAmount;
  String? paymentOptionType;
  String? rating;
  String? totalRating;

  Data({
    required this.vendorName,
    required this.vendorMobile,
    required this.vendorEmailId,
    required this.vendorProfileImage,
    required this.vehicleImage,
    required this.vehicleModelName,
    required this.vehicleCategoryName,
    required this.pickupAddress,
    required this.dropAddress,
    required this.tripType,
    required this.noOfDays,
    required this.noOfPerson,
    required this.pickupCityId,
    required this.pickupStateId,
    required this.dropCityId,
    required this.dropStateId,
    required this.pickupCityName,
    required this.pickupStateName,
    required this.dropCityName,
    required this.dropStateName,
    required this.pickupDate,
    required this.pickupTime,
    required this.dropDate,
    required this.dropTime,
    required this.remark,
    required this.tripMode,
    required this.routeCities,
    required this.perKmCharge,
    required this.packageId,
    required this.packageName,
    required this.totalAmount,
    required this.bookingAmount,
    required this.estimatedAmount,
    required this.gstAmount,
    required this.paymentOptionType,
    required this.rating,
    required this.totalRating
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    vendorName: json["vendor_name"] ?? 'N/A' ,
    vendorMobile: json["vendor_mobile"] ?? 'N/A',
    vendorEmailId: json["vendor_email_id"] ?? 'N/A',
    vendorProfileImage: json["vendor_profile_image"] ?? 'N/A',
    vehicleImage: json["vehicle_image"] ?? 'N/A',
    vehicleModelName: json["vehicle_model_name"] ?? 'N/A',
    vehicleCategoryName: json["vehicle_category_name"] ?? 'N/A',
    pickupAddress: json["pickup_address"] ?? 'N/A',
    dropAddress: json["drop_address"] ?? 'N/A',
    tripType: json["trip_type"] ?? 'N/A',
    noOfDays: json["no_of_days"] ?? 'N/A',
    noOfPerson: json["no_of_person"] ?? 'N/A',
    pickupCityId: json["pickup_city_id"] ?? 'N/A',
    pickupStateId: json["pickup_state_id"] ?? 'N/A',
    dropCityId: json["drop_city_id"] ?? 'N/A',
    dropStateId: json["drop_state_id"] ?? 'N/A',
    pickupCityName: json["pickup_city_name"] ?? 'N/A',
    pickupStateName: json["pickup_state_name"] ?? 'N/A',
    dropCityName: json["drop_city_name"] ?? 'N/A',
    dropStateName: json["drop_state_name"] ?? 'N/A',
    pickupDate: json["pickup_date"] ?? 'N/A',
    pickupTime: json["pickup_time"] ?? 'N/A',
    dropDate: json["drop_date"]  ?? 'N/A',
    dropTime: json["drop_time"] ?? 'N/A',
    remark: json["remark"] ?? 'N/A',
    tripMode: json["trip_mode"] ?? 'N/A',
    routeCities: json["route_cities"] ?? 'N/A',
    perKmCharge: json["per_km_charge"] ?? 'N/A' ,
    packageId: json["package_id"] ?? 'N/A',
    packageName: json["package_name"] ?? 'N/A',
    totalAmount: json["total_amount"] ?? 'N/A',
    bookingAmount: json["booking_amount"] ?? 'N/A',
    estimatedAmount: json["estimated_amount"] ?? 'N/A',
    gstAmount: json["gst_amount"] ?? 'N/A',
    paymentOptionType: json["payment_option_type"] ?? 'N/A',
    rating: json['rating'] ?? '0.0',
    totalRating: json['total_rating_count'] ?? '0'
  );

  Map<String, dynamic> toJson() => {
    "vendor_name": vendorName,
    "vendor_mobile": vendorMobile,
    "vendor_email_id": vendorEmailId,
    "vendor_profile_image": vendorProfileImage,
    "vehicle_image": vehicleImage,
    "vehicle_model_name": vehicleModelName,
    "vehicle_category_name": vehicleCategoryName,
    "pickup_address": pickupAddress,
    "drop_address": dropAddress,
    "trip_type": tripType,
    "no_of_days": noOfDays,
    "no_of_person": noOfPerson,
    "pickup_city_id": pickupCityId,
    "pickup_state_id": pickupStateId,
    "drop_city_id": dropCityId,
    "drop_state_id": dropStateId,
    "pickup_city_name": pickupCityName,
    "pickup_state_name": pickupStateName,
    "drop_city_name": dropCityName,
    "drop_state_name": dropStateName,
    "pickup_date": pickupDate,
    "pickup_time": pickupTime,
    "drop_date": dropDate,
    "drop_time": dropTime,
    "remark": remark,
    "trip_mode": tripMode,
    "route_cities": routeCities,
    "per_km_charge": perKmCharge,
    "package_id": packageId,
    "package_name": packageName,
    "total_amount": totalAmount,
    "booking_amount": bookingAmount,
    "estimated_amount": estimatedAmount,
    "gst_amount": gstAmount,
    "payment_option_type": paymentOptionType,
    'rating':rating,
    'total_rating_count':totalRating
  };
}

class PaymentOption {
  String id;
  String type;
  String title;
  String amount;

  PaymentOption({
    required this.id,
    required this.type,
    required this.title,
    required this.amount,
  });

  factory PaymentOption.fromJson(Map<String, dynamic> json) => PaymentOption(
    id: json["id"],
    type: json["type"],
    title: json["title"],
    amount: json["amount"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "type": type,
    "title": title,
    "amount": amount,
  };
}
