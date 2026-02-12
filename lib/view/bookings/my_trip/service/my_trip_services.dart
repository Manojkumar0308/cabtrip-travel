import 'dart:convert';

import 'package:customer/data/network/api_endpoints.dart';
import 'package:http/http.dart' as http;
import '../model/my_trip_model.dart';

class MyTripRepository {
  static Future<TripModel> fetchTrips(
    String customerId,
    String status,
    String pageNo,
    String perPageRecord,
  ) async {
    final url = Uri.parse(ApiEndpoints.bookingList);
    print('Booking list url are -->$url');
    try {
      final headers = {'Authorization': ApiEndpoints.bearer};
      final body = {
        "customer_id": customerId,
        "status": status,
        "page_no": pageNo,
        "per_page_record": perPageRecord,
      };
      print('headers booking List is ---> $headers and body is $body');

      final response = await http.post(url, headers: headers, body: jsonEncode(body));
      if (response.statusCode == 200) {
        final decodedData = jsonDecode(response.body);
        print('decoded data of my trip bookings $decodedData');
        return TripModel.fromJson(decodedData);
      } else {
        return TripModel(
          status: false,
          data: [],
          message:
              'Something went wrong with status code ${response.statusCode}',
        );
      }
    } catch (e) {
      print('Error occured :$e');
      return TripModel(status: false, data: [], message: 'Error occured $e');
    }
  }
}
