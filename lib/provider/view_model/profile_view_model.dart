
import 'dart:convert';
import 'dart:io';
import 'package:customer/provider/repository/profile_repository.dart';
import 'package:flutter/material.dart';

import '../../core/routes/routes_constant.dart';

class ProfileViewModel extends ChangeNotifier {
  final _myRepo = ProfileRepository();
  bool isLoading = false;
  TextEditingController mobileNum = TextEditingController();

  Future <dynamic>completeProfile(context,dynamic data, dynamic file) async {
    try {
      isLoading = true;
      notifyListeners();
      var response = await _myRepo.completeProfileRepo(context,data,file);

     return response;
    } catch (e) {
      print("Error: $e");
    }finally{
      isLoading = false;
      notifyListeners();
    }
    }
}





