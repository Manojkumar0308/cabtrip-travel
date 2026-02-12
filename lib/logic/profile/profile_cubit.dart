import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../base_state.dart';

part 'profile_state.dart';

class ProfileCubit extends Cubit<BaseState> {

  String userType = "";
  String mentorVerification = '';
  String partyWorkerVerification = '';
  String userProfilePath = '';
  String userProfileUrl = '';
  String fcmToken = '';
  bool isProfileSelected = false;
  TextEditingController name = TextEditingController();
  List<String> genders = ["Male", "Female"];
  List userTypes = ["Student", "Party worker", "Mentor", "Public"];
  String gender = 'Male';
  TextEditingController email = TextEditingController();
  TextEditingController phoneNumber = TextEditingController();
  TextEditingController district = TextEditingController();
  TextEditingController constituentAssembly = TextEditingController();
  String countryCode = "+91";
  TextEditingController dateOfBirth = TextEditingController();
  DateTime? dob;
  TextEditingController specialization = TextEditingController();
  TextEditingController mentorHighestQualification = TextEditingController();
  TextEditingController occupation = TextEditingController();
  TextEditingController shortIntro = TextEditingController();

  // TextEditingController mentorSpecialization = TextEditingController();
  bool isMentorChatAllowed = true;
  String tenMarkSheet = "";
  String twelveMarkSheet = "";
  String graduationMarkSheet = "";
  String postMarkSheet = "";
  String tenMarkSheetName = "";
  String twelveMarkSheetName = "";
  String graduationMarkSheetName = "";
  String postMarkSheetName = "";

  ProfileCubit() : super(ProfileInitial());

  updateScreen() {
    emit(UpdateUserType());
  }
}
