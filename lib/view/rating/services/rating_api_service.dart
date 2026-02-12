import 'dart:convert';

import 'package:customer/core/toast_helper.dart';
import 'package:customer/data/network/api_endpoints.dart';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;

class RatingApiRepo{

 static Future<void> giveRating(String customerId,String bookingId,String rating,BuildContext context)async{
    try{
      final url = Uri.parse(ApiEndpoints.ratingApi);
      print('rating url is $url');
      final headers = {ApiEndpoints.bearerBase: ApiEndpoints.bearer};
      final body = jsonEncode({"customer_id": customerId,"booking_id": bookingId,"rating": rating});

      final response = await http.post(url,headers: headers,body: body);
      if(response.statusCode == 200){
        final decodedData = jsonDecode(response.body);
        if(decodedData['status'] == true){
          print('decoded data of rating submitted is $decodedData');
          showSuccessToast(context, decodedData['message']);
        }else{
          showErrorToast(context,  decodedData['message']);
        }


      }else{
        print('decoded data of rating submitted is $response');
        showErrorToast(context, 'Error occurred with status code: ${response.statusCode}');
      }
    }catch(e){
showErrorToast(context, e.toString());
    }

  }

}