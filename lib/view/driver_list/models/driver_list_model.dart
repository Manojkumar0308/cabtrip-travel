class DriverListModel {
  bool? status;
  List<DriverListData>? data;
  List<VehicleImages>? vehicleImages;
  String? message;

  DriverListModel({this.status, this.data, this.vehicleImages, this.message});

  DriverListModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <DriverListData>[];
      json['data'].forEach((v) {
        data!.add(new DriverListData.fromJson(v));
      });
    }
    if (json['vehicle_images'] != null) {
      vehicleImages = <VehicleImages>[];
      json['vehicle_images'].forEach((v) {
        vehicleImages!.add(new VehicleImages.fromJson(v));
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
    if (this.vehicleImages != null) {
      data['vehicle_images'] =
          this.vehicleImages!.map((v) => v.toJson()).toList();
    }
    data['message'] = this.message;
    return data;
  }
}

class DriverListData {
  String? betId;
  String? bookingId;
  String? vendorId;
  String? vehicleId;
  String? vehicle;
  String? tripType;
  String? vendorName;
  String? vendorProfileImage;
  String? baseFare;
  String? gstAmount;
  String? totalFare;
  String? modelName;
  String? seatSegment;
  String? fuelType;
  String? luggage;
  String? acType;
  String? carrier;
  String? waterBottle;
  String? rating;
  String? totalRatingCount;
  String? image;

  DriverListData(
      {this.betId,
        this.bookingId,
        this.vendorId,
        this.vehicleId,
        this.vehicle,
        this.tripType,
        this.vendorName,
        this.vendorProfileImage,
        this.baseFare,
        this.gstAmount,
        this.totalFare,
        this.modelName,
        this.seatSegment,
        this.fuelType,
        this.luggage,
        this.acType,
        this.carrier,
        this.waterBottle,
        this.rating,
        this.totalRatingCount,
        this.image});

  DriverListData.fromJson(Map<String, dynamic> json) {
    betId = json['bet_id'];
    bookingId = json['booking_id'];
    vendorId = json['vendor_id'];
    vehicleId = json['vehicle_id'];
    vehicle = json['vehicle'];
    tripType = json['trip_type'];
    vendorName = json['vendor_name'];
    vendorProfileImage = json['vendor_profile_image'];
    baseFare = json['base_fare'];
    gstAmount = json['gst_amount'];
    totalFare = json['total_fare'];
    modelName = json['model_name'];
    seatSegment = json['seat_segment'];
    fuelType = json['fuel_type'];
    luggage = json['luggage'];
    acType = json['ac_type'];
    carrier = json['carrier'];
    waterBottle = json['water_bottle'];
    rating = json['rating'];
    totalRatingCount = json['total_rating_count'];
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['bet_id'] = this.betId;
    data['booking_id'] = this.bookingId;
    data['vendor_id'] = this.vendorId;
    data['vehicle_id'] = this.vehicleId;
    data['vehicle'] = this.vehicle;
    data['trip_type'] = this.tripType;
    data['vendor_name'] = this.vendorName;
    data['vendor_profile_image'] = this.vendorProfileImage;
    data['base_fare'] = this.baseFare;
    data['gst_amount'] = this.gstAmount;
    data['total_fare'] = this.totalFare;
    data['model_name'] = this.modelName;
    data['seat_segment'] = this.seatSegment;
    data['fuel_type'] = this.fuelType;
    data['luggage'] = this.luggage;
    data['ac_type'] = this.acType;
    data['carrier'] = this.carrier;
    data['water_bottle'] = this.waterBottle;
    data['rating'] = this.rating;
    data['total_rating_count'] = this.totalRatingCount;
    data['image'] = this.image;
    return data;
  }
}

class VehicleImages {
  String? vehicleFront;
  String? vehicleBack;
  String? vehicleSide;

  VehicleImages({this.vehicleFront, this.vehicleBack, this.vehicleSide});

  VehicleImages.fromJson(Map<String, dynamic> json) {
    vehicleFront = json['vehicle_front'];
    vehicleBack = json['vehicle_back'];
    vehicleSide = json['vehicle_side'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['vehicle_front'] = this.vehicleFront;
    data['vehicle_back'] = this.vehicleBack;
    data['vehicle_side'] = this.vehicleSide;
    return data;
  }
}
