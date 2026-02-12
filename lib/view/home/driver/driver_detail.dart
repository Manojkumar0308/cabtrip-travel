import 'package:cached_network_image/cached_network_image.dart';
import 'package:customer/core/extensions/style_extension.dart';
import 'package:customer/core/general_widgets/custom_button_widget.dart';
import 'package:customer/core/general_widgets/show_snackbar.dart';
import 'package:customer/payment_token/bloc/cubit/payment_token_cubit.dart';
import 'package:customer/payment_token/bloc/states/payment_token-states.dart';
import 'package:customer/provider/data/global_data/global_user_data.dart';
import 'package:customer/utils/headings.dart';
import 'package:customer/view/home/driver/assign_vendor_states/assign_vendor_states.dart';
import 'package:customer/view/home/driver/assigned_vendor_cubit/assigned_vendor_cubit.dart';
import 'package:customer/view/home/driver/rating_stars_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

import '../../../core/const/svg/AppSVG.dart';
import '../../../core/general_widgets/custom_leading_appbar.dart';
import '../../../core/routes/routes_constant.dart';
import '../../../core/styles/colorsRes.dart';
import '../../../logic/driverCounter/driver_count_cubit.dart';
import '../../../utils/box_shadow.dart';
import '../../driver_list/cubit/driver_list_cubit.dart';
import '../widgets/network_image.dart';

class DriverDetailScreen extends StatefulWidget {
  const DriverDetailScreen({super.key, required this.bookingDetail});

  final Map<String, dynamic> bookingDetail;

  @override
  State<DriverDetailScreen> createState() => _DriverDetailScreenState();
}

class _DriverDetailScreenState extends State<DriverDetailScreen> {
  int _currentImageIndex = 0;
  List<String> vehicleImagesList = [];

  @override
  void initState() {
    super.initState();
    _prepareVehicleImages();
  }

  void _prepareVehicleImages() {
    vehicleImagesList.clear();

    // Add main vehicle image first
    final mainImage = widget.bookingDetail['vehicle_image'];
    if (mainImage != null && mainImage.toString().isNotEmpty) {
      vehicleImagesList.add(mainImage);
    }

    // Add vehicle images from the list
    final vehicleImages = widget.bookingDetail['vehicle_images'];
    if (vehicleImages != null && vehicleImages is List) {
      for (var imageMap in vehicleImages) {
        if (imageMap is Map) {
          // Add front image
          if (imageMap['vehicle_front'] != null &&
              imageMap['vehicle_front'].toString().isNotEmpty) {
            vehicleImagesList.add(imageMap['vehicle_front']);
          }
          // Add back image
          if (imageMap['vehicle_back'] != null &&
              imageMap['vehicle_back'].toString().isNotEmpty) {
            vehicleImagesList.add(imageMap['vehicle_back']);
          }
          // Add side image
          if (imageMap['vehicle_side'] != null &&
              imageMap['vehicle_side'].toString().isNotEmpty) {
            vehicleImagesList.add(imageMap['vehicle_side']);
          }
        }
      }
    }

    // If no images found, keep list empty (will show placeholder)
    if (vehicleImagesList.isEmpty) {
      print('⚠️ No vehicle images available');
    } else {
      print('✅ Total vehicle images: ${vehicleImagesList.length}');
    }
  }

  void _nextImage() {
    if (vehicleImagesList.isEmpty) return;

    if (_currentImageIndex < vehicleImagesList.length - 1) {
      setState(() {
        _currentImageIndex++;
      });
    }
  }

  void _previousImage() {
    if (vehicleImagesList.isEmpty) return;

    if (_currentImageIndex > 0) {
      setState(() {
        _currentImageIndex--;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final totalAmount = widget.bookingDetail['amount'] ?? 'N/A';
    final betId = widget.bookingDetail['bet_id'] ?? 'N/A';
final totalRatingCount = widget.bookingDetail ['total_rating_count'] ?? "0";
    final rating = widget.bookingDetail ['rating'] ?? "0.00";
    final customerID = widget.bookingDetail['customer_id'];
    final fuelType = widget.bookingDetail['fuel_type'] ?? 'N/A';
    final acType = widget.bookingDetail['acType'] ?? 'N/A';
    final seatSegment = widget.bookingDetail['seat_segment'] ?? 'N/A';
    final carrier = widget.bookingDetail['carrier'] ?? 'N/A';
    final vehicleModel = widget.bookingDetail['vehicle_model'] ?? 'N/A';
    final vehicleName = widget.bookingDetail['vehicle_type'] ?? 'N/A';
    final driverName = widget.bookingDetail['driver_name'] ?? 'N/A';
    final driverImage = widget.bookingDetail['driver_image'];
    final bookingId = widget.bookingDetail['booking_id'];

    print('🟢 Customer ID: $customerID');
    print('🟢 Booking ID: $bookingId');
    print('🟢 Amount: $totalAmount');
    print('🟢 Fuel Type: $fuelType');

    return Scaffold(
      appBar: CustomLeadingAppbar(
        screenName: 'Preferred Driver',
        centerTitle: true,
        backgroundColor: Colors.white,
        showActions: true,
        iconColor: Colors.black,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(0),
          child: Text(
            "${context.read<DriverContCubit>().tripType} • ${context.read<DriverContCubit>().pickupDate} • ${context.read<DriverContCubit>().pickupTime}",
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400),
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: SvgPicture.asset(AppSVG.notification, height: 22, width: 22),
          ),
        ],
      ),
      body: BlocConsumer<AssignedVendorCubit, AssignedVendorState>(
        builder: (context, state) {
          return ListView(
            children: [
              Stack(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 10,
                    ),
                    margin: EdgeInsets.only(top: 10, left: 10, right: 10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      color: Colors.white,
                      boxShadow: BoxShadows.defaultShadow,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: '₹ $totalAmount Book Now',
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                        Gap(10.h),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                CustomCachedNetworkImage(
                                  imageUrl: driverImage ??
                                      'https://images.unsplash.com/photo-1560250097-0b93528c311a?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTF8fHVzZXJ8ZW58MHx8MHx8fDA%3D',
                                  borderRadius: BorderRadius.circular(40),
                                  width: 70.h,
                                  height: 70.h,
                                  fit: BoxFit.cover,
                                ),
                                SizedBox(width: 10),
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    CustomText(
                                      text: driverName,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w400,
                                    ),
                                    Gap(5.h),
                                    RatingStars(rating: rating,),

                                    Gap(5.h),
                                    CustomText(
                                      text: vehicleName,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.end,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                CustomText(
                                  text: 'Just Now',
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                ),
                                Gap(5.h),
                                CustomText(
                                  text:
                                  '${vehicleModel.split(' ').first} • $acType • Cab $seatSegment • Seater',
                                  fontSize: 10,
                                  fontWeight: FontWeight.w400,
                                ),
                                Gap(5.h),
                                Row(
                                  children: [
                                    CustomText(
                                      text: '$fuelType',
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    SizedBox(width: 5),
                                    SvgPicture.asset(
                                      AppSVG.fuleType,
                                      color: Colors.black,
                                      fit: BoxFit.cover,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Gap(10.h),
              Container(
                padding: EdgeInsets.all(10),
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(13),
                  color: ColorsRes.appColor,
                ),
                child: Column(
                  children: [
                    // Vehicle Image Carousel
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        // Main Image
                        vehicleImagesList.isNotEmpty
                            ? CustomCachedNetworkImage(
                          imageUrl: vehicleImagesList[_currentImageIndex],
                          height: 150.h,
                          width: 230.h,
                          fit: BoxFit.cover,
                        )
                            : Image.asset(
                          'assets/car.png',
                          height: 150.h,
                          width: 230.h,
                          fit: BoxFit.cover,
                        ),

                        // Image Counter Indicator
                        // if (vehicleImagesList.length > 1)
                          // Positioned(
                          //   bottom: 10,
                          //   child: Container(
                          //     padding: EdgeInsets.symmetric(
                          //       horizontal: 12,
                          //       vertical: 6,
                          //     ),
                          //     decoration: BoxDecoration(
                          //       color: Colors.black54,
                          //       borderRadius: BorderRadius.circular(20),
                          //     ),
                          //     child: Text(
                          //       '${_currentImageIndex + 1} / ${vehicleImagesList.length}',
                          //       style: TextStyle(
                          //         color: Colors.white,
                          //         fontSize: 12,
                          //         fontWeight: FontWeight.w600,
                          //       ),
                          //     ),
                          //   ),
                          // ),
                      ],
                    ),

                    Gap(30.h),

                    // Arrow Navigation Buttons
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Previous Button
                        InkWell(
                          onTap: (vehicleImagesList.length > 1 && _currentImageIndex > 0)
                              ? _previousImage
                              : null,
                          child: arrowButtonWidget(
                            bgColor: (vehicleImagesList.length > 1 && _currentImageIndex > 0)
                                ? Colors.white
                                : Colors.white12,
                            IconColor: ColorsRes.appColor,
                            icon: Icons.arrow_back,
                          ),
                        ),
                        Gap(20.w),
                        // Next Button
                        InkWell(
                          onTap: (vehicleImagesList.length > 1 &&
                              _currentImageIndex < vehicleImagesList.length - 1)
                              ? _nextImage
                              : null,
                          child: arrowButtonWidget(
                            bgColor: (vehicleImagesList.length > 1 &&
                                _currentImageIndex < vehicleImagesList.length - 1)
                                ? Colors.white
                                : Colors.white12,
                            IconColor: ColorsRes.appColor,
                            icon: Icons.arrow_forward,
                          ),
                        ),
                      ],
                    ),

                    Gap(20.h),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: CustomText(
                        text: 'Checkout $driverName Details',
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                    Gap(20.h),
                    Row(
                      children: [
                        Container(
                          padding: EdgeInsets.all(5),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: CustomText(
                            text: rating,
                            fontWeight: FontWeight.w700,
                            fontSize: 18,
                            color: Color(0xFF02AC2C),
                          ),
                        ),
                        Gap(10.w),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomText(
                              text: '$totalRatingCount Rating',
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                            SizedBox(height: 2,),
                            CustomText(
                              text:
                              'Rated by riders for safe and comfortable trips',
                              fontSize: 11,
                              fontWeight: FontWeight.w400,
                              color: Colors.white,
                            ),
                          ],
                        ),
                      ],
                    ),
                    Gap(20.h),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          cabTypeWidget(
                            icon: AppSVG.acCab,
                            title: '$acType Cab',
                          ),
                          Gap(20.w),
                          cabTypeWidget(
                            icon: AppSVG.fourSeater,
                            title: '$seatSegment Seater',
                          ),
                          Gap(20.w),
                          cabTypeWidget(
                            icon: AppSVG.carrier,
                            title: '$carrier',
                          ),
                          Gap(20.w),
                          cabTypeWidget(
                            icon: AppSVG.fuleType,
                            title: '$fuelType',
                          ),
                        ],
                      ),
                    ),
                    Gap(30.h),
                    CustomButtonWidget(
                      color: ColorsRes.buttonColor,
                      onTap: state is! AssignedVendorLoadingState
                          ? () {
                        context
                            .read<AssignedVendorCubit>()
                            .getVendorAssigned(
                          GlobalUser.userData?.id ?? 'N/A',
                          bookingId,
                          betId,
                        );
                      }
                          : null,
                      child: state is AssignedVendorLoadingState
                          ? SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 3,
                        ),
                      )
                          : CustomText(
                        text: 'Book Now',
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
        listener: (BuildContext context, Object? state) {
          if (state is AssignedVendorErrorState) {
            final error = state.error;
            return showSnackBars(
              context: context,
              message: error,
              widget: Icon(Icons.error, size: 18, color: Colors.red),
            );
          }
          if (state is AssignedVendorLoadedState) {
            final result = state.assignedVendorModel;
            if (result.status == true) {
              context.pushReplacement(
                RoutesConstant.BOOKING_DETAIL,
                extra: {'bookingId': bookingId},
              );
            }
          }
        },
      ),
    );
  }

  Widget arrowButtonWidget({Color? bgColor, Color? IconColor, IconData? icon}) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: bgColor,
        boxShadow: BoxShadows.lightShadow,
      ),
      child: Icon(icon, color: IconColor, size: 35),
    );
  }

  Widget cabTypeWidget({String? icon, String? title}) {
    return Column(
      children: [
        Container(
          height: 50.h,
          width: 50.w,
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white,
            boxShadow: BoxShadows.lightShadow,
          ),
          child: SvgPicture.asset(
            icon.toString(),
            height: 30,
            width: 30,
            color: ColorsRes.appColor,
            fit: BoxFit.cover,
          ),
        ),
        SizedBox(height: 10.h),
        CustomText(
          text: title.toString(),
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: Colors.white,
        ),
      ],
    );
  }
}