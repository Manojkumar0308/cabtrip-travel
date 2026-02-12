class VerifyOtpModel {
  bool? status;
  Data? data;
  String? message;

  VerifyOtpModel({this.status, this.data, this.message});

  factory VerifyOtpModel.fromJson(Map<String, dynamic> json) {
    return VerifyOtpModel(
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
    return json;
  }
}
