import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:customer/data/network/api_endpoints.dart';
import 'package:customer/view/coupons/models/coupon_model.dart';

class CouponApiService {
 static Future<CouponModel> fetchCoupons(String customerId, String bookingId) async {
    try {
      final url = Uri.parse(ApiEndpoints.couponList);
      final headers = {'Authorization': ApiEndpoints.bearer};
      final body = jsonEncode({
        "customer_id": customerId,
        "booking_id": bookingId,
      });
      final response = await http.post(url, headers: headers, body: body);
      if (response.statusCode == 200) {
        final decodedData = jsonDecode(response.body);
        print('coupon decoded Data $decodedData');
        return CouponModel.fromJson(decodedData);
      } else {
        return CouponModel(
          status: false,
          data: null,
          message: 'Error with status code ${response.statusCode}',
        );
      }
    } catch (e) {
      print('Error occurred at coupon data  $e');
      return CouponModel(status: false, data: null, message: '$e');
    }
  }
}
