import 'dart:convert';

import 'package:customer/core/const/string/app_string.dart';
import 'package:customer/core/share_preference.dart';
import 'package:customer/data/model/AutoLoginModel/auto_login_model.dart';
import 'package:customer/data/model/Logout/logout_model.dart';
import 'package:customer/data/model/StateListModel/state_list_model.dart';
import 'package:customer/data/model/VerifyOtpModel/verify_otp_model.dart';
import 'package:customer/data/model/cityListModel/city_list_model.dart';
import 'package:customer/data/model/loginModel/login_model.dart';
import 'package:customer/data/network/api.dart';
import 'package:customer/data/network/api_endpoints.dart';
import 'package:customer/provider/data/global_data/global_user_data.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';

import '../../ApiServices/Device_Id.dart';
import '../../core/firebaseMassesing/firebase_services.dart';
import '../../logic/splace/splash_cubit.dart';

class ApiRepository {
  final API api = API();
  final TokenManager tokenManager = TokenManager();
  //login
  Future<LoginModel?> login(String mobileNo,) async {

    final deviceIdHelper = DeviceId();
    final deviceId = await deviceIdHelper.getDeviceId();
    if (deviceId != null) {
      SharePreference.setDeviceId = deviceId;
    }


    Map<String, dynamic> payload = {"mobile": mobileNo,"device_type":AppString.deviceType};
    try {



      Response response = await api.sendRequest.post(
        ApiEndpoints.loginRegisterResendOtpEnd,
        data: payload,
        options: Options(
          headers: {
            ApiEndpoints.contentBase: ApiEndpoints.content,
            ApiEndpoints.bearerBase: ApiEndpoints.bearer,
          },
        ),
      );

      if (response.statusCode == 200 && response.data != null) {
        final data = response.data;
        print('========>LoginData:${data}');
        await tokenManager.initializeTokens();
        if (data is Map<String, dynamic>) {
          return LoginModel.fromJson(data);
        } else if (data is String) {
          final decodedJson = jsonDecode(data);
          if (decodedJson is Map<String, dynamic>) {
            return LoginModel.fromJson(decodedJson);
          }
        }
      }
    } catch (e) {
      print("Error login data: $e");
    }
    return null;
  }
  //Verify OTP
  Future<VerifyOtpModel?> verifyOtp(String otp, String deviceId, String fcmToken,) async {

    Map<String, dynamic> payload = {"mobile": SharePreference.getMobileNumber,
      "otp": otp,
      "device_id": SharePreference.getDeviceId,
      "fcm_token": tokenManager.fcmToken,};

    try {
      Response response = await api.sendRequest.post(
        ApiEndpoints.otpVerifyEnd,
        data: payload,
        options: Options(
          headers: {
            ApiEndpoints.contentBase: ApiEndpoints.content,
            ApiEndpoints.bearerBase: ApiEndpoints.bearer,
          },
        ),
      );

      if (response.statusCode == 200 && response.data != null) {
        final data = response.data;
        SharePreference.setCustomerId = data['data']['id'].toString();
        print('========>verifyOTP customer Id:${data['data']['id']}');
       print('customer data ----> $data');
       GlobalUser.clear();
        final autoLoginModel = AutoLoginModel.fromJson(data);

        // Store globally
        GlobalUser.setUserData(autoLoginModel);
        if (data is Map<String, dynamic>) {
          return VerifyOtpModel.fromJson(data);
        } else if (data is String) {
          final decodedJson = jsonDecode(data);
          if (decodedJson is Map<String, dynamic>) {
            return VerifyOtpModel.fromJson(decodedJson);
          }
        }
      }
    } catch (e) {
      print("Error verify otp data: $e");
    }
    return null;
  }
  //Auto login
  Future<AutoLoginModel?> autoLogin(String fcmToken,String deviceId) async {
    try {
      Response response = await api.sendRequest.post(
        ApiEndpoints.autologinEnd,
        data: {
          'device_id': deviceId,
          'fcm_token': fcmToken,
        },
        options: Options(
          headers: {
            ApiEndpoints.contentBase: ApiEndpoints.content,
            ApiEndpoints.bearerBase: ApiEndpoints.bearer,
          },
        ),
      );

      if (response.statusCode == 200 && response.data != null) {
        GlobalUser.clear();
        final data = response.data;
        print('autologin data ---> $data');

        if (data is Map<String, dynamic>) {

        final autoLoginData = AutoLoginModel.fromJson(data);
        GlobalUser.setUserData(autoLoginData);
          return autoLoginData;
        } else if (data is String) {
          final decodedJson = jsonDecode(data);
          print('decodedData is $decodedJson');
          if (decodedJson is Map<String, dynamic>) {
            return AutoLoginModel.fromJson(decodedJson);
          }
        }
      }
    } catch (e) {
      print("Error auto login data: $e");
    }
    return null;
  }

  Future<LogoutModel?> logout(String id) async {
    Map<String, dynamic> payload = {"id": id};
    try{
      Response response = await api.sendRequest.post(
        ApiEndpoints.logoutEnd,
        data:payload,options: Options(
        headers: {
          ApiEndpoints.contentBase: ApiEndpoints.content,
          ApiEndpoints.bearerBase: ApiEndpoints.bearer,
        },
      ),);

print('response logout : ${response.data}');
        if (response.statusCode == 200 && response.data != null) {

          final data = response.data;

          if (data is Map<String, dynamic>) {
            return LogoutModel.fromJson(data);
          } else if (data is String) {
            final decodedJson = jsonDecode(data);
            if (decodedJson is Map<String, dynamic>) {
              return LogoutModel.fromJson(decodedJson);
            }
          }
      }

    }catch(e){
      print(e.toString());
    }
    return null;
  }
  //State List
  Future<List<StateList>> fetchStates() async {
    try {
      Response response = await api.sendRequest.get(
        ApiEndpoints.stateEnd,
        options: Options(
          headers: {
            ApiEndpoints.contentBase: ApiEndpoints.content,
            ApiEndpoints.bearerBase: ApiEndpoints.bearer,
          },
        ),
      );

      if (response.statusCode == 200) {
        if (response.data is String) {
          // The response is a String, try to parse it as JSON
          final decodedJson = jsonDecode(response.data);
          if (decodedJson is Map<String, dynamic>) {
            StateListModel stateModel = StateListModel.fromJson(decodedJson);
            return stateModel.data ?? [];
          }
        } else if (response.data is Map<String, dynamic>) {
          // Normal case: response is already a JSON object
          StateListModel stateModel = StateListModel.fromJson(response.data);
          return stateModel.data ?? [];
        }
      }
    } catch (e) {
      print("Error fetching states: $e");
    }
    return [];
  }
  //City List
  Future<List<CityList>> fetchCity(String pageNo,String perPageRecord,String query,String isAirportSelect) async {
    try {
      Response response = await api.sendRequest.post(
        ApiEndpoints.cityEnd,
        data: {
          'page_no': pageNo,
          'per_page_record': perPageRecord,
          'keyword': query,
          'is_airport': isAirportSelect
        },

        options: Options(
          headers: {
            ApiEndpoints.contentBase: ApiEndpoints.content,
            ApiEndpoints.bearerBase: ApiEndpoints.bearer,
          },
        ),
      );

      if (response.statusCode == 200) {
        print('data send to server is $pageNo and query is $query');
        if (response.data is String) {
          // The response is a String, try to parse it as JSON
          final decodedJson = jsonDecode(response.data);
          if (decodedJson is Map<String, dynamic>) {
            CityListModel model = CityListModel.fromJson(decodedJson);
            return model.data ?? [];
          }
        } else if (response.data is Map<String, dynamic>) {
          // Normal case: response is already a JSON object
          CityListModel model = CityListModel.fromJson(response.data);
          return model.data ?? [];
        }
      }
    } catch (e) {
      print("Error fetching city: $e");
    }
    return [];
  }

}
