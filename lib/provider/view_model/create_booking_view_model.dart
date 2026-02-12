import 'package:customer/core/toast_helper.dart';
import 'package:customer/provider/data/model/Local_package_model.dart';
import 'package:customer/view/bookings/booking/bloc/booking_detail_cubit.dart';
import 'package:flutter/material.dart';
import '../../core/general_widgets/common_utils.dart';
import '../../core/general_widgets/show_snackbar.dart';
import '../../core/routes/routes_constant.dart';
import '../repository/create_booking_repo.dart';
class CreateBookingViewModel extends ChangeNotifier {
  final _myRepo = CreateBookingRepository();
  bool isLoading = false;
LocalPackageModel packagesRes = LocalPackageModel();
  String? bookingId;
  Future <dynamic>createBookingApi(context,dynamic data,) async {
    try {
      isLoading = true;
      notifyListeners();
     var res =  await _myRepo.createBookingRepo(context,data);
      if (res != null) {
        final id = res["data"] ?? res.bookingId ?? "N/A";
        if (id.toString().isNotEmpty) {
          bookingId = id.toString();
          notifyListeners();
          print("✅ Booking ID saved: $bookingId");
        }
      }

      return res ;
    } catch (e) {
      showErrorToast(context, e.toString());
      print("Error at create booking api at create Booking viewmodel: $e");
    }finally{
      isLoading = false;
      notifyListeners();
    }
  }

  Future <dynamic>createBookingLocalApi(context,dynamic data,) async {
    try {
      isLoading = true;
      notifyListeners();
      var res =  await _myRepo.createBookingLocal(context,data);
      showSnackBars(context: context, message: res['message'],backgroundColor: Colors.white);



      return res ;
    } catch (e) {
      print("Error: $e");
    }finally{
      isLoading = false;
      notifyListeners();
    }
  }

// String? selectedLo0calPackage;
//   void setSelectedLocalPackage(String? value) {
//     selectedLo0calPackage = value;
//     notifyListeners();
//   }
  TextEditingController selectedPackages = TextEditingController();
  Future <void>getLocalPackages(context,) async {
    try {
      isLoading = true;
      notifyListeners();
       packagesRes = await _myRepo.localPackagesRepo(context);
    } catch (e) {
      print("Error: $e");
    }finally{
      isLoading = false;
      notifyListeners();
    }
  }

}





