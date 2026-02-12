import 'dart:convert';

import '../../../../data/network/api_endpoints.dart';
import '../models/assigned_vendor_model.dart';
import 'package:http/http.dart' as http;
class AssignedVendorRepo{
 static Future<AssignedVendorModel> fetchAssignedVendor(String customerId,String bookingId,String betId) async {
    final url = Uri.parse(ApiEndpoints.assignVendor);
    print(' assigned vendor url $url');

    final headers = {

      'Authorization': ApiEndpoints.bearer,
    };
    final body = jsonEncode({"customer_id":customerId,"booking_id":bookingId,"bet_id":betId});
    print(' assigned vendor body ---> $body');
    try {
      final response = await http.post(url, headers: headers,body: body);

      if (response.statusCode == 200) {
        final decodedData = json.decode(response.body);
        print(' assigned vendor response ---> $decodedData');
        return AssignedVendorModel.fromJson(decodedData);
      } else {
        print(' Failed to load data: ${response.statusCode}');
        return AssignedVendorModel(status: false,message: 'Error occurred with status Code ${response.statusCode}');
      }
    } catch (e) {
      print('⚠️ Exception in fetchAmounts ---->>> assigned Vendor: $e');
      return AssignedVendorModel(status: false,message: 'Error occurred  $e');
    }
  }
}