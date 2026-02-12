import 'package:customer/core/const/images/app_images.dart';
import 'package:customer/core/const/string/app_string.dart';
import 'package:customer/core/const/svg/AppSVG.dart';
import 'package:customer/core/extensions/style_extension.dart';
import 'package:customer/core/general_widgets/custom_button_widget.dart';
import 'package:customer/core/general_widgets/custom_text_form_field_widget.dart';
import 'package:customer/core/general_widgets/dialog_widget.dart';
import 'package:customer/core/general_widgets/show_custom_dialog.dart';
import 'package:customer/core/general_widgets/vehicle_category.dart';
import 'package:customer/core/routes/routes_constant.dart';
import 'package:customer/core/styles/colorsRes.dart';
import 'package:customer/logic/authentication/auth_cubit.dart';
import 'package:customer/logic/base_state.dart';
import 'package:customer/provider/view_model/category_view_model.dart';
import 'package:customer/provider/view_model/create_booking_view_model.dart';
import 'package:customer/view/home/widgets/custom_calendar_popup.dart';
import 'package:customer/view/home/widgets/passenger_count_dialog.dart';
import 'package:customer/view/home/widgets/vehicle_category_selector.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../core/general_widgets/show_snackbar.dart';
import '../../../core/share_preference.dart';
import 'package:provider/provider.dart';
import 'package:redacted/redacted.dart';
import '../../../core/toast_helper.dart';
import '../../../logic/calender_logic/date_time_pick.dart';
import '../../../logic/driverCounter/driver_count_cubit.dart';
import '../../../logic/radio_cubit.dart';
import '../../../provider/data/global_data/global_user_data.dart';
import '../../../utils/headings.dart';
import '../../driver_list/cubit/driver_list_cubit.dart';
import '../roundtrip_screen.dart';
import 'network_image.dart';

class OutstationScreen extends StatefulWidget {
  String? tripType;

  OutstationScreen({super.key, this.tripType});

  @override
  State<OutstationScreen> createState() => _OutstationScreenState();
}

class _OutstationScreenState extends State<OutstationScreen>
    with TickerProviderStateMixin {
  static final _formKey = GlobalKey<FormState>();
int count = 1;
  @override
  void initState() {
    final authCubit = context.read<AuthCubit>();
    authCubit.initialState();
    final dateTimeCubit = context.read<DateTimeCubit>();
    dateTimeCubit.emit(DateTimeState());
    dateTimeCubit.resetDateTime();
    Future.microtask(() {
      Provider.of<CategoryViewModel>(
        context,
        listen: false,
      ).vehicleCategoryApi(context);
    });
    context
        .read<AuthCubit>()
        .noOfPassengerControllerOutStationOneway.text=count.toString();
    final provider = Provider.of<CategoryViewModel>(context,listen: false);
    provider.categoryControllerOutstationOneway.text= '';
    super.initState();
  }



  @override
  Widget build(BuildContext context) {
    return _buildBody(context);
  }

  Widget _buildBody(BuildContext context) {
    // final provider = Provider.of<CategoryViewModel>(context);
    final bloc = context.read<AuthCubit>();
    return BlocConsumer<AuthCubit, BaseState>(
      listener: (context, state) async {
        if (state is ErrorState) {
          showCustomDialog(
            context,
            cancellable: true,
            child: CustomInfoWidget(
              title: 'OOPS!',
              contentText: state.message,
              buttonVisibility: false,
              iconVisibility: true,
              icon: Icons.clear,
              iconContainerColor: context.appColor.redColor,
              withoutButtonFunction: () {},
            ),
          );
          return;
        }
        if (state is RouteState) {
          showCustomDialog(
            context,
            cancellable: true,
            child: CustomInfoWidget(
              title: 'congratulations',
              contentText: 'yourAccountHasBeenCreated',
              buttonVisibility: false,
              iconVisibility: false,
              isImage: true,
              progressbarVisible: true,
              // imagePath: AppImages.congratsPng,
              iconContainerColor: context.appColor.successColor,
              withoutButtonFunction: () {
                context.clearAndPush(routePath: RoutesConstant.BOTTOM_NAV, extra: {});
              },
            ),
          );
        }
      },
      builder: (context, state) {
        return LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    BlocBuilder<RadioCubit, BaseState>(
                      builder: (context, state) {
                        final cubit = context.read<RadioCubit>();
                        return cubit.selectedTripType == 'One way'
                            ? completeProfile(context.read<AuthCubit>())
                            : RoundTripScreen();
                      },
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Form completeProfile(AuthCubit bloc) {
    return Form(
      key: _formKey,
      child: Padding(
        padding: const EdgeInsets.only(
          left: 16.0,
          right: 16.0,
          top: 0,
          bottom: 16.0,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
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
                      bloc.pickupControllerOutstationOneway.text =
                          SharePreference.getPickupCityName;
                      bloc.pickUpCityId = SharePreference.getPickupCityId;
                    });
              },
              child: SizedBox(
                height: 50.h,
                child: CustomTextFormFieldWidget(
                  onChanged: (value) {
                    final isComplete = value.length == 50;
                    context.read<AuthCubit>().changeButtonState(isComplete);
                    if (isComplete) {
                      FocusScope.of(context).unfocus();
                    }
                  },
                  controller:
                      context
                          .read<AuthCubit>()
                          .pickupControllerOutstationOneway,
                  maxLines: 1,
                  maxLength: 50,
                  prefix: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: ColorsRes.secondaryIconColor),
                      ),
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
                              AppSVG.arrow_forward,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                  suffix: Icon(Icons.arrow_forward_ios, size: 16),
                  hintText: 'Pickup City',
                  hintStyleColor: Colors.black,
                  keyBoardType: TextInputType.text,
                  isEnabled: false,
                ),
              ),
            ),
            Gap(10.h),
            SizedBox(
              height: 50.h,
              child: InkWell(
                onTap: () {
                  context
                      .push(
                        RoutesConstant.CITY_SCREEN,
                        extra: {'selectAddressType': 'dropCity'},
                      )
                      .then((value) {
                        bloc.dropControllerOutstationOneway.text =
                            SharePreference.getDropCityName;
                        bloc.dropCityId = SharePreference.getDropCityId;
                      });
                },
                child: CustomTextFormFieldWidget(
                  onChanged: (value) {
                    final isComplete = value.length == 50;
                    context.read<AuthCubit>().changeButtonState(isComplete);
                    if (isComplete) {
                      FocusScope.of(context).unfocus();
                    }
                  },
                  controller:
                      context.read<AuthCubit>().dropControllerOutstationOneway,
                  maxLines: 1,
                  maxLength: 50,
                  isEnabled: false,
                  suffix: Icon(Icons.arrow_forward_ios, size: 16),
                  prefix: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10.0),
                    child: Container(
                      height: 20,
                      width: 20,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        border: Border.all(width: 1, color: ColorsRes.grey),
                      ),
                      child: Icon(
                        Icons.location_on,
                        size: 14,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  hintText: 'Drop City',
                  hintStyleColor: Colors.black,
                  keyBoardType: TextInputType.text,
                ),
              ),
            ),
            Gap(10.h),

            Consumer<CategoryViewModel>(
              builder: (context, provider, child) {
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
                            return
                              Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(height: 12),
                                Center(
                                  child: CustomText(
                                    text: 'Select Vehicle Category',

                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black87,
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
                                        child:
                                            VehicleCategoryCard(categoryName:  category
                                                .category ??
                                                '', imageUrl:  category
                                                .imagePath ??
                                                '',  seatingCapacity: category.seatingCapacity ?? 'N/A', onSelect: (){
                                              final selectedCategory =
                                                  category
                                                      .category ??
                                                      '';
                                              provider
                                                  .categoryControllerOutstationOneway
                                                  .text =
                                                  selectedCategory;
                                              provider
                                                  .setVehicleId(
                                                category.id ??
                                                    "",
                                              );
                                              Navigator.pop(
                                                context,
                                              );
                                            }),

                                      );
                                    },
                                  ),
                                ),
                                const SizedBox(height: 50),
                              ],
                            );
                          },
                        );
                      },
                    );
                  },
                  child: SizedBox(
                    height: 50.h,
                    child: CustomTextFormFieldWidget(
                      onChanged: (value) {
                        final isComplete = value.length == 50;
                        context.read<AuthCubit>().changeButtonState(isComplete);
                        if (isComplete) {
                          FocusScope.of(context).unfocus();
                        }
                      },
                      controller: provider.categoryControllerOutstationOneway,
                      maxLines: 1,
                      maxLength: 50,
                      isEnabled: false,
                      suffix: Icon(Icons.arrow_forward_ios, size: 16),
                      prefix: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        child: Container(
                          height: 20,
                          width: 20,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 5.0,
                            ),
                            child: Image.asset(
                              AppImages.homeCar,
                              height: 10,
                              width: 10,
                            ),
                          ),
                        ),
                      ),
                      hintText: 'Vehicle',
                      hintStyleColor: Colors.black,
                      keyBoardType: TextInputType.text,
                    ),
                  ),
                );
              },
            ),
            Gap(10.h),
            //no.of passenger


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
                  //     context
                  //         .read<AuthCubit>()
                  //         .noOfPassengerControllerOutStationOneway,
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
                                context.read<AuthCubit>().noOfPassengerControllerOutStationOneway.text = count.toString();

                            });
                            print('value of count $count');
                          },
                          child: Icon(Icons.add_circle_outline, size: 30,
                              color: ColorsRes.appColorBlue),
                        ), SizedBox(width:10),
                        CustomText(text: bloc.noOfPassengerControllerOutStationOneway.text,fontSize: 14,fontWeight: FontWeight.w500,),
                        SizedBox(width:10),
                        GestureDetector(
                            onTap: (){
                              setState(() {
                                if (count == 1) {

                                  context.read<AuthCubit>().noOfPassengerControllerOutStationOneway.text = count.toString();
                                } else {
                                  count--;
                                  context.read<AuthCubit>().noOfPassengerControllerOutStationOneway.text = count.toString();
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


            Gap(10.h),
            BlocBuilder<DateTimeCubit, DateTimeState>(
              builder: (context, state) {
                return GestureDetector(
                  onTap: () {

                    context.read<DateTimeCubit>().pickPickupDateTime(context);
                  },
                  child: SizedBox(
                    height: 50.h,
                    child: CustomTextFormFieldWidget(
                      controller: TextEditingController(text: state.pickupText),

                      maxLines: 1,
                      maxLength: 50,
                      isEnabled: false,
                      suffix: Icon(Icons.arrow_forward_ios, size: 16),
                      prefix: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        child: Container(
                          height: 20,
                          width: 20,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6.0,
                            ),
                            child: Image.asset(
                              AppImages.dateTime,
                              height: 10,
                              width: 10,
                            ),
                          ),
                        ),
                      ),
                      hintText: 'Pickup Date & Time',
                      hintStyleColor: Colors.black,
                      keyBoardType: TextInputType.text,
                    ),
                  ),
                );
              },
            ),



            Gap(20.h),
            _buildVerifyIndividualButton(context, tripType: widget.tripType),
            Gap(14.h),
          ],
        ),
      ),
    );
  }

  Widget _buildVerifyIndividualButton(
    BuildContext context, {
    String? tripType,
  }) {
    return Consumer<CreateBookingViewModel>(
      builder: (context, provider, child) {
        return BlocBuilder<AuthCubit, BaseState>(
          builder: (context, state) {
            final authCubit = context.read<AuthCubit>();
            final driverCubit = context.read<DriverContCubit>();
            final categoryProvider = context.read<CategoryViewModel>();
            final dateTimeCubit = context.read<DateTimeCubit>();
            final driverListCubit = context.read<DriverListCubit>();
            return Padding(
              padding: const EdgeInsets.all(5.0),
              child: BlocBuilder<DateTimeCubit, DateTimeState>(
                builder: (context, state) {
                  return CustomButtonWidget(
                    width: double.infinity,
                    onTap: () async {
                      //form validation
                      final pickupCity = authCubit.pickupControllerOutstationOneway.text.trim();
                      final dropCity = authCubit.dropControllerOutstationOneway.text.trim();
                      final vehicle = categoryProvider.categoryControllerOutstationOneway.text.trim();
                      final passengerCount = authCubit.noOfPassengerControllerOutStationOneway.text.trim();
                      final pickupDateTime = dateTimeCubit.state.pickupText.trim();
                      if (pickupCity.isEmpty || pickupCity == 'Pickup City') {
                        showErrorToast(
                          context,
                           "Please select Pickup City field",

                        );
                        return;
                      }

                      if (dropCity.isEmpty || dropCity == 'Drop City') {
                        showErrorToast(
                           context,
                           "Please select Drop City field",

                        );
                        return;
                      }

                      if (vehicle.isEmpty) {
                        showErrorToast(
                         context,
                          "Please select Vehicle Category field",

                        );
                        return;
                      }

                      if (passengerCount.isEmpty || passengerCount == 'Passengers') {
                        showErrorToast(
                 context,
                        "Please select number of passengers field",

                        );
                        return;
                      }

                      if (pickupDateTime.isEmpty || pickupDateTime == 'Pickup Date/Time') {
                        showErrorToast(
                  context,
                          "Please select Pickup Date & Time field",

                        );
                        return;
                      }

                      // ✅ Safe parsing after validation
                      String date = '';
                      String time = '';
                      try {
                        final parts = pickupDateTime.split(',');
                        String originalDate = parts[0].trim();
                        DateTime parsedDate = DateFormat('dd-MM-yyyy').parse(originalDate);
                        date = DateFormat('yyyy-MM-dd').format(parsedDate);
                        // date = parts[0].trim();
                        time = parts.length > 1 ? parts[1].trim() : '';
                      } catch (e) {
                        showErrorToast(
                          context,
                       "Please select Date/Time field.",

                        );
                        return;
                      }
                      final customerId = GlobalUser.userData?.id;

                      dynamic data = {
                        "customer_id": customerId,

                        "pickup_city_id": authCubit.pickUpCityId.toString(),
                        "drop_city_id": authCubit.dropCityId.toString(),
                        "pickup_date": date,

                        "pickup_time": time,

                        "trip_type": "oneway",
                        "trip_mode": "",
                        "vehicle_id":
                            categoryProvider.selectedVehicleId.toString(),
                        "route_cities": "",
                        "no_of_person":
                            authCubit
                                .noOfPassengerControllerOutStationOneway
                                .text,
                        "package_id": "",

                      };
                      driverCubit.updateTripType('One way');
                      SharePreference.setTripType = 'One way';
                      driverCubit.updateDateTime(date, time);
                      try{
                        final res = await provider.createBookingApi(context, data);
                        if (res != null &&
                            res['status'] == true &&
                            res['message'] == 'Bookings Created Successfully'){
                          context.push(
                            RoutesConstant.FIND_DRIVER,
                            extra: {'mapValue': data,'bookingId':res['data'],'toPlace':authCubit.pickupControllerOutstationOneway.text.trim(),'dropPlace':authCubit.dropControllerOutstationOneway.text.trim()},

                          );
                        }else{
                          showSnackBars(context: context, message:  res['message'],widget: Icon(Icons.error,size: 18,color: Colors.red,));
                        }
                      }catch(e){
                        showSnackBars(context: context, message: e.toString());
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
                              AppString.searchCab,
                              style: context.titleStyle.copyWith(
                                color: Colors.black,
                              ),
                            ),
                  );
                },
              ),
            );
          },
        );
      },
    );
  }
}
