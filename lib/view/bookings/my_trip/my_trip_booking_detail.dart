import 'package:cached_network_image/cached_network_image.dart';
import 'package:customer/core/general_widgets/custom_appbar.dart';
import 'package:customer/core/general_widgets/custom_button_widget.dart';
import 'package:customer/core/styles/colorsRes.dart';
import 'package:customer/utils/box_shadow.dart';
import 'package:customer/utils/headings.dart';
import 'package:customer/view/bookings/booking/bloc/booking_detail_cubit.dart';
import 'package:customer/view/bookings/booking/bloc/booking_detail_states.dart';
import 'package:customer/view/home/widgets/network_image.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:shimmer/shimmer.dart';

import '../../../provider/data/global_data/global_user_data.dart';
import '../booking_detail/bloc/trip_detail_cubit.dart';
import '../booking_detail/bloc/trip_detail_states.dart';
class MyTripBookingDetail extends StatefulWidget {
  const MyTripBookingDetail({super.key, required this.bookingId});
final String bookingId;
  @override
  State<MyTripBookingDetail> createState() => _MyTripBookingDetailState();
}

class _MyTripBookingDetailState extends State<MyTripBookingDetail> {

  int? selectPayDriverType=2;

  @override
  void initState() {
    final bookingId = widget.bookingId;
    print('booking Id at trip detail is $bookingId');
   final tripDetailCubit = context.read<TripDetailCubit>();
   tripDetailCubit.getBookingDetail(GlobalUser.userData?.id ?? 'N/A',bookingId);
    super.initState();
  }

  Future<void> onRefresh()async{
    final bookingId = widget.bookingId;
    print('booking Id at trip detail is $bookingId');
    final tripDetailCubit = context.read<TripDetailCubit>();
    await tripDetailCubit.getBookingDetail(GlobalUser.userData?.id ?? 'N/A',bookingId);
  }
  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    return RefreshIndicator(
      backgroundColor: ColorsRes.buttonColor,
      color: Colors.white,
      onRefresh: () async {
        await onRefresh();
      },
      child: Scaffold(
        appBar:CustomAppbar(
            screenName: 'Booking Detail', showActions: true),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: BlocBuilder<TripDetailCubit,TripDetailState>(
            builder: (context,state) {
              if(state is TripDetailLoadingState){
                return ListView.builder(
                  shrinkWrap: true,
                  itemCount: 15,
                  itemBuilder: (_,index)=>Shimmer.fromColors(
                    baseColor: Colors.grey.shade300,
                    highlightColor: Colors.grey.shade100,
                    child: Padding(
                      padding: const EdgeInsets.only(top:10.0),
                      child: Container(
                        height:MediaQuery.of(context).size.height*0.20,
                        width: double.infinity,
                        decoration: BoxDecoration(color: Colors.grey.shade300,borderRadius: BorderRadius.circular(15)),
                      ),
                    ),
                  ),
                );
              }
              if(state is TripDetailErrorState){
              final err =  state.errorMessage;
               return Column(
                 mainAxisAlignment: MainAxisAlignment.center,
                 crossAxisAlignment: CrossAxisAlignment.center,
                 children:  [
                 Image.asset('assets/images/failure_dialog_wallet.png',height: 120,width: 120,),
                   SizedBox(height: 10,),
                   CustomText(text: err,fontWeight: FontWeight.w500,fontSize: 14,)
               ]);
              }
              if(state is TripDetailLoadedState) {
               final detailData = state.tripDetailModel;
                return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    decoration:  BoxDecoration(
                      color:ColorsRes.appColor ,
                      borderRadius: BorderRadius.only(
                        bottomRight: Radius.circular(13),
                        topRight: Radius.circular(13),
                      ),
                    ),
                    child: Row(
crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        /// Car Image
                        Container(
                          width: width * 0.42,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: const BorderRadius.only(
                              topRight: Radius.circular(50),
                              bottomRight: Radius.circular(50),
                              // bottomLeft: Radius.circular(12),
                            ),
                          ),
                          child:
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Category label
                              Container(
                                width: width * 0.3,
                                decoration:  BoxDecoration(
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
                                      text: '${detailData.data?.vehicleCategoryName}',
                                      color: Colors.black,
                                      fontSize: 10,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 5),

                              // Vehicle image
                              CustomCachedNetworkImage(
                                height: 70,
                                width: 120,
                                fit: BoxFit.contain,
                                imageUrl: '${detailData.data?.vehicleImage}',
                              ),

                            ],
                          ),
                        ),

                        Gap(10.h),
                        /// Vehicle Info
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Container(

                                    decoration: BoxDecoration(

                                        color: Colors.grey.shade100,
                                        borderRadius: BorderRadius.only(bottomLeft: Radius.circular(5),topRight: Radius.circular(5))
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 4),
                                      child: Row(
                                        children: [
                                          CustomText(text: 'Rating: ${detailData.data?.rating}',fontWeight: FontWeight.w500,fontSize: 10,),
                                          SizedBox(width: 2,),
                                          Icon(Icons.star,size: 10,color: ColorsRes.buttonColor,)
                                        ],
                                      ),
                                    ),
                                  ),

                                ],
                              ),
                              Gap(12.h),
                              Padding(
                                padding: const EdgeInsets.only(right:5.0),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    CustomText(text:
                                    "Vehicle- ${detailData.data?.vehicleModelName}",
                                      fontWeight: FontWeight.w600,
                                      fontSize: 12,
                                      color: Colors.white,
                                      overflow: TextOverflow.ellipsis,
                                    ),

                                  ],
                                ),
                              ),
                              Gap(5.h),
                              CustomText(text:
                              'Pick- ${detailData.data?.pickupDate}, ${detailData.data?.pickupTime}',
                                fontWeight: FontWeight.w500,
                                fontSize: 12,
                                color: Colors.white,
                              ),
                              Gap(5.h),
                              CustomText(text:
                              'Drop- ${detailData.data?.dropDate}, ${detailData.data?.dropTime}',
                                fontWeight: FontWeight.w500,
                                fontSize: 12,
                                color: Colors.white,
                              ),

                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                  Gap(10.h),
                  _sectionTitle("Driver Details"),
                  Gap(10.h),
                  _card(
                      child:Column(
                        children: [
                          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  CustomCachedNetworkImage(
                                    imageUrl:
                                    '${detailData.data?.vendorProfileImage}' ??
                                        'https://images.unsplash.com/photo-1560250097-0b93528c311a?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTF8fHVzZXJ8ZW58MHx8MHx8fDA%3D',
                                    borderRadius: BorderRadius.circular(50),
                                    width: 60.h,
                                    height: 60.h,
                                    fit: BoxFit.cover,
                                  ),

                                  Gap(10.w),
                                  Column(crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      CustomText(text: "Driver",
                                        fontSize: 14,fontWeight: FontWeight.w500,),
                                      Gap(5.h),
                                      CustomText(text: "${detailData.data?.vendorName}",
                                          maxLines: 1,
                                          fontSize: 12,fontWeight: FontWeight.w400),


                                    ],),
                                ],),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children:  [
                                  CustomText(text: "Number",
                                    fontSize: 14,fontWeight: FontWeight.w500,),
                                  SizedBox(height: 4),
                                  Row(children: [
                                    Icon(Icons.phone,color: Color(0xFF009A00),size: 15),
                                    Gap(5.w),
                                    CustomText(text: "${detailData.data?.vendorMobile}",
                                      fontSize: 12,fontWeight: FontWeight.w400,),
                                  ],)
                                ],
                              ),
                            ],),
                          Gap(10.h),
                         Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                           children: [
                           Column(crossAxisAlignment: CrossAxisAlignment.start,
                             children: [
                               CustomText(text: "Date/Time",
                                   maxLines: 1,
                                   fontSize: 12,fontWeight: FontWeight.w600),
                               Gap(5.h),
                               CustomText(text: '${detailData.data?.pickupDate}, ${detailData.data?.pickupTime}',
                                 fontSize: 12,fontWeight: FontWeight.w400,),
                             ],),
                             Gap(5.h),
                           Column(
                             crossAxisAlignment: CrossAxisAlignment.end,
                             children:  [
                               CustomText(text: "E-Mail ID",
                                 fontSize: 12,fontWeight: FontWeight.w600,),
                               SizedBox(height: 4),
                               CustomText(text: "${detailData.data?.vendorEmailId}",
                                 fontSize: 12,fontWeight: FontWeight.w400,),
                             ],
                           ),
                         ],)

                        ],
                      )
                  ),
                  Gap(20.h),
                  // Payment Details


                  _detailRow(title: 'From city', subtitle: '${detailData.data?.pickupAddress}'),
                  Gap(10.h),
                  _detailRow(title: 'To City', subtitle: '${detailData.data?.dropAddress}'),
                  Gap(10.h),
                  _detailRow(title: 'Trip Type', subtitle: '${detailData.data?.tripType}'),
                  Gap(10.h),
                  _detailRow(title: 'Trip Schedule', subtitle: '${detailData.data?.pickupDate} ${detailData.data?.pickupTime}'),
                  Gap(20.h),
                  _sectionTitle("Fare Summary"),
                  Gap(20.h),

                  _detailRow(title: 'Fare / KM:', subtitle: '${detailData.data?.perKmCharge} INR'),
                  Gap(10.h),

                  Divider(),
                  Gap(10.h),
                  _detailRow(title: 'Booking Confirmation Amount', subtitle: '${detailData.data?.bookingAmount} INR'),
                  Gap(10.h),
                  _detailRow(title: 'Estimated Price:', subtitle: '${detailData.data?.estimatedAmount} INR'),
                  Gap(10.h),
                  _detailRow(title: 'Gst Amount:', subtitle: '${detailData.data?.gstAmount} INR'),
                  Gap(10.h),
                  Divider(),
                  Gap(10.h),
                  _detailRow(title: 'Total:', subtitle: '${detailData.data?.totalAmount} INR'),
                  Gap(10.h),
                  _detailRow(title: 'Mode of payment:', subtitle: '${detailData.data?.paymentOptionType}'),
                  Gap(10.h),
                 Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                   children: [
                   CustomText(text: 'Status:',fontWeight: FontWeight.w600,fontSize: 13),
                     Container(
                       padding: EdgeInsets.symmetric(horizontal: 10,vertical: 4),
                       decoration: BoxDecoration(
                       color: Color(0xFF22B14C),
                       borderRadius: BorderRadius.circular(5),
                     ),
                       child: CustomText(text: detailData.data?.paymentOptionType=='driver'?'Cash Collection':detailData.data?.paymentOptionType=='part'?'Due Amount':'Paid',color: Colors.white,fontSize: 10,fontWeight: FontWeight.w500),

                     )
                 ],),

                  Gap(10.h),


                  // Pay button
                  // CustomButtonWidget(color: ColorsRes.buttonColor,
                  //     onTap: (){
                  //       context.push(
                  //         RoutesConstant.REVIEW_PAY_SCREEN,
                  //       );
                  //     },
                  //     child: CustomText(text: 'Proceed to pay',fontWeight: FontWeight.w500,fontSize: 14))
                  SizedBox(height: 50,)
                ],
              );
              }
              return SizedBox.shrink();
            }
          ),
        ),
      ),
    );
  }

  // ------- Reusable Widgets ----------
  Widget _card({required Widget child}) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 6),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: BoxShadows.defaultShadow
      ),
      child: child,
    );
  }

  Widget _detailRow({required String title, required String subtitle}) {
    return Row(
     mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CustomText(text: title,fontWeight: FontWeight.w600,fontSize: 13),
        CustomText(text: subtitle,fontWeight: FontWeight.w400,fontSize: 13),
      ],
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Expanded(
              child: Divider(
                endIndent: 8,
                thickness: 1,
              )),
          CustomText( text: title,
            fontWeight: FontWeight.w600,
            fontSize: 20,
          ),
          Expanded(
              child: Divider(
                indent: 8,
                thickness: 1,
              )),
        ],
      ),
    );
  }

  Widget _couponTile({
    required String title,
    required String desc,
    required String code,
    required String discount,
    required Color color,
  }) {
    return Container(
      margin: const EdgeInsets.only(top: 12),
      decoration: BoxDecoration(
        border: Border.all(color: color, width: 1.5),
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
      ),
      child: Row(
        children: [
          Container(
            width: 110,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                bottomLeft: Radius.circular(12),
              ),
            ),
            child: RotatedBox(
              quarterTurns: -1,
              child: Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.bold),
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding:
              const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(discount,
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text(desc),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            vertical: 6, horizontal: 12),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(code,
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 14)),
                      ),
                      const SizedBox(width: 12),
                      TextButton(
                        onPressed: () {},
                        child: const Text("Apply Coupons"),
                      )
                    ],
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
