import 'package:customer/core/extensions/style_extension.dart';
import 'package:customer/core/general_widgets/vehicle_category.dart';
import 'package:customer/core/styles/colorsRes.dart';
import 'package:customer/core/toast_helper.dart';
import 'package:customer/core/utils/reusable_method.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons/lucide_icons.dart';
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
import '../../../provider/view_model/category_view_model.dart';
import 'package:provider/provider.dart';

import '../../../provider/view_model/create_booking_view_model.dart';
import '../../../utils/headings.dart';
import '../widgets/custom_calendar_popup.dart';
import '../widgets/network_image.dart';
import '../widgets/passenger_count_dialog.dart';
import '../widgets/vehicle_category_selector.dart';

class AirportTransferWidgets extends StatefulWidget {
  const AirportTransferWidgets({super.key});

  @override
  State<AirportTransferWidgets> createState() => _AirportTransferWidgetsState();
}

class _AirportTransferWidgetsState extends State<AirportTransferWidgets>
    with TickerProviderStateMixin {
  String? tripType;
  String selected = '';
  int count = 1;
TextEditingController airportPickUpController = TextEditingController();
  TextEditingController airportDropController = TextEditingController();
  @override
  void initState() {
    final authCubit = context.read<AuthCubit>();
    authCubit.initialState();
    authCubit.noOfPassengerController.text = count.toString();
    tripType = SharePreference.tripType;
    airportPickUpController.clear();
    airportDropController.clear();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final bloc = context.read<AuthCubit>();
      bloc.initAirportOption(bloc.selectedAirportOption);
      final dateTimeCubit = context.read<DateTimeCubit>();
      dateTimeCubit.resetDateTime();
      dateTimeCubit.emit(DateTimeState());
      Future.microtask(() {
        Provider.of<CategoryViewModel>(
          context,
          listen: false,
        ).vehicleCategoryApi(context);
      });
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<AuthCubit>();
    final driverCountCubit = context.read<DriverContCubit>();
    final provider = Provider.of<CategoryViewModel>(context);
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          children: [
            BlocBuilder<AuthCubit, BaseState>(
              builder: (context, state) {
                if (SharePreference.tripType != 'airport' && SharePreference.tripType != 'Airport') {
                  return const SizedBox.shrink();
                }
                final bloc = context.read<AuthCubit>();
                final selected = bloc.selectedAirportOption;
                if (selected == AirportOption.pickup) {
                  print('Matched');
                  context.read<DriverContCubit>().selectTripMode('pickup');
                } else {
                  print('UnMatched');
                  context.read<DriverContCubit>().selectTripMode('drop');
                }
                print('selected option is ---> $selected');
                return Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () {

                          setState(() {
                            airportPickUpController.clear();
                            airportDropController.clear();
                            provider.categoryControllerAirport.clear();
                            bloc.pickupDateTimeController.clear();
                            bloc.noOfPassengerController.text ='1';
                            bloc.pickupController.clear();
                            bloc.dropController.clear();
                            bloc.updateAirportOption(AirportOption.pickup);
                            SharePreference.setTripMode = 'pickup';
                          });
                          context.read<DateTimeCubit>().emit(DateTimeState());
                        },
                        child: Container(
                          height: 55,
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          decoration: BoxDecoration(
                            color:
                                bloc.selectedAirportOption ==
                                        AirportOption.pickup
                                    ? ColorsRes
                                        .buttonColor // Active color
                                    : Colors.grey.shade200, // Disabled color
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color:
                                  bloc.selectedAirportOption ==
                                          AirportOption.pickup
                                      ? ColorsRes.buttonColor
                                      : Colors.grey.shade400,
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.flight_takeoff,
                                color:
                                    bloc.selectedAirportOption ==
                                            AirportOption.pickup
                                        ? Colors.white
                                        : Colors.grey.shade600,
                              ),
                              const SizedBox(width: 8),
                              Flexible(
                                child: Text(
                                  "Pickup from Airport",
                                  style: TextStyle(
                                    color:
                                        bloc.selectedAirportOption ==
                                                AirportOption.pickup
                                            ? Colors.white
                                            : Colors.grey.shade600,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: GestureDetector(
                        onTap: () {

                          setState(() {
                            airportPickUpController.clear();
                            airportDropController.clear();
                            bloc.pickupDateTimeController.clear();
                            bloc.pickupController.clear();
                            bloc.dropController.clear();
                            bloc.noOfPassengerController.text ='1';
                            provider.categoryControllerAirport.clear();
                            bloc.updateAirportOption(AirportOption.drop);
                            SharePreference.setTripMode = 'drop';
                          });
                          context.read<DateTimeCubit>().emit(DateTimeState());
                        },
                        child: Container(
                          height: 55,
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          decoration: BoxDecoration(
                            color:
                                bloc.selectedAirportOption == AirportOption.drop
                                    ? ColorsRes.buttonColor
                                    : Colors.grey.shade200,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color:
                                  bloc.selectedAirportOption ==
                                          AirportOption.drop
                                      ? ColorsRes.buttonColor
                                      : Colors.grey.shade400,
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.flight_land,
                                color:
                                    bloc.selectedAirportOption ==
                                            AirportOption.drop
                                        ? Colors.white
                                        : Colors.grey.shade600,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                "Drop to Airport",
                                style: TextStyle(
                                  color:
                                      bloc.selectedAirportOption ==
                                              AirportOption.drop
                                          ? Colors.white
                                          : Colors.grey.shade600,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),

            Gap(20.h),

            InkWell(
              onTap: () {
                SharePreference.setPickupCityName='';
                SharePreference.setDropCityName = '';
                if(bloc.pickupController.text == 'Search Airport'){
                  context
                      .push(
                    RoutesConstant.AIRPORTLIST,
                    extra: {'selectAddressType': 'pickup'},
                  )
                      .then((value) {
                    print('pickup city ${SharePreference.getPickupCityName}');
                    airportPickUpController.clear();
                    airportPickUpController.text =  SharePreference.getPickupCityName;
                    driverCountCubit.pickupCity = airportPickUpController.text.trim();
                    bloc.pickUpCityId = SharePreference.getAirportId;
                  });
                }else{
                  context
                      .push(
                    RoutesConstant.CITY_SCREEN,
                    extra: {'selectAddressType': 'pickupCity'},
                  )
                      .then((value) {
                    airportPickUpController.clear();
                    airportPickUpController.text =
                        SharePreference.getPickupCityName;
                    driverCountCubit.pickupCity = airportPickUpController.text.trim();
                    bloc.pickUpCityId = SharePreference.getAirportCityId;
                  });
                }

              },
              child: buildBody(
                onChanged: (value) {
                  final isComplete = value.length == 50;
                  context.read<AuthCubit>().changeButtonState(isComplete);
                  if (isComplete) {
                    FocusScope.of(context).unfocus();
                  }
                },
                controller: airportPickUpController,

                context,
                title: bloc.pickupController.text,

                icon: AppSVG.arrow_forward,
                isPickup: true,
                isBorder: true,
              ),
            ),

            Gap(10.h),
            InkWell(
              onTap: () {
                SharePreference.setPickupCityName='';
                SharePreference.setDropCityName = '';

                if(bloc.dropController.text == 'Enter the drop place'){
                  context
                      .push(
                    RoutesConstant.CITY_SCREEN,
                    extra: {'selectAddressType': 'pickupCity'},
                  )
                      .then((value) {
                    airportDropController.clear();
                    airportDropController .text =
                        SharePreference.getDropCityName;
                    driverCountCubit.dropCity =   airportDropController .text.trim() ;
                    bloc.dropCityId = SharePreference.getAirportCityId;
                  });
                }else{
                  context
                      .push(
                    RoutesConstant.AIRPORTLIST,
                    extra: {'selectAddressType': 'drop'},
                  )
                      .then((value) {
                    airportDropController.clear();
                    airportDropController .text = SharePreference.getDropCityName;
                    driverCountCubit.dropCity =   airportDropController .text.trim() ;
                    bloc.dropCityId = SharePreference.getAirportId;
                  });
                }

              },

              child: buildBody(
                onChanged: (value) {
                  final isComplete = value.length == 50;
                  context.read<AuthCubit>().changeButtonState(isComplete);
                  if (isComplete) {
                    FocusScope.of(context).unfocus();
                  }
                },
                controller: airportDropController,
                context,
                title: bloc.dropController.text,

                icon: AppSVG.location,
                isBorder: true,
              ),
            ),
            Gap(10.h),
            Consumer<CategoryViewModel>(
              builder: (context, value, child) {
                return InkWell(
                  onTap: () {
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
                                        padding: const EdgeInsets.only(top:10.0),
                                        child: VehicleCategoryCard(
                                          categoryName: category.category ?? '',
                                          imageUrl:category
                                              .imagePath ?? '',

                                            seatingCapacity: category.seatingCapacity ?? 'N/A',
                                          onSelect: (){
                                            final selectedCategory = category.category ?? '';
                                            // widget.targetController.text = selectedCategory;
                                            provider.categoryControllerAirport.text = selectedCategory;
                                            provider.setVehicleId(category.id ?? "");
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
                    controller: value.categoryControllerAirport,
                    context,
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
                    controller: TextEditingController(text: state.pickupText),
                    context,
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
                      ),SizedBox(width:10),
                      CustomText(text:   context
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
            Gap(20.h),
            Gap(20.h),
            BlocBuilder<AuthCubit, BaseState>(
              builder: (context, state) {
                final authCubit = context.read<AuthCubit>();
                final provider = Provider.of<CategoryViewModel>(context);
                final driverCubit = context.read<DriverContCubit>();
                final dateTimeCubit = context.read<DateTimeCubit>();
                return Consumer<CreateBookingViewModel>(
                  builder: (context, providerValue, child) {
                    final customerId = GlobalUser.userData?.id;
                    return BlocBuilder<DateTimeCubit, DateTimeState>(
                      builder: (context, state) {
                        return CustomButtonWidget(
                          width: double.infinity,
                          onTap: () async {

                            final pickup = airportPickUpController.text.trim();
                            final drop = airportDropController.text.trim();
                            final vehicle = provider.categoryControllerAirport.text.trim();
                            final passenger = bloc.noOfPassengerController.text.trim();
                            if(pickup.isEmpty){
                              showErrorToast(
                             context, "Please select airport pickup field",

                              );
                              return;
                            }
                            if(drop.isEmpty){
                              showErrorToast(
                                context,
                               "Please select airport drop field",

                              );
                              return;
                            }
                            if(vehicle.isEmpty){
                              showErrorToast(
                     context,
                           "Please select vehicle field",

                              );
                              return;
                            }
                            if(passenger.isEmpty || passenger == 'Passengers'){
                              showErrorToast(
                                context,
                              "Please select passenger field",

                              );
                              return;
                            }

                            String date='';
                            String time='';
                            try{
                              final pickupdatetime = state.pickupText;

                              final parts = pickupdatetime.split(',');
                              String originalDate = parts[0].trim();
                              DateTime parsedDate = DateFormat('dd-MM-yyyy').parse(originalDate);
                              date = DateFormat('yyyy-MM-dd').format(parsedDate);

                              time = parts[1].trim();
                            }catch(e){
                              showSnackBars(
                                context: context,
                                message: "Please select Date/Time field.",
                                widget: const Icon(
                                  Icons.error,
                                  size: 18,
                                  color: Colors.red,
                                ),
                              );
                              return;
                            }


                            final tripData = ReUsableMethod.createTripData(
                              customer_id: customerId.toString(),
                              pickup_city_id: authCubit.pickUpCityId,
                              drop_city_id: authCubit.dropCityId,
                              pickup_date: date,
                              pickup_time: time,
                              drop_date: "",
                              drop_time: "",
                              trip_type: "airport",
                              trip_mode: driverCubit.airportTripMode,
                              vehicle_id: provider.selectedVehicleId ?? "",
                              route_cities: "",
                              no_of_person:
                                  authCubit.noOfPassengerController.text,
                              package_id: "",
                            );

                            print('Trip data $tripData');
                            driverCubit.updateTripType('Airport');
                            SharePreference.setTripType = 'Airport';
                            driverCubit.updateDateTime(date, time);



                              final res = await providerValue.createBookingApi(
                                context,
                                tripData,
                              );
                              if (res != null && res['status'] == true) {
                                driverCubit.updateTripType('Airport');
                                driverCubit.updateDateTime(date, time);
                                context.push(RoutesConstant.FIND_DRIVER,  extra: {
                                  'mapValue': tripData,
                                  'bookingId': res['data'],
                                  'toPlace': airportPickUpController.text.trim(),'dropPlace':airportDropController.text.trim()
                                },);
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
        controller: controller,
        maxLines: 1,
        maxLength: 50,
        prefix: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: SizedBox(
            height: 7,
            width: 7,
            child:
                isPickup
                    ? Container(
                      decoration:
                          isBorder == true
                              ? BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: ColorsRes.secondaryIconColor,
                                ),
                              )
                              : BoxDecoration(),
                      child: Padding(
                        padding: const EdgeInsets.all(2),
                        child: Container(
                          decoration: BoxDecoration(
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
                          isBorder == true
                              ? BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: ColorsRes.secondaryIconColor,
                                ),
                              )
                              : BoxDecoration(),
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
