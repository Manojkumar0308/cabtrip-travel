class AutoLoginModel {
  bool? status;
  Data? data;
  String? message;

  AutoLoginModel({this.status, this.data, this.message});

  factory AutoLoginModel.fromJson(Map<String, dynamic> json) {
    return AutoLoginModel(
      status: json['status'] as bool?,
      data: json['data'] != null ? Data.fromJson(json['data']) : null,
      message: json['message'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = {};
    json['status'] = status;
    if (data != null) {
      json['data'] = data!.toJson();
    }
    json['message'] = message;
    return json;
  }
}

class Data {
  String? id;
  String? customerCode;
  String? fullName;
  String? gender;
  String? dob;
  String? mobile;
  String? emailId;
  String? profileStatus;
  String? referralCode;
  String? kycStatus;
  String? cityId;
  String? stateId;
  String? address;
  String? profileImage;
  String? cityName;
  String? stateName;
  String? bookingId;

  Data({
    this.id,
    this.customerCode,
    this.fullName,
    this.gender,
    this.dob,
    this.mobile,
    this.emailId,
    this.profileStatus,
    this.referralCode,
    this.kycStatus,
    this.cityId,
    this.stateId,
    this.address,
    this.profileImage,
    this.cityName,
    this.stateName,
    this.bookingId
  });

  factory Data.fromJson(Map<String, dynamic> json) {
    return Data(
      id: json['id'] as String?,
      customerCode: json['customer_code'] as String?,
      fullName: json['full_name'] as String?,
      gender: json['gender'] as String?,
      dob: json['dob'] as String?,
      mobile: json['mobile'] as String?,
      emailId: json['email_id'] as String?,
      profileStatus: json['profile_status'] as String?,
      referralCode: json['referral_code'] as String?,
      kycStatus: json['kyc_status'] as String?,
      cityId: json['city_id'] as String?,
      stateId: json['state_id'] as String?,
      address: json['address'] as String?,
      profileImage: json['profile_image'] as String?,
      cityName: json['city_name'] as String?,
      stateName: json['state_name'] as String?,
        bookingId: json['booking_id'] as String?
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = {};
    json['id'] = id;
    json['customer_code'] = customerCode;
    json['full_name'] = fullName;
    json['gender'] = gender;
    json['dob'] = dob;
    json['mobile'] = mobile;
    json['email_id'] = emailId;
    json['profile_status'] = profileStatus;
    json['referral_code'] = referralCode;
    json['kyc_status'] = kycStatus;
    json['city_id'] = cityId;
    json['state_id'] = stateId;
    json['address'] = address;
    json['profile_image'] = profileImage;
    json['city_name'] = cityName;
    json['state_name'] = stateName;
    json['booking_id'] = bookingId;

    return json;
  }
  Data copyWith({
    String? id,
    String? fullName,
    String? emailId,
    String? gender,
    String? mobile,
    String? dob,
    String? address,
    String? profileImage,
    String? customerCode,
    String? profileStatus,
    String? kycStatus,
    String? referralCode,
    dynamic cityId,
    dynamic stateId,
    String? cityName,
    String? stateName,
    String? bookingId
  }) {
    return Data(
      id: id ?? this.id,
      fullName: fullName ?? this.fullName,
      emailId: emailId ?? this.emailId,
      gender: gender ?? this.gender,
      mobile: mobile ?? this.mobile,
      dob: dob ?? this.dob,
      address: address ?? this.address,
      profileImage: profileImage ?? this.profileImage,
      customerCode: customerCode ?? this.customerCode,
      profileStatus: profileStatus ?? this.profileStatus,
      kycStatus: kycStatus ?? this.kycStatus,
      referralCode: referralCode ?? this.referralCode,
      cityId: cityId ?? this.cityId,
      stateId: stateId ?? this.stateId,
      cityName: cityName ?? this.cityName,
      stateName: stateName ?? this.stateName,
        bookingId: bookingId ?? this.bookingId
    );
  }
}



