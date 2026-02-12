import 'package:customer/view/coupons/bloc/cubit/coupons_cubit.dart';
import 'package:customer/view/coupons/bloc/states/coupons_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../provider/data/global_data/global_user_data.dart';
import '../../../utils/headings.dart';
import '../../bookings/coupon_widgets.dart';
import '../../bookings/offer_coupon_widget.dart';
import 'coupon_loader.dart';

class CouponsList extends StatefulWidget {
  const CouponsList({super.key});

  @override
  State<CouponsList> createState() => _CouponsListState();
}

class _CouponsListState extends State<CouponsList> {
  @override
  void initState() {
    context.read<CouponsCubit>().getCoupons(
      GlobalUser.userData?.id ?? 'N/A',
      "",
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CouponsCubit, CouponsBaseState>(
      builder: (context, state) {
        if (state is CouponsLoadingState) {
          return CouponShimmer();
        }
        if (state is CouponsErrorState) {
          final error = state.error;
          return Center(
            child: Column(
              children: [
                CustomText(
                  text: error,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ],
            ),
          );
        }
        if (state is CouponsLoadedState) {
          final couponData = state.couponModel;

          if (couponData.status == true) {
            final couponList = couponData.data;
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15.0),
              child: ListView.builder(
                itemCount: couponList?.length,
                shrinkWrap: true,
                physics: BouncingScrollPhysics(),
                itemBuilder: (BuildContext context, int index) {

                  final coupons = couponList?[index];
                  return Padding(
                    padding: const EdgeInsets.only(top: 10.0),
                    child: CouponCardOffer(
                      labelColor:
                          coupons?.couponType == 'fix'
                              ? const Color(0xFFAAC7B3)
                              : const Color(0xFFFF0000),
                      description1:
                          coupons?.titleName ??
                          'Applicable on rides above ₹1,500',
                      label: "Best Coupons for you",
                      description2:
                          coupons?.description ??
                          "Applicable on rides above ₹1,500\nOther T&C may apply",
                      code: coupons?.couponCode ?? "CAB150",
                      discount: "Get ₹${coupons?.amount} Off",
                      onApply: (){},
                    ),
                  );
                },
              ),
            );
          } else {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset('assets/images/error.png',height: 140,width: 140,),
                  SizedBox(height:10),
                  CustomText(
                    text: 'No Coupons Available',
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                  ),
                ],
              ),
            );
          }
        }
        return SizedBox.shrink();
      },
    );
  }
}
