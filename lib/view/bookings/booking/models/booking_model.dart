class BookingDetailModel {
  bool? status;
  BookingDetailData? data;
  List<PaymentOption>? paymentOptions;
  String? message;

  BookingDetailModel({this.status, this.data, this.paymentOptions, this.message});

  BookingDetailModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? BookingDetailData.fromJson(json['data']) : null;
    if (json['payment_options'] != null) {
      paymentOptions = List<PaymentOption>.from(
        json['payment_options'].map((x) => PaymentOption.fromJson(x)),
      );
    }
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['status'] = status;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    if (paymentOptions != null) {
      data['payment_options'] = paymentOptions!.map((x) => x.toJson()).toList();
    }
    data['message'] = message;
    return data;
  }
}

class BookingDetailData {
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
  String? packageName;
  String? pickupOn;
  String? dropOn;
  String? perKmCharge;
  String? minKms;
  String? estimatedKms;
  String? estimatedAmount;
  String? bookingAmount;
  String? gstAmount;
  String? rating;
  String? totalRating;
  String? totalCompletedRides;
  String? routeCities;
  String? pickupDate;
  String? pickupTime;
  String? dropDate;
  String? dropTime;

  String? bookingCode;



  BookingDetailData({
    this.vendorName,
    this.vendorMobile,
    this.vendorEmailId,
    this.vendorProfileImage,
    this.vehicleImage,
    this.vehicleModelName,
    this.vehicleCategoryName,
    this.pickupAddress,
    this.dropAddress,
    this.tripType,
    this.noOfDays,
    this.noOfPerson,
    this.packageName,
    this.pickupOn,
    this.dropOn,
    this.perKmCharge,
    this.minKms,
    this.estimatedKms,
    this.estimatedAmount,
    this.bookingAmount,
    this.gstAmount,
    this.rating,
    this.totalRating,
    this.totalCompletedRides,
    this.routeCities,
    this.pickupTime,
    this.pickupDate,
    this.dropDate,
    this.dropTime
  });

  BookingDetailData.fromJson(Map<String, dynamic> json) {
    vendorName = json['vendor_name'];
    vendorMobile = json['vendor_mobile'];
    vendorEmailId = json['vendor_email_id'];
    vendorProfileImage = json['vendor_profile_image'];
    vehicleImage = json['vehicle_image'];
    vehicleModelName = json['vehicle_model_name'];
    vehicleCategoryName = json['vehicle_category_name'];
    pickupAddress = json['pickup_address'];
    dropAddress = json['drop_address'];
    tripType = json['trip_type'];
    noOfDays = json['no_of_days'];
    noOfPerson = json['no_of_person'];
    packageName = json['package_name'];
    pickupOn = json['pickup_on'];
    dropOn = json['drop_on'];
    perKmCharge = json['per_km_charge'];
    minKms = json['min_kms'];
    estimatedKms = json['estimated_kms'];
    estimatedAmount = json['estimated_amount'];
    bookingAmount = json['booking_amount'];
    gstAmount = json['gst_amount'];
    rating = json['rating'];
    totalRating = json['total_rating_count'];
    totalCompletedRides = json['total_completed_rides'];
    routeCities = json['route_cities'];
    pickupDate = json['pickup_date'];
    pickupTime = json['pickup_time'];
    dropDate = json['drop_date'];
    dropTime = json['drop_time'];
    bookingCode = json['booking_code'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['vendor_name'] = vendorName;
    data['vendor_mobile'] = vendorMobile;
    data['vendor_email_id'] = vendorEmailId;
    data['vendor_profile_image'] = vendorProfileImage;
    data['vehicle_image'] = vehicleImage;
    data['vehicle_model_name'] = vehicleModelName;
    data['vehicle_category_name'] = vehicleCategoryName;
    data['pickup_address'] = pickupAddress;
    data['drop_address'] = dropAddress;
    data['trip_type'] = tripType;
    data['no_of_days'] = noOfDays;
    data['no_of_person'] = noOfPerson;
    data['package_name'] = packageName;
    data['pickup_on'] = pickupOn;
    data['drop_on'] = dropOn;
    data['per_km_charge'] = perKmCharge;
    data['min_kms'] = minKms;
    data['estimated_kms'] = estimatedKms;
    data['estimated_amount'] = estimatedAmount;
    data['booking_amount'] = bookingAmount;
    data['gst_amount'] = gstAmount;
    data['rating'] = rating;
    data['total_rating_count'] = totalRating;
    data['total_completed_rides'] = totalCompletedRides;
    data['route_cities'] = routeCities;
    data['pickup_date']=  pickupDate;
    data['pickup_time']= pickupTime;
     data['drop_date']= dropDate;
     data['drop_time'] = dropTime ;
     data['booking_code'] = bookingCode;
    return data;
  }
}

class PaymentOption {
  String? id;
  String? type;
  String? title;
  String? amount;

  PaymentOption({this.id, this.type, this.title, this.amount});

  PaymentOption.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    type = json['type'];
    title = json['title'];
    amount = json['amount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['id'] = id;
    data['type'] = type;
    data['title'] = title;
    data['amount'] = amount;
    return data;
  }
}
