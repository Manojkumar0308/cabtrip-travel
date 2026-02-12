import 'dart:convert';
import 'package:customer/view/bookings/booking_detail/model/trip_detail_model.dart';
import 'package:http/http.dart' as http;
import '../../../../data/network/api_endpoints.dart';
import '../../booking/models/booking_model.dart';

class BookingDetailRepo{

  static Future<TripDetailModel> getBookingDetail(String customerId,String bookingId) async{
    try{
      final url = Uri.parse(ApiEndpoints.bookingDetail);
      print('Booking detail url is ---> $url');
      final headers = {'Authorization': ApiEndpoints.bearer};
      final body = jsonEncode({
        "customer_id":customerId,
        "booking_id": bookingId,
      });

      print('body of booking Detail is--> $body and header is $headers');
      final response = await http.post(url,headers: headers,body: body);
      if(response.statusCode == 200){
        final data = json.decode(response.body);

        print('Booking detail response ---> $data');
        return TripDetailModel.fromJson(data);
      }else{
        print('response is ==>> $response');
        return TripDetailModel(
          status: false,
          message:
          'Failed to fetch driver list (Status: ${response.statusCode})',
          data: null, paymentOptions: [], routeData: []
        );
      }

    }catch(e){
      print('Error at fetch Driver method  $e');
      return TripDetailModel( status: false,
        message: 'Something went wrong: $e',
        data: null, paymentOptions: [], routeData: [],);
    }

  }
}