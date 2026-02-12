
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../../data/network/api_endpoints.dart';
import '../model/help_support_model.dart';
class HelpSupportRepo{
 static Future<HelpSupportModel> fetchAmounts() async {
    final url = Uri.parse(ApiEndpoints.helpSupport);
    print(' help support url $url');

    final headers = {

      'Authorization': ApiEndpoints.bearer,
    };

    try {
      final response = await http.get(url, headers: headers);

      if (response.statusCode == 200) {
        final body = json.decode(response.body);
        print(' help support ---> $body');
        return HelpSupportModel.fromJson(body);
      } else {
        print('❌ Failed to load data: ${response.statusCode}');
        return HelpSupportModel(status: false,message: "Error occurred with status code ${response.statusCode
        }");
      }
    } catch (e) {
      print('⚠️ Exception in fetchAmounts: $e');
      return HelpSupportModel(status: false,message: "Error occurred with exception $e");
    }
  }
}