import 'dart:convert';
import 'package:customer/data/network/api_endpoints.dart';
import 'package:customer/view/wallet/models/wallet_plan_model.dart';
import 'package:http/http.dart' as http;

import '../models/verify_payment_modell.dart';
import '../models/wallet_balance_model.dart';
import '../models/wallet_history.dart';

class AmountRepository {
  Future<AmountResponse?> fetchAmounts() async {
    final url = Uri.parse(ApiEndpoints.recharge_plan);
    print('🔗 recharge url $url');

    final headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': ApiEndpoints.bearer,
    };

    try {
      final response = await http.get(url, headers: headers);

      if (response.statusCode == 200) {
        final body = json.decode(response.body);
        print('✅ wallet plans ---> $body');
        return AmountResponse.fromJson(body);
      } else {
        print('❌ Failed to load data: ${response.statusCode}');
        return null;
      }
    } catch (e) {
      print('⚠️ Exception in fetchAmounts: $e');
      return null;
    }
  }

  //Wallet History

  Future<WalletHistoryModel> getWalletHistory(
    String customerId,
    String fDate,
    String toDate,
    String pageNo,
    String perPageRecord,
  ) async {
    try {
      final url = Uri.parse(ApiEndpoints.wallet_history);
      print('wallet history url $url');
      final headers = {'Authorization': ApiEndpoints.bearer};
      final body = jsonEncode({
        "customer_id": customerId,
        "from_date": fDate,
        "to_date": toDate,
        "page_no": pageNo,
        "per_page_record": perPageRecord,
      });
      print(body);
      final response = await http.post(url, headers: headers, body: body);
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        print('wallet history --->$data and $body');
        return WalletHistoryModel.fromJson(data);
      } else {
        print('Error while fetching data ${response.statusCode}');
        return WalletHistoryModel(
          status: false,
          data: [],
          message: 'Server Error ${response.statusCode}',

        );
      }
    } catch (e) {
      print('Error: $e ');
     return WalletHistoryModel(  status: false,
       data: [],
       message: 'Server Error $e',
     );
    }
  }

  //Wallet Balance.
  Future<WalletBalanceModel?> fetchWalletBal(String customerId) async {
    try {
      final url = Uri.parse(ApiEndpoints.wallet_balance);
      print('wallet balance url $url');
      final headers = {'Authorization': ApiEndpoints.bearer};
      final body = jsonEncode({"customer_id": customerId});
      print('wallet balance body :$body');
      final response = await http.post(url, headers: headers, body: body);
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        print('wallet balance data : $data');
        return WalletBalanceModel.fromJson(data);
      }
    } catch (e) {
      print('Error: get wallet $e');
      return null;
    }
    return null;
  }

  //Verify Payment
static Future<VerifyPaymentModel> verifyPayment(Map<String,dynamic>  map) async {
    try{
      final url = Uri.parse(ApiEndpoints.verifyPayment);
      print('verify payment url $url');
      final headers = {'Authorization': ApiEndpoints.bearer};
      final body = jsonEncode(map);
      print('verify payment body :$body');
      final response = await http.post(url, headers: headers, body: body);
      if(response.statusCode == 200){
        print('if part verify payment $response');
       final decodedResponse =  jsonDecode(response.body);
       print('decoded response of verifyPayment --> $decodedResponse');
       return VerifyPaymentModel.fromJson(decodedResponse);
      }else{
        print('else part verify payment $response');
        return VerifyPaymentModel(status: false,message: 'Error Occurred with status Code ${response.statusCode}');
      }
    }catch(e){
      print('Error $e');
      return VerifyPaymentModel(status: false,message: 'Error Occurred $e');
    }
}

}
