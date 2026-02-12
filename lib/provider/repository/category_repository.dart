import '../../core/general_widgets/common_utils.dart';
import '../../data/network/api_endpoints.dart';
import '../data/network/baseapi_services.dart';
import '../data/network/networkApiServices.dart';
import '../model/Vahicle_category_model.dart';

class CategoryRepository{
  final BaseApiServices  _baseApiServices = NetworkApiServices();
  Future<dynamic> vehicleCatRepo(context) async {
    try {
      dynamic response = await _baseApiServices.getGetApiResponse(context,url:  ApiEndpoints.vehicleCategory);
      print('vehicle category api message ${response['message']}');
      // showSnackBar(context: context, message: response['message']);
      return  VahicleCategoryModel.fromJson(response);
    } catch (e) {
      print("Error: $e");
    }
  }




}