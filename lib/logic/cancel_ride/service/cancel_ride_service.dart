import 'dart:convert';

import 'package:customer/data/network/api_endpoints.dart';
import 'package:http/http.dart' as http;

import '../model/cancelBooking_model.dart';
import '../model/cancel_ride_model.dart';





class CancelRideReasonApi{
  static Future<CancelRideReasonModel> getCancelList()async{
    try{
      final url = Uri.parse(ApiEndpoints.cancelReason);
      print('cancel reason url $url');
      final headers = {'Authorization': ApiEndpoints.bearer};
      print('cancel reason headers $headers');
      final response = await http.get(url,headers: headers);
      if(response.statusCode == 200){
     final decodedData =   jsonDecode(response.body);
     print('decoded day=ta for cancel reason is $decodedData');
     return CancelRideReasonModel.fromJson(decodedData);
      }else{
        return CancelRideReasonModel(status: false,message: "Error Occurred with status Code ${response.statusCode}");
      }
    }catch(e){
      return CancelRideReasonModel(status: false,message: "Error Occurred $e");
    }
  }

  static Future<CancelBooking> getCancelBooking(String bookingId,String reason)async{
    try{
      final url = Uri.parse(ApiEndpoints.cancelBooking);
      print('cancel booking url $url');
      final headers = {'Authorization': ApiEndpoints.bearer};
      print('cancel booking headers $headers');
      final body = jsonEncode(
        {
          "booking_id": bookingId,
          "reason": reason

      });
      print('body of cancel Ride $body');
      final response = await http.post(url,headers: headers,body: body);
      if(response.statusCode == 200){
        final decodedData =   jsonDecode(response.body);
        print('decoded data for cancel booking is $decodedData');
        return CancelBooking.fromJson(decodedData);
      }else{
        return CancelBooking(status: false,message: "Error Occurred with status Code ${response.statusCode}");
      }
    }catch(e){
      return CancelBooking(status: false,message: "Error Occurred $e");
    }
  }
}