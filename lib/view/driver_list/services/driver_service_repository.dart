import 'dart:convert';

import 'package:customer/data/network/api_endpoints.dart';
import 'package:http/http.dart' as http;
import '../models/driver_list_model.dart';

class DriverRepository{

  static Future<DriverListModel> fetchDriver(String bookingId) async{
    try{
      final url = Uri.parse(ApiEndpoints.driverList);
      print('driver list url is ---> $url');
      final headers = {'Authorization': ApiEndpoints.bearer};
      final body = jsonEncode({
        "booking_id": bookingId,
      });

      print('body is--> $body and header is $headers');
      final response = await http.post(url,headers: headers,body: body);
      if(response.statusCode == 200){
      final data = json.decode(response.body);

      print('driver list response ---> $data');
      return DriverListModel.fromJson(data);
      }else{
        print('response is ==>> $response');
        return DriverListModel(
          status: false,
          message:
          'Failed to fetch driver list (Status: ${response.statusCode})',
          data: [],
        );
      }

    }catch(e){
      print('Error at fetch Driver method  $e');
      return DriverListModel( status: false,
        message: 'Something went wrong: $e',
        data: [],);
    }
   
  }

}