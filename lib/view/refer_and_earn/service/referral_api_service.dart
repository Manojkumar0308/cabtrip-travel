import 'dart:convert';

import 'package:customer/data/network/api_endpoints.dart';

import '../model/my_earnings_model.dart';

import 'package:http/http.dart' as http;
class ReferralApiRepo{


  static Future<ReferEarnModel> fetchReferralEarning(String customerId,String pageNo,String recordNo,String fDate,String tDate)async{
    final url = Uri.parse(ApiEndpoints.myReferral);
    print('refer and earn url $url');
    final body = jsonEncode(
      {"customer_id":customerId,"page_no":pageNo,"per_page_record":recordNo,"from_date":fDate,"to_date":tDate}
    );

    print('refer earn body $body');
    final headers = {

      'Authorization': ApiEndpoints.bearer,
    };
    try{
      final response = await http.post(url,headers: headers,body: body);
      if(response.statusCode == 200){
        final decodedData = jsonDecode(response.body);
      final data =  ReferEarnModel.fromJson(decodedData);
        print('refer earn data $decodedData');
        return data;
      }
      return ReferEarnModel(
        status: false,message: 'Something went wrong with status code ${response.statusCode}'
      );
    }catch(e){
      return ReferEarnModel(
          status: false,message: 'Error Occurred: $e'
      );
    }

  }
}