import 'package:customer/core/general_widgets/vehicle_category.dart';
import 'package:customer/core/toast_helper.dart';
import 'package:customer/provider/view_model/category_view_model.dart';
import 'package:customer/provider/view_model/create_booking_view_model.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:customer/core/extensions/style_extension.dart';
import 'package:customer/core/styles/colorsRes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import '../../../core/const/images/app_images.dart';
import '../../../core/const/string/app_string.dart';
import '../../../core/const/svg/AppSVG.dart';
import '../../../core/general_widgets/custom_button_widget.dart';
import '../../../core/general_widgets/custom_text_form_field_widget.dart';
import '../../../core/general_widgets/show_snackbar.dart';
import '../../../core/routes/routes_constant.dart';
import '../../../core/share_preference.dart';
import '../../../logic/authentication/auth_cubit.dart';
import '../../../logic/base_state.dart';
import '../../../logic/calender_logic/date_time_pick.dart';
import '../../../logic/driverCounter/driver_count_cubit.dart';
import '../../../provider/data/global_data/global_user_data.dart';
import '../../../utils/headings.dart';
import '../widgets/passenger_count_dialog.dart';

class LocalPackagesWidgets extends StatefulWidget {
  const LocalPackagesWidgets({super.key});

  @override
  State<LocalPackagesWidgets> createState() => _LocalPackagesWidgetsState();
}

class _LocalPackagesWidgetsState extends State<LocalPackagesWidgets>
    with TickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
int count = 1;
  @override
  void initState() {
    final authCubit = context.read<AuthCubit>();
   authCubit.noOfPassengerController.text = count.toString();
    SharePreference.setTripType = 'local';
    final dateTimeCubit = context.read<DateTimeCubit>();
    dateTimeCubit.resetDateTime();
    dateTimeCubit.emit(DateTimeState());
    Future.microtask(() {
      Provider.of<CategoryViewModel>(
        context,
        listen: false,
      ).vehicleCategoryApi(context);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<AuthCubit>();
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.only(
          left: 16.0,
          right: 16.0,
          top: 0,
          bottom: 16.0,
        ),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Gap(10.h),
              InkWell(
                onTap: () {
                  context
                      .push(
                        RoutesConstant.CITY_SCREEN,
                        extra: {'selectAddressType': 'pickupCity'},
                      )
                      .then((value) {
                        bloc.localPickupController.text =
                            SharePreference.getPickupCityName;
                        bloc.pickUpCityId = SharePreference.getPickupCityId;
                      });
                },
                child: buildBody(
                  context,
                  onChanged: (value) {
                    final isComplete = value.length == 50;
                    context.read<AuthCubit>().changeButtonState(isComplete);
                    if (isComplete) {
                      FocusScope.of(context).unfocus();
                    }
                  },
                  controller: context.read<AuthCubit>().localPickupController,
                  title: 'Pickup City',
                  icon: AppSVG.arrow_forward,
                  isPickup: true,
                  isBorder: true,
                ),
              ),

              Gap(10.h),

              Consumer<CreateBookingViewModel>(
                builder: (context, value, child) {
                  return InkWell(
                    onTap: () async {
                      context.push(RoutesConstant.LOCAL_PACKAGE_SCREEN);
                    },
                    child: buildBody(
                      context,
                      controller: value.selectedPackages,
                      title: 'Local Packages',
                      icon: AppSVG.localPackages,
                    ),
                  );
                },
              ),

              Gap(10.h),

              Consumer<CategoryViewModel>(
                builder: (context, value, child) {
                  return InkWell(
                    onTap: () {
                      value.categoryControllerLocal.text = "";
                      showModalBottomSheet(
                        useSafeArea: true,
                        barrierColor: Colors.black.withOpacity(0.4),
                        transitionAnimationController: AnimationController(
                          vsync: this,
                          duration: const Duration(milliseconds: 300),
                        ),
                        context: context,
                        builder: (_) {
                          return Consumer<CategoryViewModel>(
                            builder: (context, provider, child) {
                              final data = provider.categoryRes.data;
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const SizedBox(height: 12),
                                  const Center(
                                    child: Text(
                                      'Select Vehicle Category',
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.black87,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 10),

                                  Expanded(
                                    child: ListView.builder(
                                      physics: const BouncingScrollPhysics(),
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 8,
                                      ),
                                      itemCount: data?.length ?? 0,
                                      itemBuilder: (context, index) {
                                        final category = data![index];
                                        return Padding(
                                          padding: const EdgeInsets.only(
                                            top: 10.0,
                                          ),
                                          child: VehicleCategoryCard(
                                            categoryName:
                                                category.category ?? '',
                                            imageUrl: category.imagePath ?? '',

                                              seatingCapacity: category.seatingCapacity ?? 'N/A',
                                            onSelect: () {
                                              final selectedCategory =
                                                  category.category ?? '';

                                              provider
                                                  .categoryControllerLocal
                                                  .text = selectedCategory;
                                              provider.setVehicleId(
                                                category.id ?? "",
                                              );
                                              Navigator.pop(context);
                                            },
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                ],
                              );
                            },
                          );
                        },
                      );
                    },
                    child: buildBody(
                      context,
                      controller: value.categoryControllerLocal,
                      title: 'Vehicle Category',
                      icon: AppSVG.car,
                    ),
                  );
                },
              ),

              Gap(10.h),

              BlocBuilder<DateTimeCubit, DateTimeState>(
                builder: (context, state) {
                  return InkWell(
                    onTap: () {
                      context.read<DateTimeCubit>().pickPickupDateTime(context);
                    },
                    child: buildBody(
                      context,
                      controller: TextEditingController(text: state.pickupText),
                      title: 'Pickup Date & Time',
                      icon: AppSVG.pickupDateTime,
                    ),
                  );
                },
              ),

              Gap(10.h),
              SizedBox(
                height: 50.h,
                child: CustomTextFormFieldWidget(
                  isRead: true,
                  onChanged: (value) {
                    final isComplete = value.length == 50;
                    context.read<AuthCubit>().changeButtonState(isComplete);
                    if (isComplete) {
                      FocusScope.of(context).unfocus();
                    }
                  },
                  // controller:
                  // context
                  //     .read<AuthCubit>()
                  //     .noOfPassengerController,
                  maxLines: 1,
                  maxLength: 50,
                  suffix: Padding(
                    padding: const EdgeInsets.only(right:10.0),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        GestureDetector(
                          onTap: (){
                            setState(() {

                              count++;
                              context
                                  .read<AuthCubit>()
                                  .noOfPassengerController.text = count.toString();

                            });
                            print('value of count $count');
                          },
                          child: Icon(Icons.add_circle_outline, size: 30,
                              color: ColorsRes.appColorBlue),
                        ), SizedBox(width:10),
                        CustomText(text:  context
                            .read<AuthCubit>()
                            .noOfPassengerController.text ,fontSize: 14,fontWeight: FontWeight.w500,),
                        SizedBox(width:10),
                        GestureDetector(
                            onTap: (){
                              setState(() {
                                if (count ==1) {

                                  context
                                      .read<AuthCubit>()
                                      .noOfPassengerController.text = count.toString();
                                } else {
                                  count--;
                                  context
                                      .read<AuthCubit>()
                                      .noOfPassengerController.text = count.toString();
                                }

                              });
                              print('value of count $count');
                            },
                            child: Icon(Icons.remove_circle_outline,  color: ColorsRes.appColorBlue,size: 30)),
                      ],
                    ),
                  ),
                  prefix: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10.0),
                    child: Container(
                      height: 20,
                      width: 20,

                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6.0),
                        child: Image.asset(
                          AppImages.passengers,
                          height: 10,
                          width: 10,
                        ),
                      ),
                    ),
                  ),
                  hintText: 'No.of Passengers',
                  hintStyleColor: Colors.black,
                  keyBoardType: TextInputType.text,
                  isEnabled: true,
                ),
              ),
              // InkWell(
              //   onTap: () {
              //     showModalBottomSheet(
              //       useSafeArea: true,
              //       shape: RoundedRectangleBorder(
              //         borderRadius: BorderRadius.circular(20),
              //       ),
              //       context: context,
              //       builder:
              //           (_) => SafeArea(
              //             child: PassengerCountDialog(
              //               initialCount: 1,
              //               onDone: (int count) {
              //                 bloc.updatePassengerCount(count.toString());
              //                 print("Selected passengers: $count");
              //               },
              //             ),
              //           ),
              //     );
              //   },
              //   child: buildBody(
              //     context,
              //     controller: bloc.noOfPassengerController,
              //     title: 'No. of Passengers',
              //     icon: AppSVG.passengers,
              //   ),
              // ),

              Gap(30.h),
              Gap(20.h),

              BlocBuilder<AuthCubit, BaseState>(
                builder: (context, state) {
                  final authCubit = context.watch<AuthCubit>();
                  final provider = Provider.of<CategoryViewModel>(context);
                  final driverCubit = context.read<DriverContCubit>();
                  return Consumer<CreateBookingViewModel>(
                    builder: (context, providerValue, child) {
                      return BlocBuilder<DateTimeCubit, DateTimeState>(
                        builder: (context, state) {
                          return Padding(
                            padding: const EdgeInsets.all(5.0),
                            child: CustomButtonWidget(
                              width: double.infinity,
                              onTap: () async {
                                final customerId = GlobalUser.userData?.id;
                                final pickupCity =
                                    authCubit.localPickupController.text.trim();
                                final package =
                                    providerValue.selectedPackages.text.trim();
                                final vehicleCategory =
                                    provider.categoryControllerLocal.text
                                        .trim();

                                final passengers =
                                    authCubit.noOfPassengerController.text
                                        .trim();
                                if (pickupCity.isEmpty ||
                                    pickupCity == 'Pickup City') {
                                  showErrorToast(
                                    context,
                                   "Please select Pickup City",

                                  );
                                  return;
                                }
                                if (package.isEmpty) {
                                  showErrorToast(
                                   context,
                                   "Please select package field",

                                  );
                                  return;
                                }
                                if (vehicleCategory.isEmpty) {
                                  showErrorToast(
                                     context,
                                   "Please select Vehicle Category field",

                                  );
                                  return;
                                }

                                if (passengers.isEmpty ||
                                    passengers == 'Passengers') {
                                  showErrorToast(
                                     context,

                                        "Please select number of passengers field",

                                  );
                                  return;
                                }
                                String date = '';
                                String time = '';
                                try {
                                  final pickupdatetime = state.pickupText;
                                  final parts = pickupdatetime.split(',');
                                  String originalDate = parts[0].trim();
                                  DateTime parsedDate = DateFormat('dd-MM-yyyy').parse(originalDate);
                                  date = DateFormat('yyyy-MM-dd').format(parsedDate);
                                  time = parts[1].trim();
                                } catch (e) {
                                  showErrorToast(
                                   context,
                              "Please select Date/Time field.",

                                  );
                                  return;
                                }

                                final tripType =
                                    SharePreference.tripType
                                        .toString()
                                        .toLowerCase();
                                String firstWord = tripType.split(' ').first;
                                dynamic data = {
                                  "customer_id": customerId,
                                  "pickup_city_id": authCubit.pickUpCityId,
                                  "drop_city_id": "",
                                  "pickup_date": date,
                                  "pickup_time": time,
                                  "drop_date":
                                      "",
                                  "drop_time": "",
                                  "trip_type": firstWord,
                                  "trip_mode": "",
                                  "vehicle_id":
                                      provider.selectedVehicleId.toString(),
                                  "route_cities": "",
                                  "no_of_person":
                                      authCubit.noOfPassengerController.text,
                                  "package_id": SharePreference.packageId,
                                };
                                driverCubit.updateDateTime(date, time);

                                driverCubit.updateTripType('Local');
                                if (SharePreference.packageId!.isNotEmpty &&
                                    SharePreference.packageId != null) {
                                  try {
                                    final res = await providerValue
                                        .createBookingApi(context, data);
                                    if (res != null &&
                                        res['status'] == true &&
                                        res['message'] ==
                                            'Bookings Created Successfully') {
                                      context.push(
                                        RoutesConstant.FIND_DRIVER,
                                        extra: {
                                          'mapValue': data,
                                          'bookingId': res['data'],
                                          'toPlace': authCubit.localPickupController.text.trim(),'dropPlace':providerValue.selectedPackages.text.trim()
                                        },
                                      );
                                    } else {
                                      showErrorToast(
                                        context,
                                       res['message'],

                                      );
                                    }
                                  } catch (e) {
                                    showErrorToast(
                                context,
                                       e.toString(),
                                    );
                                  }
                                }
                              },
                              color: ColorsRes.buttonColor,
                              child:
                                  providerValue.isLoading
                                      ? const SizedBox(
                                        width: 24,
                                        height: 24,
                                        child: CircularProgressIndicator(
                                          color: Colors.white,
                                          strokeWidth: 3,
                                        ),
                                      )
                                      : Text(
                                        AppString.searchCab,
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
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildBody(
    BuildContext context, {
    String? icon,
    String? title,
    bool isBorder = false,
    bool isPickup = false,
    TextEditingController? controller,
    void Function(String)? onChanged,
  }) {
    return SizedBox(
      height: 50.h,
      child: CustomTextFormFieldWidget(
        onChanged: onChanged,
        controller: controller,
        maxLines: 1,
        maxLength: 50,
        validator: (value) {
          if (value == null || value.trim().isEmpty) {
            return '$title is required';
          }
          return null;
        },
        prefix: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: SizedBox(
            height: 7,
            width: 7,
            child:
                isPickup
                    ? Container(
                      decoration:
                          isBorder
                              ? BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: ColorsRes.secondaryIconColor,
                                ),
                              )
                              : const BoxDecoration(),
                      child: Padding(
                        padding: const EdgeInsets.all(2),
                        child: Container(
                          decoration: const BoxDecoration(
                            color: Color(0xFF009AC2),
                            shape: BoxShape.circle,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(5),
                            child: SvgPicture.asset(
                              icon.toString(),
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    )
                    : Container(
                      decoration:
                          isBorder
                              ? BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: ColorsRes.secondaryIconColor,
                                ),
                              )
                              : const BoxDecoration(),
                      child: Padding(
                        padding: const EdgeInsets.all(5),
                        child: SvgPicture.asset(
                          icon.toString(),
                          color: ColorsRes.secondaryIconColor,
                        ),
                      ),
                    ),
          ),
        ),
        suffix: const Icon(Icons.arrow_forward_ios, size: 16),
        hintText: title,
        hintStyleColor: Colors.black,
        keyBoardType: TextInputType.text,
        isEnabled: false,
      ),
    );
  }
}
