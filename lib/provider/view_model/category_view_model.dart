import 'package:customer/provider/model/Vahicle_category_model.dart';
import 'package:flutter/material.dart';
import '../repository/category_repository.dart';
class CategoryViewModel extends ChangeNotifier {
  final _myRepo = CategoryRepository();
  bool isLoading = false;
  VahicleCategoryModel categoryRes = VahicleCategoryModel();
  TextEditingController categoryControllerLocal = TextEditingController();
  TextEditingController categoryControllerAirport = TextEditingController();
  TextEditingController categoryControllerOutstationOneway = TextEditingController();
  TextEditingController categoryControllerRoundTrip = TextEditingController();

  String? selectedVehicleId ;
  void setVehicleId(String id){
    selectedVehicleId = id;
    notifyListeners();
  }
  Future <void>vehicleCategoryApi(context,) async {
    try {
      isLoading = true;
      notifyListeners();
      categoryRes = await _myRepo.vehicleCatRepo(context);
    } catch (e) {
      print("Error: $e");
    }finally{
      isLoading = false;
      notifyListeners();
    }
  }

}





