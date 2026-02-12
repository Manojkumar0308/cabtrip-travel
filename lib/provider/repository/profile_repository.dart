import 'dart:convert';

import 'package:customer/core/toast_helper.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../../core/general_widgets/common_utils.dart';
import '../../data/network/api_endpoints.dart';
import '../data/network/baseapi_services.dart';
import '../data/network/networkApiServices.dart';

class ProfileRepository{
  final BaseApiServices  _baseApiServices = NetworkApiServices();
  Future<dynamic> completeProfileRepo(context,dynamic data,dynamic file) async {
    try {
      dynamic response = await _baseApiServices.getPostApiResponse(context,ApiEndpoints.completeProfile,data,files:file );

if(response['status']==true){
  showSuccessToast(context, response['message']);
}else{
  showSuccessToast(context, response['message']);
}
      return response;
    } catch (e) {
      print("Error: $e");
    }
  }




}