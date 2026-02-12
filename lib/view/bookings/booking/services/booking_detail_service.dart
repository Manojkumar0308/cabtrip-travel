import 'dart:convert';
import 'dart:math';

import 'package:customer/data/network/api_endpoints.dart';
import 'package:customer/view/bookings/booking/models/booking_model.dart';
import 'package:http/http.dart' as http;

import '../models/confirm_booking.dart';
class BookingDetailService{

  static Future<BookingDetailModel> fetchBookingDetail(String customerId,String bookingId) async{
    try{
      final url = Uri.parse(ApiEndpoints.bookingDetail);
      final headers = {'Authorization': ApiEndpoints.bearer};
     final body = {"customer_id":customerId,"booking_id":bookingId};
     final response = await http.post(url,headers: headers,body: jsonEncode(body));
     print('Response of Booking Detail $response');
      print('body of Booking Detail $body');
      print('url of Booking Detail $url');
      print('Header of Booking Detail $headers');
     if(response.statusCode==200){
       final decodedData = jsonDecode(response.body);
       print('decodedData of bookingDetail $decodedData');
       return BookingDetailModel.fromJson(decodedData);
    }else{
     return  BookingDetailModel(status: false,data: null,message: 'Error with status Code ${response.statusCode}');
    }
    }catch(e){
      print('Error occurred : $e');
      return  BookingDetailModel(status: false,data: null,message: 'Error occurred $e');
    }
  }

 static Future<ConfirmBookingModel> confirmBooking(String customerId,String payViaWallet,String bookingId,String betId,String couponId,String baseFare,String gstAmt,String totalFare,String paymentOption, String paymentOptionId,String totalAmt)async{
    try{
final url = Uri.parse(ApiEndpoints.confirmBooking);
final headers = {'Authorization': ApiEndpoints.bearer};
final body = jsonEncode({
  "customer_id":customerId,
  "pay_via_wallet":payViaWallet,
  "booking_id": bookingId,
  "bet_id": betId,
  "coupon_id":couponId,
  "base_fare": baseFare,
  "gst_amount": gstAmt,
  "total_fare": totalFare,
  "payment_option_type":paymentOption,
  "payment_option_id":paymentOptionId,
  "total_amount":totalAmt

});
print('confirm booking body --> $body');
print('confirm booking url --> $url');
final response = await http.post(url,headers: headers,body: body);
if(response.statusCode == 200){
  final data = jsonDecode(response.body);
  print('confirm booking  decoded data  --> $data');
  return ConfirmBookingModel.fromJson(data);
}else{
  print('confirm booking  decoded data  --> ${response.body}');
  return ConfirmBookingModel(status: false,message: 'Error Occurred with ${response.statusCode}');
}
    }catch(e){
      print('Error at booking Detail $e');
      return ConfirmBookingModel(
        status: false,message: '$e'
      );
    }


  }
}