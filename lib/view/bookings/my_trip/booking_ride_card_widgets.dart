import 'package:cached_network_image/cached_network_image.dart';
import 'package:customer/core/styles/colorsRes.dart';
import 'package:customer/logic/cancel_ride/cancel_ride_cubit.dart';
import 'package:customer/utils/headings.dart';
import 'package:customer/view/home/widgets/network_image.dart';
import 'package:customer/view/rating/view/submit_rating.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../../core/routes/routes_constant.dart';
import '../../home/widgets/cancel_ride.dart';
import '../../rating/bloc/rating_cubit.dart';
import '../../rating/bloc/rating_states.dart';

enum TripTabType { newTrip, ongoing, completed, cancelled }

class BookedRideCard extends StatelessWidget {
  final String bookingId;
  final String bookingCode;
  final TripTabType tabType;
  final String imageUrl;
  final String pickupDate;
  final String fromCity;
  final String toCity;
  final String tripType;
  final String buttonName;
  final String btn2;
  final String vehicleType;
  final VoidCallback cancelTrip;
  final VoidCallback call;
  String? routes = '';
  final String distance;
  final String rating;
  String? price = '';
  bool? isShowButton = true;
  bool? isShowBtn2 = true;
  bool? isShowViewButton = true;
  bool? isRateUs = true;
  bool? isCall = true;
  bool? isRoute = true;
  bool? isCompleted = false;
  bool isRated;
  bool? isOngoing = true;


  final void Function()? onPressed;

  BookedRideCard({
    super.key,
    required this.bookingCode,
    required this.pickupDate,
    required this.fromCity,
    required this.toCity,
    required this.tripType,
    required this.price,
    required this.onPressed,
    required this.buttonName,
    this.isShowButton,
    this.isShowViewButton,
    this.isRateUs,
    this.isCall,
    this.routes,
    this.isRoute,
    this.isCompleted,
    this.isRated = false,
    this.isOngoing,
    required this.btn2,
    required this.distance,
    required this.tabType,
    required this.imageUrl, required this.vehicleType, required this.cancelTrip, required this.call,required this.rating, required this.bookingId
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      child: Container(
        margin: EdgeInsets.only(left: 10, right: 10, top: 10),
        decoration: BoxDecoration(
          color: ColorsRes.appColor,
          borderRadius: BorderRadius.circular(13),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              decoration: BoxDecoration(
                color: ColorsRes.appColor,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(12),
                  topRight: Radius.circular(12),
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// Car Image
                  Container(
                    // padding: EdgeInsets.symmetric(horizontal: 10, vertical: 0),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        topRight: Radius.circular(50),
                        bottomRight: Radius.circular(50),
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.only(
                              topRight: Radius.circular(10),
                              bottomRight: Radius.circular(10),
                            ),
                            color: ColorsRes.buttonColor,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              vertical: 4.0,
                              horizontal: 12.0,
                            ),
                            child: Center(
                              child: CustomText(
                                text: vehicleType,
                                color: Colors.black,
                                fontSize: 10,
                                fontWeight: FontWeight.w500,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ),
                        ),

                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 15.0),
                          child: CachedNetworkImage(
                            height: 60,
                            width: 120,
                            errorWidget:
                                (context, url, error) => Image.asset(
                                  "assets/car1.png",
                                  height: 60,
                                  width: 120,
                                  fit: BoxFit.contain,
                                ),
                            placeholder: (context,url)=>Center(child: CupertinoActivityIndicator(),),
                            imageUrl: imageUrl,
                          ),
                        ),

                        // SizedBox(height: 10),
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.only(
                              topRight: Radius.circular(10),
                            ),
                            color: ColorsRes.appColor,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              vertical: 4.0,
                              horizontal: 12.0,
                            ),
                            child: Row(
                              children: [
                                CustomText(
                                  text:rating,
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w500,
                                ),
                                Icon(
                                  Icons.star,
                                  color: ColorsRes.buttonColor,
                                  size: 10,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  Gap(10.h),

                  /// Vehicle Info
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            text: "Booking Id : $bookingCode",
                            fontWeight: FontWeight.w600,
                            fontSize: 12,
                            color: Colors.white,
                          ),
                          Gap(5.h),
                          CustomText(
                            text: "Trip type : $tripType",
                            fontWeight: FontWeight.w600,
                            fontSize: 12,
                            color: Colors.white,
                            overflow: TextOverflow.ellipsis,
                          ),
                          Gap(5.h),

                              Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Icon(Icons.calendar_month,color: Colors.white,size: 14,),
                                  CustomText(
                                    text: '  $pickupDate',
                                    fontWeight: FontWeight.w600,
                                    fontSize: 12,
                                    color: Colors.white,
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 2,
                                  ),
                                ],
                              ),

                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            /// Blue Ride Details Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 5),
                  Divider(color: Color(0xFF51CFFF5E)),

                  _buildRow("Pickup From ", fromCity),
                  _buildRow("Drop to ", toCity),
                  if (isRoute == true) _buildRow("Route ", routes ?? 'N/A'),
                  const SizedBox(height: 12),

                  /// Price
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      CustomText(
                        text: "₹ ${price?.split(".")[0]}",
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                      Gap(5.w),
                      CustomText(
                        text: "(All Inclusive)",
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                      Spacer(),

                      CustomText(
                        text: "Kms: $distance",
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  if (isShowButton == true)
                    if (isShowButton == true)
                      Row(
                        children: [
                          if (tabType == TripTabType.newTrip) ...[

                            Expanded(
                              child: InkWell(
                                onTap:cancelTrip,
                                child: _buildButton(buttonName),
                              ),
                            ),
                          ] else if (tabType == TripTabType.ongoing) ...[
                            // ONGOING TAB → Show Cancel + Call
                            Expanded(
                              child: InkWell(
                                onTap: call,
                                child: _buildButton(
                                  'Call',
                                  color: Colors.grey.shade300,
                                ),
                              ),
                            ),
                            SizedBox(width: 10),
                            Expanded(
                              child: InkWell(
                                onTap: cancelTrip,
                                child: _buildButton('Cancel Trip'),
                              ),
                            ),
                          ] else if (tabType == TripTabType.completed) ...[
                            // COMPLETED TAB → Show Invoice + Rate/ Rated
                            BlocBuilder<RatingCubit, RatingState>(
                              builder: (context,state) {
                                return Expanded(
                                  child: InkWell(
                                    onTap: () {
                                      // Rate or View rating logic
                                      if (isRated) {
                                        showDialog(
                                          context: context,
                                          builder: (_) => AlertDialog(
                                            shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(20),
                                            ),
                                            backgroundColor: Colors.white,
                                            contentPadding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
                                            content: Column(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Icon(
                                                  Icons.info,
                                                  color: Colors.blue,
                                                  size: 40,
                                                ),
                                                const SizedBox(height: 15),
                                                CustomText(
                                                  text: 'You have already rated this booking',
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w600,
                                                  textAlign: TextAlign.center,
                                                ),
                                                const SizedBox(height: 20),
                                                ElevatedButton(
                                                  style: ElevatedButton.styleFrom(
                                                    elevation: 0,
                                                    backgroundColor: Colors.blue,
                                                    shape: RoundedRectangleBorder(
                                                      borderRadius: BorderRadius.circular(12),
                                                    ),
                                                    padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                                                  ),
                                                  onPressed: () {
                                                    Navigator.pop(context);
                                                  },
                                                  child: Text(
                                                    "OK",
                                                    style: TextStyle(
                                                      fontSize: 14,
                                                      color: Colors.white,
                                                      fontWeight: FontWeight.w600,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        );



                                      }else{

                                      showDialog(
                                      barrierDismissible: false,
                                      context: context,
                                      builder:
                                      (_) => SubmitRatingDialog(bookingId: bookingId,));
                                      }
                                    },
                                    child: _buildButton(
                                      isRated ? 'Rated' : 'Rate Us',
                                      color: isRated
                                          ? ColorsRes.transacColorGreen
                                          : Colors.grey.shade300,
                                      textColor: isRated?Colors.white:Colors.black
                                    ),
                                  ),
                                );
                              }
                            ),
                            SizedBox(width: 10),
                            Expanded(
                              child: InkWell(
                                onTap: () {
                                  context.push(
                                    RoutesConstant.MY_TRIP_BOOKINGDetail,extra:{
                                    'bookingId':bookingId
                                  }
                                  );
                                },
                                child: _buildButton('Invoice'),
                              ),
                            ),
                          ] else if (tabType == TripTabType.cancelled) ...[
                            // CANCELLED TAB → No buttons
                           SizedBox.shrink(),
                          ],
                        ],
                      ),

                  if (isShowButton == true) SizedBox(height: 15),
                ],
              ),
            ),
            SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  Widget _buildButton(String label, {Color? color,Color? textColor}) {
    return Container(
      width: double.infinity,
      height: 40,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: color ?? ColorsRes.buttonColor,
      ),
      child: Center(
        child: CustomText(
          text: label,
          fontSize: 14,
          fontWeight: FontWeight.w500,
color: textColor ?? Colors.black,
        ),
      ),
    );
  }

  /// helper row widget
  Widget _buildRow(String title, String value) {
    return Container(
      // color: Colors.red,
      child: Padding(
        padding: const EdgeInsets.all(2.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomText(
              text: "$title: ",
              color: Colors.white,
              fontWeight: FontWeight.w600,
              fontSize: 12,
              overflow: TextOverflow.ellipsis,
            ),
            // Spacer(),
            CustomText(
              text: value,
              color: Colors.white,
              fontWeight: FontWeight.w400,
              fontSize: 12,
            maxLines: null,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
