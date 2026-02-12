import 'package:customer/core/share_preference.dart';
import 'package:customer/core/styles/colorsRes.dart';
import 'package:customer/utils/box_shadow.dart';
import 'package:customer/utils/headings.dart';
import 'package:customer/view/driver_list/cubit/driver_list_cubit.dart';
import 'package:customer/view/driver_list/cubit/driver_list_state.dart';
import 'package:customer/view/home/driver/widgets.dart';
import 'package:customer/view/home/widgets/cancel_ride.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:shimmer/shimmer.dart';
import '../../../core/const/svg/AppSVG.dart';
import '../../../core/general_widgets/custom_leading_appbar.dart';
import '../../../core/routes/routes_constant.dart';
import '../../../logic/authentication/auth_cubit.dart';
import '../../../logic/base_state.dart';
import '../../../logic/driverCounter/driver_count_cubit.dart';
import '../../../provider/data/global_data/global_user_data.dart';
import '../../../provider/view_model/create_booking_view_model.dart';
import '../../bookings/booking/bloc/booking_detail_cubit.dart';
import '../widgets/network_image.dart';
import '../widgets/no_driver_found_popup.dart';
import 'driver_detail.dart';
import 'driver_loader.dart';
import'package:provider/provider.dart';

class DriverListScreen extends StatefulWidget {
  const DriverListScreen({super.key, required this.bookingId});

  final String bookingId;

  @override
  State<DriverListScreen> createState() => _DriverListScreenState();
}

class _DriverListScreenState extends State<DriverListScreen> {
  final ScrollController _scrollController = ScrollController();
  bool _showBottom = true;
  double _lastOffset = 0;
  String? trip;

  // String boookingId = 'N/A';

  @override
  void initState() {
    super.initState();
    init();

    _showBottom = true;
    _scrollController.addListener(_onScroll);
  }

  Future<void> init() async {
    final bookingId = widget.bookingId;
    print('driver List bookingId is $bookingId');
    context.read<BookingDetailCubit>().updateBookingId(bookingId);
    await context.read<DriverListCubit>().getDriverList(bookingId);
    // await context.read<DriverListCubit>().getDriverList("45");
  }

  void _onScroll() {
    double offset = _scrollController.offset;
    double maxScroll = _scrollController.position.maxScrollExtent;
    // if user scrolls **any direction**, hide when scrolling, show when stopped / reverse
    if (offset > _lastOffset && _showBottom) {
      // user scrolled downwards => hide bottom
      setState(() {
        _showBottom = false;
      });
    } else if (offset < _lastOffset && !_showBottom) {
      // user scrolled upward => show bottom
      setState(() {
        _showBottom = true;
      });
    }

    _lastOffset = offset;
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<CreateBookingViewModel>(context);
    return Scaffold(
      appBar: CustomLeadingAppbar(
        screenName: 'Your Preferred Driver',
        centerTitle: true,
        backgroundColor: Colors.white,
        showActions: true,
        iconColor: Colors.black,

        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(0),
          child: BlocBuilder<DriverListCubit, BaseState>(
            builder: (context, state) {
              if (state is DriverListLoadedState) {
                return Text(
                  "${context.read<DriverContCubit>().tripType} • ${context.read<DriverContCubit>().pickupDate} • ${context.read<DriverContCubit>().pickupTime}",
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400),
                );
              }

              return Text(
                "${context.read<DriverContCubit>().tripType} • ${context.read<DriverContCubit>().pickupDate} • ${context.read<DriverContCubit>().pickupTime}",
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400),
              );
            },
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: SvgPicture.asset(AppSVG.notification, height: 22, width: 22),
          ),
        ],
      ),

      body: RefreshIndicator(
        backgroundColor: ColorsRes.buttonColor,
        color: Colors.white,
        onRefresh: () => init(),
        child: SafeArea(
          child: BlocBuilder<DriverListCubit, BaseState>(
            builder: (context, state) {
              if (state is DriverListLoadingState) {
                return DriverLoader();
              }
              if (state is DriverListLoadedState) {
                final dataList = state.driverListData;
final vehicleImage = dataList.vehicleImages;
                if (dataList.data == null || dataList.data!.isEmpty) {

                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Image.asset('assets/images/question.png', height: 100),
                        SizedBox(height: 10),
                        CustomText(
                          text: 'No driver found for this booking',
                          color: Colors.grey,
                        ),
                      ],
                    ),
                  );
                }
                return Stack(
                  children: [
                    ListView.builder(
                      controller: _scrollController,

                      shrinkWrap: true,
                      itemCount: dataList.data?.length,
                      itemBuilder: (_, index) {
                        final driver = dataList.data![index];
                        return InkWell(
                          onTap: () async {
                            await  SharePreference.saveSelectedVendorData(
                                {});
                            final map = {

                              "customer_id": GlobalUser.userData?.id ?? 'N/A',
                              "bet_id":driver.betId,


                              "booking_id": driver.bookingId,
                              "amount": driver.totalFare.toString(),
                              "base_fare":driver.baseFare,
                              "gst_amount":driver.gstAmount,
                              "driver_name": driver.vendorName,
                              "vehicle_model": driver.vehicle,
                              "vehicle_type": driver.modelName,
                              "fuel_type": driver.fuelType,
                              "carrier": driver.carrier,
                              "seat_segment": driver.seatSegment,
                              "acType": driver.acType,
                              "vehicle_image": driver.image,
                              "driver_image": driver.vendorProfileImage,
                              "trip_type": driver.tripType,
                              "rating":driver.rating,
                              "total_rating_count":driver.totalRatingCount,
                              "vehicle_images": vehicleImage?.map((v) => {
                                "vehicle_front": v.vehicleFront,
                                "vehicle_back": v.vehicleBack,
                                "vehicle_side": v.vehicleSide,
                              }).toList() ?? [],
                            };

                          await  SharePreference.saveSelectedVendorData(map);
                            Navigator.push(
                              context,
                              PageRouteBuilder(
                                transitionDuration: const Duration(
                                  milliseconds: 500,
                                ),
                                pageBuilder:
                                    (context, animation, secondaryAnimation) =>
                                        DriverDetailScreen(bookingDetail: map),
                                transitionsBuilder: (
                                  context,
                                  animation,
                                  secondaryAnimation,
                                  child,
                                ) {
                                  // Slide from right
                                  const begin = Offset(1.0, 0.0);
                                  const end = Offset.zero;
                                  const curve = Curves.easeInOut;

                                  final tween = Tween(
                                    begin: begin,
                                    end: end,
                                  ).chain(CurveTween(curve: curve));
                                  final offsetAnimation = animation.drive(
                                    tween,
                                  );

                                  return SlideTransition(
                                    position: offsetAnimation,
                                    child: child,
                                  );
                                },
                              ),
                            );


                          },
                          child: Padding(
                            padding: const EdgeInsets.only(bottom: 15.0),
                            child: Stack(
                              children: [
                                Container(
                                  height: 170.h,
                                  margin: EdgeInsets.only(
                                    top: 10,
                                    left: 10,
                                    right: 10,
                                  ),
                                  decoration: BoxDecoration(
                                    color: ColorsRes.appColor,
                                    boxShadow: BoxShadows.lightShadow,
                                    borderRadius: BorderRadius.only(
                                      topRight: Radius.circular(13),
                                      topLeft: Radius.circular(13),
                                      bottomRight: Radius.circular(13),
                                    ),
                                  ),
                                  child: Column(
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 8,
                                          vertical: 5,
                                        ),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Row(
                                              children: [
                                                CustomCachedNetworkImage(
                                                  imageUrl:
                                                      driver
                                                          .vendorProfileImage ??
                                                      'https://images.unsplash.com/photo-1560250097-0b93528c311a?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTF8fHVzZXJ8ZW58MHx8MHx8fDA%3D',
                                                  borderRadius:
                                                      BorderRadius.circular(40),
                                                  width: 75.h,
                                                  height: 75.h,
                                                  fit: BoxFit.cover,
                                                ),
                                                SizedBox(width: 10),
                                                Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    CustomText(
                                                      text:
                                                          driver.vendorName ??
                                                          'XXXX',
                                                      fontSize: 12,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      color: Colors.white,
                                                    ),
                                                    Gap(5.h),
                                                    Row(
                                                      children: List.generate(
                                                        5,
                                                        (index) => Icon(
                                                          Icons.star,
                                                          color:
                                                              ColorsRes
                                                                  .activeRatingColor,
                                                          size: 10,
                                                        ),
                                                      ),
                                                    ),
                                                    Gap(5.h),
                                                    CustomText(
                                                      text:
                                                          driver.modelName ??
                                                          'N/A',
                                                      fontSize: 14,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      color: Colors.white,
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                            Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.end,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.end,
                                              children: [
                                                CustomText(
                                                  text: 'Just Now',
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w400,
                                                  color: Colors.white,
                                                ),
                                                Gap(5.h),
                                                CustomText(
                                                  text:
                                                      '${driver.vehicle?.split(' ').first} • ${driver.acType} • Cab ${driver.seatSegment} • Seater',
                                                  fontSize: 10,
                                                  fontWeight: FontWeight.w400,
                                                  color: Colors.white,
                                                ),

                                                Gap(5.h),
                                                Row(
                                                  children: [
                                                    CustomText(
                                                      text:
                                                          driver.fuelType ??
                                                          'XXXXX',
                                                      fontSize: 14,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      color: Colors.white,
                                                    ),
                                                    SizedBox(width: 5),
                                                    SvgPicture.asset(
                                                      AppSVG.fuleType,
                                                      fit: BoxFit.cover,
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
                                ),
                                Positioned(
                                  bottom: 0,
                                  right: 10,
                                  child:
                                      driver.image != null
                                          ? Padding(
                                            padding: const EdgeInsets.only(top:5.0,left: 5,right: 5,bottom: 10),
                                            child: CustomCachedNetworkImage(
                                              imageUrl:
                                                  driver.image ??
                                                  'https://images.unsplash.com/photo-1560250097-0b93528c311a?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTF8fHVzZXJ8ZW58MHx8MHx8fDA%3D',
                                              // borderRadius: BorderRadius.circular(
                                              //   40,
                                              // ),

                                              height: MediaQuery.of(context).size.height*0.11,
                                              width: MediaQuery.of(context).size.width*0.45,
                                              fit: BoxFit.cover,
                                            ),
                                          )
                                          : Image.asset(
                                            'assets/car.png',
                                            height: 120.h,
                                            fit: BoxFit.cover,
                                          ),
                                ),
                                Positioned(
                                  bottom: 0,
                                  left: 0,
                                  child: Container(
                                    height: 80.h,
                                    width: 155.w,
                                    padding: EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.only(
                                        topRight: Radius.circular(60),
                                        bottomRight: Radius.circular(60),
                                      ),
                                    ),
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            CustomText(
                                              text: 'Trip Expense',
                                              fontSize: 10,
                                              fontWeight: FontWeight.w400,
                                            ),
                                            Gap(5.h),
                                            CustomText(
                                              text: driver.baseFare.toString(),
                                              fontSize: 15,
                                              fontWeight: FontWeight.w700,
                                            ),
                                            Gap(5.h),
                                            CustomText(
                                              text:
                                                  '+₹${driver.gstAmount} (Taxes & Charges)',
                                              fontSize: 8,
                                              fontWeight: FontWeight.w300,
                                            ),
                                          ],
                                        ),
                                        Expanded(child: SvgPicture.asset(AppSVG.driverArrow)),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                    // Align(
                    //   alignment: Alignment.bottomCenter,
                    //   // left: 0,
                    //   // right: 0,
                    //   // bottom: 0,
                    //   child:
                    //       _showBottom
                    //           ? AnimatedSlide(
                    //             duration: Duration(milliseconds: 300),
                    //             offset:
                    //                 _showBottom ? Offset(0, 0) : Offset(0, 1),
                    //             curve: Curves.easeInOut,
                    //             child: SafeArea(
                    //               bottom: true,
                    //               child: Container(
                    //                 color: Colors.white,
                    //                 child: Padding(
                    //                   padding: const EdgeInsets.all(12.0),
                    //                   child: TripInfoCard(
                    //                     fromCity:
                    //                         context
                    //                             .read<DriverContCubit>()
                    //                             .pickupCity,
                    //                     toCity:
                    //                         context
                    //                             .read<DriverContCubit>()
                    //                             .dropCity,
                    //                     onCancel: () {
                    //                       final bookingId = context.read<DriverListCubit>().bookingId;
                    //                       print('bookingId on Cancel Ride is ');
                    //                       showCancelRideDialog(context,viewModel.bookingId.toString());
                    //                     },
                    //                   ),
                    //                 ),
                    //               ),
                    //             ),
                    //           )
                    //           : SizedBox(height: 20),
                    // ),
                  ],
                );
              }
              return SizedBox();
            },
          ),
        ),
      ),
    );
  }
}
