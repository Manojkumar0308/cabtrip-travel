import 'dart:convert';

import 'package:customer/core/extensions/style_extension.dart';
import 'package:customer/core/general_widgets/show_snackbar.dart';
import 'package:customer/data/network/api_endpoints.dart';
import 'package:customer/view/delete_account/model/delete_account_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
class DeleteApiRepo{
static Future<DeleteAccountModel?> deleteAccount(String customerId,BuildContext context)async{
  final url = Uri.parse(ApiEndpoints.deleteAccount);
  print('delete account url is $url');
final body = jsonEncode(
  {"customer_id":customerId}
);
  final headers = {'Authorization': ApiEndpoints.bearer};
  print('body of delete account is $body');
  try{
final response = await http.post(url,headers: headers,body: body);
if(response.statusCode==200){
  final decodedData = jsonDecode(response.body);
  return DeleteAccountModel.fromJson(decodedData);

}else{

  showSnackBars(context: context, message: 'Something went wrong with status code ${response.statusCode}');
  return DeleteAccountModel(
    status: false,
    message: 'Some thing went wrong with ${response.statusCode}'
  );
}

  }catch(e){
    showSnackBars(context: context, message: 'Error Occurred: $e');
    DeleteAccountModel(
        status: false,
        message: 'Error occurred: $e'
    );
  }
  return null;
}
}