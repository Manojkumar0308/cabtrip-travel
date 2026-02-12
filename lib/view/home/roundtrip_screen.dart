import 'package:customer/core/const/images/app_images.dart';
import 'package:customer/core/const/string/app_string.dart';
import 'package:customer/core/const/svg/AppSVG.dart';
import 'package:customer/core/extensions/style_extension.dart';
import 'package:customer/core/general_widgets/custom_button_widget.dart';
import 'package:customer/core/general_widgets/custom_text_form_field_widget.dart';
import 'package:customer/core/general_widgets/dialog_widget.dart';
import 'package:customer/core/general_widgets/show_custom_dialog.dart';
import 'package:customer/core/general_widgets/show_snackbar.dart';
import 'package:customer/core/general_widgets/vehicle_category.dart';
import 'package:customer/core/routes/routes_constant.dart';
import 'package:customer/core/styles/colorsRes.dart';
import 'package:customer/logic/authentication/auth_cubit.dart';
import 'package:customer/logic/base_state.dart';
import 'package:customer/provider/view_model/create_booking_view_model.dart';
import 'package:customer/view/home/widgets/components.dart';
import 'package:customer/view/home/widgets/custom_calendar_popup.dart';
import 'package:customer/view/home/widgets/multidestination_widget.dart';
import 'package:customer/view/home/widgets/network_image.dart';
import 'package:customer/view/home/widgets/passenger_count_dialog.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:provider/provider.dart';

import '../../core/share_preference.dart';
import '../../logic/calender_logic/date_time_pick.dart';
import '../../logic/driverCounter/driver_count_cubit.dart';
import '../../provider/data/global_data/global_user_data.dart';
import '../../provider/view_model/category_view_model.dart';
import '../../utils/headings.dart';
import '../profile/widgets/city_screen.dart';
import 'widgets/vehicle_category_selector.dart';

class RoundTripScreen extends StatefulWidget {
  const RoundTripScreen({super.key});

  @override
  State<RoundTripScreen> createState() => _RoundTripScreenState();
}

class _RoundTripScreenState extends State<RoundTripScreen>
    with TickerProviderStateMixin {
  static final _formKey = GlobalKey<FormState>();
  List<Destination> destinations = [];
  bool showIcon = false;
int count = 1;
  @override
  void initState() {

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider
          .of<CategoryViewModel>(context, listen: false)
          .categoryControllerRoundTrip
          .text = '';
    });
    final authCubit = context.read<AuthCubit>();
   authCubit.noOfPassengerController.text = count.toString();
    final dateTimeCubit = context.read<DateTimeCubit>();
    dateTimeCubit.resetDateTime();
    dateTimeCubit.emit(DateTimeState());
    Future.microtask(() {
      Provider.of<CategoryViewModel>(context, listen: false)
          .vehicleCategoryApi(context);
    });
    super.initState();
  }
Future<void> onRefresh()async{
  WidgetsBinding.instance.addPostFrameCallback((_) {
    Provider
        .of<CategoryViewModel>(context, listen: false)
        .categoryControllerRoundTrip
        .text = '';
  });
  final authCubit = context.read<AuthCubit>();
  authCubit.noOfPassengerController.text = count.toString();
  final dateTimeCubit = context.read<DateTimeCubit>();
  dateTimeCubit.resetDateTime();
  dateTimeCubit.emit(DateTimeState());
  Future.microtask(() {
    Provider.of<CategoryViewModel>(context, listen: false)
        .vehicleCategoryApi(context);
  });
}
  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(onRefresh: () async{await onRefresh(); },
      child: SafeArea(

        child: _buildBody(context)
      ),
    );
  }

  Widget _buildBody(BuildContext context) {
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
        return completeProfile(bloc);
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
        child: ListView(
          shrinkWrap: true,
          physics: BouncingScrollPhysics(),

          children: [
            Gap(10.h),
            InkWell(
              onTap: () {
                context.push(
                    RoutesConstant.CITY_SCREEN,
                    extra: {
                      'selectAddressType': 'pickupCity',
                    }
                ).then((value) {
                  bloc.pickupControllerOutstationRoundTrip.text =
                      SharePreference.getPickupCityName;
                  bloc.pickUpCityId = SharePreference.getPickupCityId;
                },);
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
                  controller: context
                      .read<AuthCubit>()
                      .pickupControllerOutstationRoundTrip,
                  maxLines: 1,
                  maxLength: 50,
                  prefix: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(

                      decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: ColorsRes
                              .secondaryIconColor)
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(2),
                        child: Container(
                          decoration: BoxDecoration(
                              color: Color(0xFF009AC2),
                              shape: BoxShape.circle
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

                  suffix: Icon(Icons.arrow_forward_ios, size: 16,),
                  hintText: 'Pickup City',
                  hintStyleColor: Colors.black,
                  keyBoardType: TextInputType.text,
                  isEnabled: false,
                ),
              ),
            ),
            Gap(10.h),
            Stack(
              children: [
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
                        bloc.dropControllerOutstationRoundTrip.text =
                            SharePreference.getDropCityName;
                        bloc.dropCityId = SharePreference.getDropCityId;


                        if (bloc.dropControllerOutstationRoundTrip.text
                            .isEmpty) {
                          setState(() {
                            showIcon = false;
                          });
                        } else {
                          setState(() {
                            showIcon = true;
                          });
                        }
                      });
                    },
                    child: CustomTextFormFieldWidget(
                      onChanged: (value) {
                        final isComplete = value.length == 50;
                        context.read<AuthCubit>().changeButtonState(isComplete);
                        if (isComplete) {
                          FocusScope.of(context).unfocus();
                        } else {

                        }
                      },
                      controller: context
                          .read<AuthCubit>()
                          .dropControllerOutstationRoundTrip,
                      maxLines: 1,
                      maxLength: 50,
                      isEnabled: false,
                      suffix: Visibility(
                          visible: !showIcon ? true : false,
                          child: Icon(Icons.arrow_forward_ios, size: 16,)),

                      prefix: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        child: Container(
                          height: 20,
                          width: 20,
                          decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                              border: Border.all(
                                  width: 1, color: ColorsRes.grey)
                          ),
                          child: Icon(Icons.location_on, size: 14,
                            color: Colors.black,),
                        ),
                      ),
                      hintText: 'Drop City',
                      hintStyleColor: Colors.black,
                      keyBoardType: TextInputType.text,
                    ),
                  ),
                ),
                if(showIcon)
                  Positioned(
                    right: 15,
                    top: 14.h,
                    child:
                    InkWell(
                      onTap: () {
                        setState(() {
                          destinations.add(
                              Destination(controller: TextEditingController()));
                        });
                      },
                      child: Icon(Icons.add_circle_outline, size: 24,
                          color: ColorsRes.appColor),
                    ),
                  ),
              ],
            ),

            Gap(10.h),
            if (destinations.isNotEmpty)
              Column(
                children: List.generate(destinations.length, (index) {
                  return _buildDestinationField(index);
                }),
              ),


            // MultiDestinationScreen(),
            //Gap(10.h),
            Consumer<CategoryViewModel>(builder: (context, provider, child) {
              return InkWell(
                onTap: () {
                  showModalBottomSheet(
                      useSafeArea: true,
                      barrierColor: Colors.black.withOpacity(0.4),
                      transitionAnimationController: AnimationController(
                        vsync: this,
                        duration: const Duration(milliseconds: 300),),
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
                                            horizontal: 12, vertical: 8),
                                        itemCount: data?.length ?? 0,
                                        itemBuilder: (context, index) {
                                          final category = data![index];
                                          return Padding(
                                            padding: const EdgeInsets.only(top:10.0),
                                            child: VehicleCategoryCard(
                                                categoryName:  category.category ?? '',
                                                imageUrl:category
                                                    .imagePath ?? '',

                                                seatingCapacity: category.seatingCapacity ?? 'N/A',
                                                onSelect: (){
                                                  final selectedCategory = category
                                                      .category ?? '';
                                                  // widget.targetController.text = selectedCategory;
                                                  provider
                                                      .categoryControllerRoundTrip
                                                      .text =
                                                      selectedCategory;
                                                  provider.setVehicleId(
                                                      category.id ??
                                                          "");
                                                  Navigator.pop(
                                                      context);
                                                }),
                                          );



                                        },
                                      ),
                                    ),
                                  ],
                                );
                            }
                        );
                      }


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
                    controller: provider.categoryControllerRoundTrip,
                    maxLines: 1,
                    maxLength: 50,
                    isEnabled: false,
                    suffix: Icon(Icons.arrow_forward_ios, size: 16,),
                    prefix: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12.0),
                      child: Image.asset(
                        AppImages.homeCar,
                        height: 1,
                        width: 1,
                      ),
                    ),


                    hintText: 'Vehicle',
                    hintStyleColor: Colors.black,
                    keyBoardType: TextInputType.text,
                  ),
                ),
              );
            },),
            Gap(10.h),
            BlocBuilder<DateTimeCubit, DateTimeState>(
                builder: (context, state) {
                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      GestureDetector(
                        onTap: () {
                          context.read<DateTimeCubit>().pickPickupDateTime(
                              context);

                        },
                        child: SizedBox(
                          height: 50.h,
                          child: CustomTextFormFieldWidget(
                            controller: TextEditingController(
                                text: state.pickupText),

                            maxLines: 1,
                            maxLength: 50,
                            isEnabled: false,
                            suffix: Icon(Icons.arrow_forward_ios, size: 16,),
                            prefix: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10.0),
                              child: Container(
                                height: 20,
                                width: 20,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 6.0),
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
                      ),
                      Gap(10.w),
                      GestureDetector(
                        onTap: () {
                          context.read<DateTimeCubit>().pickDropDate(context);
                        },
                        child: SizedBox(
                          height: 50.h,
                          child: CustomTextFormFieldWidget(
                            controller: TextEditingController(
                                text: state.dropText),
                            // context.read<AuthCubit>().dropDateTimeController,
                            maxLines: 1,
                            maxLength: 50,
                            isEnabled: false,
                            suffix: Icon(Icons.arrow_forward_ios, size: 16,),
                            prefix: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10.0),
                              child: Container(
                                height: 20,
                                width: 20,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 6.0),
                                  child: Image.asset(
                                    AppImages.dateTime,
                                    height: 10,
                                    width: 10,
                                  ),
                                ),
                              ),
                            ),
                            hintText: 'Drop Date',
                            hintStyleColor: Colors.black,
                            keyBoardType: TextInputType.text,
                          ),
                        ),
                      ),

                    ],
                  );
                }
            ),

            Gap(10.h),

            // Gap(10.h),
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
                      CustomText(text: bloc.noOfPassengerController.text,fontSize: 14,fontWeight: FontWeight.w500,),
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
            // GestureDetector(
            //   onTap: () {
            //     showModalBottomSheet(
            //       useSafeArea: true,
            //       shape: RoundedRectangleBorder(
            //         borderRadius: BorderRadius.circular(20),
            //       ),
            //       context: context,
            //       builder:
            //           (_) =>
            //           SafeArea(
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
            //   child: SizedBox(
            //     height: 50.h,
            //     child: CustomTextFormFieldWidget(
            //       onChanged: (value) {
            //         final isComplete = value.length == 50;
            //         context.read<AuthCubit>().changeButtonState(isComplete);
            //         if (isComplete) {
            //           FocusScope.of(context).unfocus();
            //         }
            //       },
            //       controller: context
            //           .read<AuthCubit>()
            //           .noOfPassengerController,
            //       maxLines: 1,
            //       maxLength: 50,
            //       suffix: Icon(Icons.arrow_forward_ios, size: 16,),
            //       prefix: Padding(
            //         padding: const EdgeInsets.symmetric(horizontal: 10.0),
            //         child: Container(
            //           height: 20,
            //           width: 20,
            //           child: Padding(
            //             padding: const EdgeInsets.symmetric(horizontal: 6.0),
            //             child: Image.asset(
            //               AppImages.passengers,
            //               height: 10,
            //               width: 10,
            //             ),
            //           ),
            //         ),
            //       ),
            //       hintText: AppString.firstName,
            //       hintStyleColor: Colors.grey,
            //       keyBoardType: TextInputType.text,
            //       isEnabled: false,
            //     ),
            //   ),
            // ),

            Gap(24.h),
            _buildVerifyIndividualButton(context),


          ],
        ),
      ),
    );
  }

  Widget _buildVerifyIndividualButton(BuildContext context) {
    return BlocBuilder<AuthCubit, BaseState>(
      builder: (context, state) {
        final authCubit = context.watch<AuthCubit>();
        final driverCubit = context.read<DriverContCubit>();
        final provider = Provider.of<CategoryViewModel>(context);
        return Consumer<CreateBookingViewModel>(
          builder: (context, providerValue, child) {
            return Padding(
              padding: const EdgeInsets.all(5.0),
              child: BlocBuilder<DateTimeCubit, DateTimeState>(
                  builder: (context, state) {
                    return CustomButtonWidget(
                      width: double.infinity,
                      onTap: () async {
                        //validation
                        final pickupCity =
                        authCubit.pickupControllerOutstationRoundTrip.text.trim();
                        final dropCity =
                        authCubit.dropControllerOutstationRoundTrip.text.trim();
                        final vehicle =
                        provider.categoryControllerRoundTrip.text.trim();
                        // final pickupDateTime = dateState.pickupText.trim();
                        // final dropDate = dateState.dropText.trim();
                        final passenger =
                        authCubit.noOfPassengerController.text.trim();

                        // ✅ Validation check
                        if (pickupCity.isEmpty  || pickupCity == 'Pickup City') {
                          showSnackBars(context: context, message: 'Please select Pickup City',  widget: const Icon(Icons.error, size: 18, color: Colors.red),);
                          return;
                        } else if (dropCity.isEmpty || dropCity == 'Drop City') {
                          showSnackBars(context:context,message:  'Please select Drop City',  widget: const Icon(Icons.error, size: 18, color: Colors.red),);
                          return;
                        } else if (vehicle.isEmpty) {
                          showSnackBars(context:context,message:  'Please select Vehicle Category',  widget: const Icon(Icons.error, size: 18, color: Colors.red),);
                          return;
                        }

                       else if (passenger.isEmpty || passenger == 'Passengers') {
                          showSnackBars(context:context,message: 'Please select number of Passengers',  widget: const Icon(Icons.error, size: 18, color: Colors.red),);
                          return;
                        }

                        String date = '';
                        String time = '';
                        String dropDate ='';
                        try {
                          final pickupdatetime = state.pickupText;

                          final parts = pickupdatetime.split(',');
                          String originalDate = parts[0].trim();
                          DateTime parsedDate = DateFormat('dd-MM-yyyy').parse(originalDate);
                          date = DateFormat('yyyy-MM-dd').format(parsedDate);
                          DateTime parsedDropDate = DateFormat('dd-MM-yyyy').parse( state.dropText);
                          dropDate = parsedDropDate.toString().split(' ')[0];
                          print(dropDate);
                           time = parts[1].trim();
                           if(dropDate.isEmpty){
                             showSnackBars(
                               context: context,
                               message: "Please select Drop Date field.",
                               widget: const Icon(Icons.error, size: 18, color: Colors.red),
                             );
                             return;
                           }
                        } catch (e) {
                          showSnackBars(
                            context: context,
                            message: "Please select Pickup Date/Time field.",
                            widget: const Icon(Icons.error, size: 18, color: Colors.red),
                          );
                          return;
                        }

                        final customerId = GlobalUser.userData?.id;


                        final dropCityId = authCubit.dropCityId;


                        final routeCities = [
                          if (dropCityId != null &&
                              dropCityId.isNotEmpty) dropCityId,
                          ...destinations
                              .where((d) =>
                          d.cityId != null && d.cityId!.isNotEmpty)
                              .map((d) => d.cityId!)
                        ].join(",");
                        dynamic data = {
                          "customer_id": customerId,
                          "pickup_city_id": authCubit.pickUpCityId,
                          "drop_city_id": dropCityId ,
                          "pickup_date": date,
                          "pickup_time": time,
                          "drop_date": dropDate,
                          "drop_time": "",
                          "trip_type": "outstation",
                          "trip_mode": "",
                          "vehicle_id": provider.selectedVehicleId.toString(),
                          "route_cities": routeCities,
                          "no_of_person": authCubit.noOfPassengerController.text
                              .toString(),
                          "package_id": ""
                        };

                        driverCubit.updateTripType('Round Trip');
                        SharePreference.setTripType = 'outstation';
                        driverCubit.updateDateTime(date, time);

                        try{
                          final res = await providerValue.createBookingApi(context, data);
                          if (res != null &&
                              res['status'] == true &&
                              res['message'] == 'Bookings Created Successfully'){
                            context.push(
                              RoutesConstant.FIND_DRIVER,
                              extra: {'mapValue': data,'bookingId':res['data'],'toPlace': authCubit.pickupControllerOutstationRoundTrip.text.trim(),'dropPlace':authCubit.dropControllerOutstationRoundTrip.text.trim()},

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
                        style: context.titleStyle.copyWith(color: Colors.black),
                      ),
                    );
                  }
              ),
            );
          },);
      },
    );
  }

  Widget _buildDestinationField(int index) {
    return Stack(
      children: [
        InkWell(
          onTap: () {
            context.push(
              RoutesConstant.CITY_SCREEN,
              extra: {'selectAddressType': 'dropCity'},
            ).then((value) {
              setState(() {
                destinations[index].controller.text =
                    SharePreference.getDropCityName;
                destinations[index].cityId = SharePreference.getDropCityId;
              });
            });
          },
          child: Padding(
            padding: const EdgeInsets.only(bottom: 20),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                border: Border.all(
                  color: ColorsRes.grey,
                  width: 1.5,
                ),
              ),
              child: Row(
                children: [
                  Image.asset(
                    'assets/images/destination.png',
                    height: 18,
                    width: 18,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      destinations[index].controller.text.isEmpty
                          ? "Destination"
                          : destinations[index].controller.text,
                      style: const TextStyle(fontSize: 16),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        /// Plus / Minus button
        Positioned(
          right: 15,
          top: 14.h,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [

              InkWell(
                onTap: () {
                  setState(() {
                    destinations.removeAt(index);
                    destinations[index].cityId = null;
                  });
                },
                child: Icon(Icons.remove_circle_outline, size: 24,
                    color: ColorsRes.buttonColor),
              ),
              const SizedBox(width: 8),
              if (index == destinations.length - 1)
                InkWell(
                  onTap: () {
                    setState(() {
                      destinations.add(
                          Destination(controller: TextEditingController()));
                    });
                  },
                  child: Icon(Icons.add_circle_outline, size: 24,
                      color: ColorsRes.buttonColor),
                ),
            ],
          ),
        ),
      ],
    );
  }


}
