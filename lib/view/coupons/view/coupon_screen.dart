import 'package:customer/core/general_widgets/custom_appbar.dart';
import 'package:customer/view/coupons/view/coupons.dart';
import 'package:flutter/material.dart';

class CouponScreen extends StatelessWidget {
 final bool showAppBar;
  const CouponScreen({super.key,required this.showAppBar});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:  CustomAppbar(screenName: 'Offers & Coupons', showActions: false),
      body: Column(
        children: [
          Expanded(child: CouponsList()),
        ],
      )
    );
  }
}
