import 'dart:convert';

import '../../../data/network/api_endpoints.dart';
import '../model/notification_model.dart';
import 'package:http/http.dart' as http;
class NotificationRepo{
  static Future<NotificationModel> fetchNotifications()async{
    final url = Uri.parse(ApiEndpoints.notificationsList);
    print('🔗 notificationList url $url');

    final headers = {

      'Authorization': ApiEndpoints.bearer,
    };

    try {
      final response = await http.get(url, headers: headers);

      if (response.statusCode == 200) {
        final body = json.decode(response.body);
        print('✅ notification list   ---> $body');
        return NotificationModel.fromJson(body);
      } else {
        print('❌ Failed to load data: ${response.statusCode}');
        return NotificationModel(status: false,message: "Error occurred with status code ${response.statusCode
        }");
      }
    } catch (e) {
      print('⚠️ Exception in NotificationList: $e');
      return NotificationModel(status: false,message: "Error occurred with exception $e");
    }
  }
}