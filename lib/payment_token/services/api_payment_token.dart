import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:customer/data/network/api_endpoints.dart';
import 'package:customer/payment_token/model/payment_token_model.dart';

class ApiPaymentToken {
  static Future<PaymentTokenModel> getPaymentToken(String customerId,String bookingId,String amount,) async {
    try {
      final url = Uri.parse(ApiEndpoints.generatePaymentToken);
      print('payment token url is --> $url');
      final headers = {'Authorization': ApiEndpoints.bearer};
      final body = jsonEncode({
        "customer_id": customerId,
        "booking_id": bookingId,
        "amount": amount,

        "app_type": "android",
      });
      print('Headers is $headers and body is $body');
 final response = await http.post(url,headers: headers,body: body);
 if(response.statusCode == 200 ){
 final decodedData =  json.decode(response.body);
 print('payment token decoded data $decodedData');
 return PaymentTokenModel.fromJson(decodedData);
 }else{
   print('Error occured ${response.body} with status code ${response.statusCode}');
   return PaymentTokenModel({
     "status": false,
     "razorpay_order_id": "XXXXXX",
     "amount": "XXXX",
     "key_id": "XXXXXX",
     "message": "XXXXX",
     "order_id": "XXXXX",
     "table_id": "XXXX",
     "booking_id": "XXXX"
   });
 }

    } catch (e) {
      print('Erron in payment token :$e');
      return   PaymentTokenModel({
        "status": false,
        "razorpay_order_id": "XXXXXX",
        "amount": "XXXX",
        "key_id": "$e",
        "message": "XXXXX",
        "order_id": "XXXXX",
        "table_id": "XXXX",
        "booking_id": "XXXX"
      });
    }
  }
}
