import 'package:customer/core/general_widgets/custom_appbar.dart';
import 'package:customer/core/share_preference.dart';
import 'package:customer/view/bottom_nav/widgets/my_customapp_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:provider/provider.dart';

import '../../../core/styles/colorsRes.dart';
import '../../../provider/data/global_data/global_user_data.dart';
import '../../../provider/view_model/create_booking_view_model.dart';
import '../../../utils/headings.dart';
import '../../bookings/booking/bloc/booking_detail_cubit.dart';
import '../../bookings/coupon_widgets.dart';
import '../bloc/cubit/coupons_cubit.dart';
import '../bloc/states/coupons_state.dart';
import 'coupon_loader.dart';

class BookingCoupons extends StatefulWidget {
  const BookingCoupons({super.key});

  @override
  State<BookingCoupons> createState() => _BookingCouponsState();
}

class _BookingCouponsState extends State<BookingCoupons> {
  Future<void> _refreshCoupons() async {
    final viewModel = Provider.of<CreateBookingViewModel>(
      context,
      listen: false,
    );
    await context.read<CouponsCubit>().getCoupons(
      GlobalUser.userData?.id ?? 'N/A',
      viewModel.bookingId.toString(),
    );
  }

  @override
  void initState() {
    final viewModel = Provider.of<CreateBookingViewModel>(
      context,
      listen: false,
    );
    final couponCubit = context.read<CouponsCubit>();
    final bookingCubit = context.read<BookingDetailCubit>();

    print('🔍 Selected coupon amount is ----> ${couponCubit.selectedCouponAmount}');
    print('🔍 Selected coupon code is ----> ${couponCubit.selectedCouponCode}');

    // ✅ Reset previously applied coupon
    if (couponCubit.selectedCouponAmount != null &&
        couponCubit.selectedCouponAmount!.isNotEmpty &&
        couponCubit.selectedCouponAmount != "0" &&
        couponCubit.selectedCouponAmount != "0.0") {
      final currentPayable =
          double.tryParse(bookingCubit.payableAmount.split('.')[0]) ?? 0.0;
      final previousDiscount =
          double.tryParse(couponCubit.selectedCouponAmount ?? "0.0") ?? 0.0;

      if (previousDiscount > 0) {
        final restoredAmount = currentPayable + previousDiscount;
        bookingCubit.updatePayableAmount(restoredAmount.toStringAsFixed(2));
      }

      couponCubit.clearCoupon();
    }

    context.read<CouponsCubit>().getCoupons(
      GlobalUser.userData?.id ?? 'N/A',
      viewModel.bookingId.toString(),
    );

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyCustomAppbar(screenName: 'Apply Coupons', centerTitle: true),
      body: BlocBuilder<CouponsCubit, CouponsBaseState>(
        builder: (context, state) {
          if (state is CouponsLoadingState) {
            return CouponShimmer();
          }

          if (state is CouponsErrorState) {
            return Center(
              child: CustomText(
                text: state.error,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            );
          }

          if (state is CouponsLoadedState) {
            final couponData = state.couponModel;
            final couponList = couponData.data;

            final couponCubit = context.watch<CouponsCubit>();
            final selectedCouponCode = couponCubit.selectedCouponCode ?? '';

            return RefreshIndicator(
              backgroundColor: ColorsRes.buttonColor,
              color: Colors.white,
              onRefresh: _refreshCoupons,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10.0),
                child: Column(
                  children: [
                    const SizedBox(height: 10),

                    // 🧾 Selected Coupon Box
                    Container(
                      height: 50,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.black, width: 1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      alignment: Alignment.centerLeft,
                      child: Row(
                        children: [
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CustomText(
                                text: 'Selected Coupon',
                                color: Colors.grey,
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                            const SizedBox(height: 2),
                              selectedCouponCode == ''
                                  ? const SizedBox.shrink(): CustomText(
                                text: selectedCouponCode,
                                color: ColorsRes.walletBalGreen,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ],
                          ),
                          const Spacer(),
                          selectedCouponCode == ''
                              ? const SizedBox.shrink()
                              : Icon(
                            Icons.check_circle,
                            color: ColorsRes.walletBalGreen,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 15),

                    // 🧾 Coupon List
                    Expanded(
                      child: ListView.builder(
                        itemCount: couponList?.length ?? 0,
                        physics: const AlwaysScrollableScrollPhysics(
                            parent: BouncingScrollPhysics()),
                        itemBuilder: (BuildContext context, int index) {
                          final coupons = couponList?[index];
                          return Padding(
                            padding: const EdgeInsets.only(top: 10.0),
                            child: CouponCard(
                              labelColor: coupons?.couponType == 'fix'
                                  ? const Color(0xFFAAC7B3)
                                  : const Color(0xFFFF0000),
                              description1: coupons?.titleName ??
                                  'Applicable on rides above ₹1,500',
                              label: "Best Coupons for you",
                              description2: coupons?.description ??
                                  "Applicable on rides above ₹1,500\nOther T&C may apply",
                              code: coupons?.couponCode ?? "CAB150",
                              discount:
                              "Get ₹${coupons?.amount ?? 0} Off",
                              onApply: () {
                                final cubit = context.read<CouponsCubit>();
                                final bookingCubit =
                                context.read<BookingDetailCubit>();

                                cubit.applyCoupon(
                                  coupons?.id ?? 'N/A',
                                  coupons?.couponCode ?? 'N/A',
                                  coupons?.amount ?? 'N/A',
                                  context,
                                );

                                Fluttertoast.showToast(
                                  msg:
                                  'Coupon ${coupons?.couponCode} applied successfully!',
                                  gravity: ToastGravity.CENTER,
                                  backgroundColor: Colors.green,
                                  textColor: Colors.white,
                                );

                                setState(() {});
                              }, onRemove: () {
                             final currentAmount = context.read<BookingDetailCubit>().payableAmount;
                               couponCubit.removeCoupon(currentAmount, context);
                               Fluttertoast.showToast(
                                 msg: "Coupon removed successfully!",
                                 gravity: ToastGravity.CENTER,
                                 backgroundColor: Colors.redAccent,
                                 textColor: Colors.white,
                               );
                            }, isApplied: couponCubit.selectedCouponCode == coupons?.couponCode,
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}
