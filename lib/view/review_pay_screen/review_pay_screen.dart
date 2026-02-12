import 'package:customer/logic/base_state.dart';
import 'package:customer/utils/box_shadow.dart';
import 'package:customer/utils/headings.dart';
import 'package:customer/view/bookings/booking/bloc/confirmBooking_states.dart';
import 'package:customer/view/bottom_nav/widgets/my_customapp_bar.dart';
import 'package:customer/view/wallet/cubit/wallet_bal_cubit.dart';
import 'package:customer/view/wallet/cubit/wallet_bal_state.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:shimmer/shimmer.dart';

import '../../core/const/svg/AppSVG.dart';
import '../../core/general_widgets/custom_appbar.dart';
import '../../core/routes/routes_constant.dart';
import '../../core/share_preference.dart';
import '../../core/styles/colorsRes.dart';
import '../../provider/data/global_data/global_user_data.dart';
import '../bookings/booking/bloc/booking_detail_cubit.dart';
import '../bookings/booking/bloc/confirmBooking_cubit.dart';
import '../bookings/booking_success_dilogue.dart';
import '../coupons/bloc/cubit/coupons_cubit.dart';
import '../wallet/cubit/wallet_history_state.dart';
import '../wallet/cubit/wallet_historycubit_class.dart';
import '../wallet/models/wallet_transac_model.dart';
import '../wallet_transactions/wallet_transaction_list.dart';

class ReviewPayScreen extends StatefulWidget {
  final String? bookingId;
  final String? paymentOptionType;
  final String? paymentOptionId;
  final String? couponId;

  const ReviewPayScreen({super.key, required this.bookingId, required this.paymentOptionType,required this.paymentOptionId, required this.couponId});

  @override
  State<ReviewPayScreen> createState() => _ReviewPayScreenState();
}

class _ReviewPayScreenState extends State<ReviewPayScreen> {
  String? idBooking;
  String? paymentType;
  String? idPayment;
  String? idCoupon;
  @override
  void initState() {
    initMethod();
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final userId = GlobalUser.userData?.id ?? 'N/A';
    context.read<WalletBalCubit>().getWalletBal(userId);
  }

  Future<void> initMethod() async {
    setState(() {
      idPayment = widget.paymentOptionId ?? "";
      idBooking = widget.bookingId ?? "";
      idCoupon = widget.couponId ?? "";
      paymentType = widget.paymentOptionType ?? "";
    });

    print('payment option id in review and pay is ${idPayment} with booking id ${idBooking}');
    print('payment option type in review screen is ${paymentType} and coupon Id is ${idCoupon}');
    final userId = GlobalUser.userData?.id ?? 'N/A';
    context.read<WalletBalCubit>().getWalletBal(userId);

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: MyCustomAppbar(
        screenName: 'Review & Pay',
        actions: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SvgPicture.asset(
                AppSVG.amountWallet,
                height: 20,
                width: 20,
                fit: BoxFit.cover,
              ),
              SizedBox(width:5),
              Padding(
                padding: const EdgeInsets.only(top: 2.0,right: 6.0),
                child:
                ValueListenableBuilder<String>(
                  valueListenable: context.read<WalletBalCubit>().walletBalanceNotifier,
                  builder: (context, balance, _) {
                    final displayBal = balance.split('.')[0];
                    return AnimatedSwitcher(
                      duration: const Duration(milliseconds: 300),
                      child: Text(
                        '₹$displayBal',
                        key: ValueKey(balance),
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ),
                    );
                  },
                )

              ),
            ],
          ),
        ], centerTitle: true,
      ),

      body: RefreshIndicator(
        backgroundColor: ColorsRes.buttonColor,
        onRefresh: initMethod,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Total
              Gap(10.h),

              /// Wallet Section
              _walletCard(context),
              Gap(10.h),
              Row(
                children: [
                  CustomText(
                    text: 'Recent Transactions',
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                  Spacer(),
                  TextButton(
                    onPressed: () {
                      context.pushNamed(RoutesConstant.TRANSACTION_HISTORY);
                    },
                    child: CustomText(
                      text: 'View More',
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: ColorsRes.appColor,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),

              WalletTransactionList(enableRefresh: false),
              SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }

  /// Wallet Card
  Widget _walletCard(BuildContext context) {
    final couponId = widget.couponId ?? "";
    final paymentOptions = widget.paymentOptionType ?? "";
    final paymentOptionId = widget.paymentOptionId ?? "";
    print('paymentId --->$paymentOptionId');
    final walletBal = context.watch<WalletHistoryCubit>();
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: BoxShadows.defaultShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(text: 'Wallet', fontWeight: FontWeight.w500, fontSize: 14),
          Gap(10.h),
          Row(
            children: [
              /// Wallet Icon
              SvgPicture.asset(
                AppSVG.amountWallet,
                height: 50,
                width: 50,
                fit: BoxFit.cover,
              ),
              const SizedBox(width: 12),

              /// Wallet Balance
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: "Wallet Balance",
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                    Gap(4.h),
                    ValueListenableBuilder<String>(
                      valueListenable: context.read<WalletBalCubit>().walletBalanceNotifier,
                      builder: (context, balance, _) {
                        final displayBal = balance.split('.')[0];
                        return AnimatedSwitcher(
                          duration: const Duration(milliseconds: 300),
                          child: Text(
                            '₹$displayBal',
                            key: ValueKey(balance),
                            style:  TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              color: ColorsRes.walletBalGreen,
                            ),
                          ),
                        );
                      },
                    )
                    // BlocBuilder<WalletBalCubit, WalletBalanceState>(
                    //   builder: (context, state) {
                    //     if (state is WalletBalanceLoadingState) {
                    //       return Shimmer.fromColors(
                    //         baseColor: Colors.grey.shade300,
                    //         highlightColor: Colors.grey.shade100,
                    //         child: Container(
                    //           height: 2,
                    //           width: 8,
                    //           decoration: BoxDecoration(
                    //             borderRadius: BorderRadius.circular(10),
                    //             color: Colors.grey,
                    //           ),
                    //         ),
                    //       );
                    //     }
                    //     if (state is WalletBalanceLoadedState) {
                    //       final bal = state.walletBalanceModel.data;
                    //       return CustomText(
                    //         text: '₹ ${bal?.split('.')[0]}',
                    //         color: Color(0xFF2A9A4C),
                    //         fontWeight: FontWeight.w600,
                    //         fontSize: 12,
                    //       );
                    //     }
                    //     return SizedBox.shrink();
                    //   },
                    // ),
                  ],
                ),
              ),
              const Spacer(),

              /// Extra Text
              Container(decoration: BoxDecoration(shape: BoxShape.circle)),
            ],
          ),
          const SizedBox(height: 16),

          /// Pay Securely Button
          BlocConsumer<ConfirmBookingCubit, ConfirmBookingState>(
            listener: (context, state) {
              if (state is ConfirmBookingLoadedState) {
                final data = state.confirmBookingModel;
                if (data.status == true) {
                  final vendorData = SharePreference.getSelectedVendorData();
                  final driverName = vendorData?['driver_name'] ?? 'N/A';
                  Future.microtask(() {
                    showDialog(
                      barrierDismissible: false,
                      context: context,
                      builder:
                          (_) => BookingSuccessDialog(
                            bookingId: data.data?.bookingId ?? 'N/A',
                            partnerName: driverName,
                            bookingDateAndTime: data.data?.date ?? 'N/A',
                          ),
                    );
                  });
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(data.message ?? 'Something went wrong'),
                    ),
                  );
                }
              }
            },
            builder: (context, state) {
              final cubit = context.read<BookingDetailCubit>();
              if (state is ConfirmBookingLoadingState) {
                return SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.amber.shade300,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    onPressed: () {},
                    child: Center(
                      child: SizedBox(
                        height: 18,
                        width: 18,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 3,
                        ),
                      ),
                    ),
                  ),
                );
              }

              return SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () async {
                    final vendorData = SharePreference.getSelectedVendorData();
                    final bookingId = vendorData?["booking_id"] ?? 'N/A';
                    final betId = vendorData?["bet_id"] ?? 'N/A';


                    final baseFare = vendorData?["base_fare"] ?? 'N/A';
                    final gstAmt = vendorData?["gst_amount"] ??'N/A';
                    final totalFare = vendorData?["amount"] ?? 'N/A';

                    context.read<ConfirmBookingCubit>().getConfirmBooking(
                        GlobalUser.userData?.id ??"",
                        "yes",
                      bookingId,
                      betId,
                        context.read<CouponsCubit>().selectedCouponIds??'',
                      baseFare,
                      gstAmt,
                      totalFare,
                      paymentOptions,
                      paymentOptionId,cubit.payableAmount,context

                    ).then((value){
                      context.read<WalletBalCubit>().getWalletBal(GlobalUser.userData?.id ?? 'N/A');
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.amber,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CustomText(
                        text: "Pay Securely",
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                      CustomText(
                        text: " ₹ ${cubit.payableAmount.split('.')[0]}",
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  /// UPI Apps Row
  Widget _upiAppsRow() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(13),
        boxShadow: BoxShadows.defaultShadow,
      ),
      child: Column(
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: CustomText(
              text: "Pay via any UPI app",
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          Gap(10.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _upiApp('assets/images/googlePay.png', "Gpay"),
              _upiApp('assets/images/payTm.png', "Paytm"),
              _upiApp('assets/images/cred.png', "Cred"),
            ],
          ),
        ],
      ),
    );
  }

  Widget _upiApp(String iconPath, String label) {
    return Column(
      children: [
        Container(
          width: 95,
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Color(0xFFFFDCA2)),
          ),
          child: Column(
            children: [
              Image.asset(
                iconPath.toString(),
                height: 40,
                width: 80.h,
                //fit: BoxFit.cover,
              ),
            ],
          ),
        ),
        Gap(10.h),
        CustomText(text: label, fontWeight: FontWeight.w500, fontSize: 14),
      ],
    );
  }

  /// More Payment Methods
  Widget _morePaymentTile(String icon, String title, String subtitle) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),

      child: Row(
        children: [
          Image.asset(
            'assets/images/${icon}',
            height: 30,
            width: 30,
            fit: BoxFit.cover,
          ),

          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 2),
                CustomText(text: subtitle, color: ColorsRes.grey, fontSize: 12),
              ],
            ),
          ),
          const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.black45),
        ],
      ),
    );
  }
}
