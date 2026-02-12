import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:customer/core/const/string/app_string.dart';
import 'package:customer/core/const/svg/AppSVG.dart';
import 'package:customer/core/extensions/style_extension.dart';
import 'package:customer/core/general_widgets/common_utils.dart';
import 'package:customer/core/general_widgets/custom_leading_appbar.dart';
import 'package:customer/core/general_widgets/show_snackbar.dart';
import 'package:customer/core/share_preference.dart';
import 'package:customer/core/toast_helper.dart';
import 'package:customer/data/model/AutoLoginModel/auto_login_model.dart';
import 'package:customer/provider/data/global_data/global_user_data.dart';
import 'package:customer/provider/view_model/profile_view_model.dart';
import 'package:customer/view/profile/widgets/image_picker_cubit.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import '../../core/general_widgets/custom_button_widget.dart';
import '../../core/general_widgets/custom_text_form_field_widget.dart';
import '../../core/routes/routes_constant.dart';
import '../../core/styles/colorsRes.dart';
import '../../logic/authentication/auth_cubit.dart';
import '../../logic/base_state.dart';
import 'package:provider/provider.dart';

class CompleteProfileScreen extends StatefulWidget {
  const CompleteProfileScreen({super.key});

  @override
  State<CompleteProfileScreen> createState() => _CompleteProfileScreenState();
}

class _CompleteProfileScreenState extends State<CompleteProfileScreen> {
  static final _formKey = GlobalKey<FormState>();
  String? _selectedGender = 'Male';
String? dateOfBirth;
  @override
  void initState() {
    super.initState();
    final bloc = context.read<AuthCubit>();
    final user = GlobalUser.userData;
    if( user?.dob == null ||
        user?.dob == ""){
      setState(() {

        bloc.dobController.text = dateOfBirth ?? 'DD-MM-YYYY (Optional)';
      });
    }else{
      setState(() {
        try {
          // Parse user DOB safely (DD-MM-YYYY)
          final parsedDate = DateFormat('dd-MM-yyyy').parse(user!.dob.toString());

          // Format to same output
          final dob = DateFormat('dd-MM-yyyy').format(parsedDate);

          dateOfBirth = dob;
          bloc.dobController.text = dateOfBirth ?? 'DD-MM-YYYY (Optional)';
        } catch (e) {
          // If parsing fails, set default text
          bloc.dobController.text = 'DD-MM-YYYY (Optional)';
        }

      });


    }
    print('user mobile number is ${user?.mobile}');
    // Prefill all available user data
    bloc.nameNumber.text = user?.fullName ?? 'Full Name';
    bloc.phoneNumber.text = user?.mobile ?? '';
    bloc.emailController.text = user?.emailId ?? '';

    bloc.stateController.text =user?.stateName??'';
    bloc.cityController.text = user?.cityName ?? '';
    bloc.addressController.text = user?.address ?? '';
    bloc.referralController.text = user?.referralCode ?? '';

    _selectedGender = user?.gender?.isNotEmpty == true ? user!.gender : 'Male';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsRes.appColorWhite,
      appBar: CustomLeadingAppbar(
        screenName: AppString.completeYourProfile,
        showActions: false,
        backgroundColor: ColorsRes.appBackgroundColor,
        iconColor: ColorsRes.appColorBlack,
      ),
      body: _buildBody(context),
    );
  }

  Widget _buildBody(BuildContext context) {
    final bloc = context.read<AuthCubit>();

    bloc.phoneNumber.text = SharePreference.getMobileNumber;
    return BlocBuilder<AuthCubit, BaseState>(
      builder: (context, state) {
        final bloc = context.read<AuthCubit>();
        return GestureDetector(
          behavior: HitTestBehavior.translucent,
          // ensures taps pass through empty areas too
          onTap: () {
            FocusScope.of(context).unfocus(); // ✅ unfocus all text fields
          },
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Padding(
                padding: const EdgeInsets.only(
                  left: 16.0,
                  right: 16.0,
                  top: 0,
                  bottom: 20.0,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Align(
                      alignment: Alignment.center,
                      child: Padding(
                        padding: EdgeInsets.only(
                          left: 16.0,
                          right: 16.0,
                          top: 0,
                          bottom: 16.0,
                        ),
                        child: Text(
                          AppString.uploadYourProfile,
                          style: context.titleStyle.copyWith(fontSize: 16),
                        ),
                      ),
                    ),
                    BlocBuilder<ImagePickerCubit, String?>(
                      builder: (context, pickedFile) {
                        final imageFile =
                            pickedFile != null ? File(pickedFile) : null;
                        print('FilePath: $pickedFile');

                        // Update phone number field if needed
                        // bloc.phoneNumber.text = SharePreference.getMobileNumber;
                        return Align(
                          alignment: Alignment.center,
                          child: Container(
                            width: 120,
                            height: 120,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: ColorsRes.appColor,
                                width: 1,
                              ),
                            ),
                            child: Stack(
                              alignment: Alignment.center,
                              children: [

                                ClipOval(
                                  child: imageFile != null
                                      ? Image.file(
                                    imageFile,
                                    width: 120,
                                    height: 120,
                                    fit: BoxFit.cover,
                                  )
                                      : (GlobalUser.userData?.profileImage?.isNotEmpty == true)
                                      ? CachedNetworkImage(
                                    imageUrl: GlobalUser.userData!.profileImage!,
                                    width: 120,
                                    height: 120,
                                    fit: BoxFit.cover,
                                    placeholder: (context, url) => const Center(
                                      child: CupertinoActivityIndicator(),
                                    ),
                                    errorWidget: (context, url, error) => const Icon(
                                      Icons.person,
                                      size: 60,
                                      color: Colors.grey,
                                    ),
                                  )
                                      : SvgPicture.asset(
                                    AppSVG.profilePlaceHolder,
                                    width: 60,
                                    height: 60,
                                    fit: BoxFit.contain,
                                  ),
                                ),

                                // Camera Icon Button
                                Positioned(
                                  bottom: 0,
                                  right: 6,
                                  child: InkWell(
                                    onTap: () {
                                      _showImagePickerDialog(context);
                                    },
                                    borderRadius: BorderRadius.circular(20),
                                    child: Container(
                                      padding: const EdgeInsets.all(6),
                                      decoration: const BoxDecoration(
                                        color: Colors.blue,
                                        shape: BoxShape.circle,
                                      ),
                                      child: const Icon(
                                        Icons.camera_alt,
                                        color: Colors.white,
                                        size: 20,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                    Gap(20.h),
                    SizedBox(
                      height: 50.h,
                      child: CustomTextFormFieldWidget(
                        onChanged: (value) {
                          final isComplete = value.length == 50;
                          context.read<AuthCubit>().changeButtonState(
                            isComplete,
                          );
                          if (isComplete) {
                            FocusScope.of(context).unfocus();
                          }
                        },
                        controller: context.read<AuthCubit>().nameNumber,
                        maxLines: 1,
                        maxLength: 50,
                        prefix: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12.0),
                          child: SizedBox(
                            height: 15,
                            width: 15,
                            child: SvgPicture.asset(
                              AppSVG.profile,
                              height: 15,
                              width: 15,
                            ),
                          ),
                        ),
                        hintText:
                            (GlobalUser.userData?.fullName == null ||
                                    GlobalUser.userData?.fullName == "")
                                ? AppString.firstName
                                : GlobalUser.userData?.fullName,
                        hintStyleColor: Colors.grey,
                        keyBoardType: TextInputType.text,
                      ),
                    ),
                    Gap(16.h),
                    SizedBox(
                      height: 50.h,
                      child: CustomTextFormFieldWidget(
                        onChanged: (value) {
                          final isComplete = value.length == 10;
                          context.read<AuthCubit>().changeButtonState(
                            isComplete,
                          );
                          if (isComplete) {
                            FocusScope.of(context).unfocus();
                          }
                        },
                        controller: context.read<AuthCubit>().phoneNumber,
                        maxLines: 1,
                        maxLength: 10,
                        prefix: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12.0),
                          child: SizedBox(
                            height: 15,
                            width: 15,
                            child: SvgPicture.asset(
                              AppSVG.phone,
                              height: 15,
                              width: 15,
                            ),
                          ),
                        ),
                        hintText:
                            GlobalUser.userData?.mobile ??
                            AppString.mobileNumberHint,
                        hintStyleColor: Colors.grey,
                        keyBoardType: TextInputType.number,
                        filledColor: ColorsRes.grey.withOpacity(0.40),
                        filled: true,
                        isEnabled: false,
                      ),
                    ),
                    Gap(16.h),
                    SizedBox(
                      height: 50.h,
                      child: CustomTextFormFieldWidget(
                        onChanged: (value) {
                          final isComplete = value.length == 50;
                          context.read<AuthCubit>().changeButtonState(
                            isComplete,
                          );
                          if (isComplete) {
                            FocusScope.of(context).unfocus();
                          }
                        },
                        controller: context.read<AuthCubit>().emailController,
                        maxLines: 1,
                        maxLength: 50,
                        prefix: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12.0),
                          child: SizedBox(
                            height: 15,
                            width: 15,
                            child: SvgPicture.asset(
                              AppSVG.email,
                              height: 15,
                              width: 15,
                            ),
                          ),
                        ),
                        hintText:
                            (GlobalUser.userData?.emailId == null ||
                                    GlobalUser.userData?.emailId == "")
                                ? 'E-mail ID (Optional)'
                                : GlobalUser.userData?.emailId,
                        hintStyleColor: Colors.grey,
                        keyBoardType: TextInputType.emailAddress,
                      ),
                    ),
                    Gap(16.h),
                    InkWell(
                      onTap: () async {
                        DateTime? pickedDate = await showDatePicker(
                          context: context,
                          initialDate: DateTime(2000, 1, 1),
                          // Default DOB
                          firstDate: DateTime(1900),
                          // Earliest DOB allowed
                          lastDate: DateTime.now(),
                          // Latest DOB allowed
                          selectableDayPredicate: (DateTime day) {
                            return day.isBefore(DateTime.now()) ||
                                day.isAtSameMomentAs(DateTime.now());
                          },
                        );

                        if (pickedDate != null) {
                          // Format date as yyyy-MM-dd
                          String formattedDate =
                          DateFormat('dd-MM-yyyy').format(pickedDate);

                          // Set the value to your controller
                          context.read<AuthCubit>().dobController.text =
                              formattedDate;
                        }
                      },
                      child: SizedBox(
                        height: 50.h,
                        child: CustomTextFormFieldWidget(
                          controller: context.read<AuthCubit>().dobController,
                          isEnabled: false,
                          maxLines: 1,
                          prefix: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12.0,
                            ),
                            child: SizedBox(
                              height: 15,
                              width: 15,
                              child: SvgPicture.asset(
                                AppSVG.pickupDateTime,
                                height: 15,
                                width: 15,
                              ),
                            ),
                          ),
                          hintText:bloc.dobController.text,

                          hintStyleColor: Colors.grey,
                          keyBoardType: TextInputType.none,
                          onChanged: (value) {
                            final isComplete = value.length == 50;
                            context.read<AuthCubit>().changeButtonState(
                              isComplete,
                            );
                            if (isComplete) {
                              FocusScope.of(context).unfocus();
                            }
                          },
                        ),
                      ),
                    ),
                    Gap(16.h),

                    GestureDetector(
                      onTap: () {
                        context.push(RoutesConstant.STATE_SCREEN).then((_) {
                          setState(() {
                            bloc.stateController.text =
                                SharePreference.getStateName;
                          });

                          // SharePreference.setStateName = '';
                        });
                      },
                      child: SizedBox(
                        height: 50.h,
                        child: CustomTextFormFieldWidget(
                          controller: bloc.stateController,
                          maxLines: 1,
                          isEnabled: false,
                          suffix: Icon(Icons.arrow_forward_ios, size: 16),
                          prefix: Icon(
                            Icons.location_on_outlined,
                            size: 24,
                            color: Colors.black,
                          ),
                          hintText:
                              (GlobalUser.userData?.stateName == "" ||
                                      GlobalUser.userData?.stateName == null)
                                  ? 'Select State'
                                  : GlobalUser.userData?.stateName,
                          hintStyleColor: Colors.grey,

                          onChanged: (value) {
                            final isComplete = value.length == 50;
                            context.read<AuthCubit>().changeButtonState(
                              isComplete,
                            );
                            if (isComplete) {
                              FocusScope.of(context).unfocus();
                            }
                          },
                        ),
                      ),
                    ),
                    Gap(16.h),
                    GestureDetector(
                      onTap: () {
                        context.push(RoutesConstant.CITY_SCREEN).then((_) {
                          setState(() {
                            bloc.cityController.text =
                                SharePreference.getCityName;
                          });
                        });
                      },
                      child: SizedBox(
                        height: 50.h,
                        child: CustomTextFormFieldWidget(
                          controller: context.read<AuthCubit>().cityController,
                          maxLines: 1,
                          isEnabled: false,
                          suffix: Icon(Icons.arrow_forward_ios, size: 16),
                          prefix: Icon(
                            Icons.location_on_outlined,
                            size: 24,
                            color: Colors.black,
                          ),
                          hintText:
                              (GlobalUser.userData?.cityName == "" ||
                                      GlobalUser.userData?.cityName == null)
                                  ? 'Select City'
                                  : GlobalUser.userData?.cityName,
                          hintStyleColor: Colors.grey,
                          // keyBoardType: TextInputType.emailAddress,
                          onChanged: (value) {
                            final isComplete = value.length == 50;
                            context.read<AuthCubit>().changeButtonState(
                              isComplete,
                            );
                            if (isComplete) {
                              FocusScope.of(context).unfocus();
                            }
                          },
                        ),
                      ),
                    ),
                    Gap(16.h),
                    Row(
                      children: [
                        Text(
                          'Gender',
                          style: context.titleStyle.copyWith(fontSize: 16),
                        ),
                        Gap(16.w),
                        Radio<String>(
                          value: 'Male',
                          activeColor: ColorsRes.appColor,
                          fillColor: MaterialStateProperty.resolveWith<Color>((
                            states,
                          ) {
                            if (states.contains(MaterialState.selected)) {
                              return ColorsRes.appColor;
                            }
                            return ColorsRes.grey;
                          }),
                          groupValue: _selectedGender,
                          onChanged: (value) {
                            setState(() {
                              _selectedGender = value;
                            });
                          },
                        ),
                        Text(
                          'Male',
                          style: context.titleStyle.copyWith(fontSize: 14),
                        ),
                        SizedBox(width: 0.w),
                        Radio<String>(
                          value: 'Female',
                          activeColor: ColorsRes.appColor,
                          fillColor: MaterialStateProperty.resolveWith<Color>((
                            states,
                          ) {
                            if (states.contains(MaterialState.selected)) {
                              return ColorsRes.appColor;
                            }
                            return ColorsRes.grey;
                          }),
                          groupValue: _selectedGender,
                          onChanged: (value) {
                            setState(() {
                              _selectedGender = value;
                            });
                          },
                        ),
                        Text(
                          'Female',
                          style: context.titleStyle.copyWith(fontSize: 14),
                        ),
                      ],
                    ),
                    Gap(16.h),
                    TextFormField(
                      onChanged: (value) {
                        final isComplete = value.length == 50;
                        context.read<AuthCubit>().changeButtonState(isComplete);
                        if (isComplete) {
                          FocusScope.of(context).unfocus();
                        }
                      },
                      maxLines: 7,
                      controller: bloc.addressController,
                      decoration: InputDecoration(
                        hintText:(GlobalUser.userData?.address == "" ||
                            GlobalUser.userData?.address == null)? AppString.addressHint:GlobalUser.userData?.address,
                        hintStyle: context.hinttext2.copyWith(
                          fontWeight: FontWeight.w400,
                          fontSize: 14,
                          height: 15.66 / 12,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: const BorderSide(
                            color: Color(0xFF515151),
                            width: 1,
                          ),
                          borderRadius: BorderRadius.circular(9),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: const BorderSide(
                            color: Color(0xFF515151),
                            width: 1,
                          ),
                          borderRadius: BorderRadius.circular(9),
                        ),
                        border: OutlineInputBorder(
                          borderSide: const BorderSide(
                            color: Color(0xFF515151),
                            width: 1,
                          ),
                          borderRadius: BorderRadius.circular(9),
                        ),
                      ),
                      textAlign: TextAlign.start,

                      style: context.dropdowntext.copyWith(
                        fontWeight: FontWeight.w400,
                        fontSize: 12,
                        color: Colors.black,
                        height: 15.66 / 12,
                      ),
                    ),
                    Gap(16.h),
                    SizedBox(
                      height: 50.h,
                      child: CustomTextFormFieldWidget(
                        isUpperCase: true,
                        onChanged: (value) {
                          final isComplete = value.length == 50;
                          context.read<AuthCubit>().changeButtonState(
                            isComplete,
                          );
                          if (isComplete) {
                            FocusScope.of(context).unfocus();
                          }
                        },
                        controller:
                            context.read<AuthCubit>().referralController,
                        maxLines: 1,
                        maxLength: 50,
                        prefix: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12.0),
                          child: SizedBox(
                            height: 15,
                            width: 15,
                            child: SvgPicture.asset(
                              AppSVG.referral,
                              height: 15,
                              width: 15,
                            ),
                          ),
                        ),
                        hintText: AppString.referral,
                        hintStyleColor: Colors.grey,
                        keyBoardType: TextInputType.text,
                        filledColor: ColorsRes.offDarkWhite,
                        textCapitalization: TextCapitalization.characters,

                        filled: true,
                      ),
                    ),
                    Gap(24.h),
                    SafeArea(child: _buildVerifyIndividualButton(context)),
                    Gap(24.h),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildVerifyIndividualButton(BuildContext context) {
    return Consumer<ProfileViewModel>(
      builder: (context, provider, child) {
        return BlocBuilder<AuthCubit, BaseState>(
          builder: (context, state) {
            final authCubit = context.watch<AuthCubit>();
            return Padding(
              padding: const EdgeInsets.all(5.0),
              child: CustomButtonWidget(
                width: double.infinity,
                onTap: () async {
                  final userMobile =
                      GlobalUser.userData?.mobile.toString().trim();
                  final name = authCubit.nameNumber.text.trim();
                  final phone = userMobile ?? "";
                  final email = authCubit.emailController.text.trim();
                  final dob = authCubit.dobController.text.trim();
                  final stateName = authCubit.stateController.text.trim();
                  final city = authCubit.cityController.text.trim();
                  final gender = _selectedGender ?? "Not Selected";
                  final address = authCubit.addressController.text.trim();
                  final referral = authCubit.referralController.text.trim();
                  if (name.isEmpty) {
                    return showErrorToast(
                     context,'Please Enter Your Name'
                    );
                  }
                // else if (!isValidEmail(email)) {
                //     return showErrorToast(context, 'Please Enter Valid E-mail ID');
                //   }
                  if (stateName.isEmpty ||
                      GlobalUser.userData?.stateName == 'State') {
                    return showErrorToast(context, 'Please Select State');
                  }
                  if (city.isEmpty || GlobalUser.userData?.cityName == 'City') {
                   return showErrorToast(context, 'Please Select City');
                  }

                  if (gender.isEmpty) {
                    return showErrorToast(context, 'Please Select Your Gender');
                  }
                  String imageFile =
                      context.read<ImagePickerCubit>().selectedPath.toString();
                  final cityId =
                      (SharePreference.getCityId != null &&
                              SharePreference.getCityId.toString().isNotEmpty)
                          ? SharePreference.getCityId
                          : GlobalUser.userData?.cityId;

                  final stateId =
                      (SharePreference.getStateId != null &&
                              SharePreference.getStateId.toString().isNotEmpty)
                          ? SharePreference.getStateId
                          : GlobalUser.userData?.stateId;
                  final data = {
                    'full_name': name,
                    'email_id': email,
                    'gender': _selectedGender,
                    'mobile': phone,
                    'dob': dob,
                    'city_id': cityId,
                    'state_id': stateId,
                    'referral_code': referral,
                    'address': address,
                    'profile_image': imageFile,
                  };

                  dynamic file = {'profile_image': imageFile};
                  // final updatedProfileData =  AutoLoginModel.fromJson(data);

                  final res = await provider.completeProfile(
                    context,
                    data,
                    file,
                  );

                  if (res != null && res['status'] == true) {
                    final oldData = GlobalUser.userData;
                    final updatedData = oldData?.copyWith(
                      fullName: name,
                      emailId: email,
                      gender: gender,
                      mobile: phone,
                      dob: dob,
                      cityId: cityId,
                      stateId: stateId,
                      referralCode: referral,
                      address: address,
                      profileImage: res['data'],
                      cityName: city,
                      stateName: stateName,
                    );
                    final updatedProfileData = AutoLoginModel(
                      status: res['status'],
                      message: res['message'],
                      data: updatedData ?? oldData,
                    );
                    print('updated profile data is $updatedProfileData');
                    SharePreference.setProfilePicture = res['data'];
                    if (stateName.isNotEmpty)
                      SharePreference.setStateName = stateName;
                    if (city.isNotEmpty) SharePreference.setCityName = city;

                    GlobalUser.setUserData(updatedProfileData);
                    showSnackBars(
                      context: context,
                      message: res['message'],
                      widget: Icon(
                        Icons.check_circle,
                        size: 18,
                        color: Colors.green,
                      ),
                    );
                    Future.delayed(Duration(seconds: 2), () {
                      context.clearAndPush(
                        routePath: RoutesConstant.BOTTOM_NAV, extra: {},
                      );
                    });
                  }
                },
                color: ColorsRes.buttonColor,
                child:
                    provider.isLoading
                        ? const SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 3,
                          ),
                        )
                        : Text(
                          AppString.completeProfile,
                          style: context.titleStyle.copyWith(
                            color: Colors.black,
                          ),
                        ),
              ),
            );
          },
        );
      },
    );
  }

  bool isValidEmail(String email) {
    // Simple regex for email validation
    final regex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return regex.hasMatch(email);
  }

  void _showImagePickerDialog(BuildContext context) {
    final imagePickerCubit = context.read<ImagePickerCubit>();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Choose Image"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text("Gallery"),
                onTap: () async {
                  Navigator.pop(context); // close first
                  await Future.delayed(
                    const Duration(milliseconds: 250),
                  ); //  delay to avoid crash

                  imagePickerCubit.pickImage(ImageSource.gallery);
                },
              ),
              ListTile(
                leading: const Icon(Icons.camera),
                title: const Text("Camera"),
                onTap: () async {
                  Navigator.pop(context);
                  await Future.delayed(const Duration(milliseconds: 250));

                  imagePickerCubit.pickImage(ImageSource.camera);
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
