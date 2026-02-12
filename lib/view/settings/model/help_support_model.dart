class HelpSupportModel {
  bool? status;
  HelpSupportModelData? data;
  String? message;

  HelpSupportModel({this.status, this.data, this.message});

  HelpSupportModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? new HelpSupportModelData.fromJson(json['data']) : null;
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

class HelpSupportModelData {
  String? companyName;
  String? companyMobileNo;
  String? companyWhatsappNo;
  String? companyEmailId;
  String? logoImage;

  HelpSupportModelData(
      {this.companyName,
        this.companyMobileNo,
        this.companyWhatsappNo,
        this.companyEmailId,
        this.logoImage});

  HelpSupportModelData.fromJson(Map<String, dynamic> json) {
    companyName = json['company_name'];
    companyMobileNo = json['company_mobile_no'];
    companyWhatsappNo = json['company_whatsapp_no'];
    companyEmailId = json['company_email_id'];
    logoImage = json['logo_image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['company_name'] = this.companyName;
    data['company_mobile_no'] = this.companyMobileNo;
    data['company_whatsapp_no'] = this.companyWhatsappNo;
    data['company_email_id'] = this.companyEmailId;
    data['logo_image'] = this.logoImage;
    return data;
  }
}
