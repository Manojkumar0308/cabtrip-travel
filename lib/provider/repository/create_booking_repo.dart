import 'package:customer/provider/data/model/Local_package_model.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../core/general_widgets/common_utils.dart';
import '../../data/network/api_endpoints.dart';
import '../data/network/baseapi_services.dart';
import '../data/network/networkApiServices.dart';

class CreateBookingRepository{
  final BaseApiServices  _baseApiServices = NetworkApiServices();
  Future<dynamic> createBookingRepo(context,dynamic data) async {
    try {
      dynamic response = await _baseApiServices.getPostApiResponse(context,ApiEndpoints.createBookingOneWay,data);

      return response;
    } catch (e) {
      print("Error at createBooking One way : $e");
    }
  }

  Future<dynamic> createBookingLocal(context,dynamic data) async {
    try {
      dynamic response = await _baseApiServices.getPostApiResponse(context,ApiEndpoints.createBookingOneWay,data);
      return response;
    } catch (e) {
      print("Error: at create Booking Local $e");
    }
  }
  Future<dynamic> localPackagesRepo(context) async {
    try {
      dynamic response = await _baseApiServices.
      getGetApiResponse(context,url:ApiEndpoints.local_packages);
      return LocalPackageModel.fromJson(response);
    } catch (e) {
      print("Error: at create booking Local $e");
    }
  }


}