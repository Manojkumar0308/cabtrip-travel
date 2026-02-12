
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:customer/core/extensions/style_extension.dart';

import '../const/svg/AppSVG.dart';
import '../styles/colorsRes.dart';

class TabRoundedWidget extends StatelessWidget {
  const TabRoundedWidget({
    super.key,
    required this.optionList,
    this.isScroll = false,
    this.onTab,
    this.tabController
  });

  final List<String> optionList;
  final bool? isScroll;
  final ValueChanged<int>? onTab;
  final TabController? tabController;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: optionList.length,
      child: Container(
        height: 50.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(50.r),
          color: context.appColor.whiteColor,
        ),
        child: TabBar(
          controller: tabController,
          labelPadding: EdgeInsets.symmetric(horizontal: 10.w), // Add padding here for spacing between tabs
          splashBorderRadius: BorderRadius.circular(50),
          unselectedLabelStyle: context.bodyTxtStyle.copyWith(
              color: ColorsRes.appColorBlack
          ),
          onTap: onTab,
          isScrollable: isScroll!,
          labelStyle: context.bodyTxtStyle.copyWith(color: Colors.white),
          indicatorSize: TabBarIndicatorSize.tab,
          indicator: BoxDecoration(
            borderRadius: BorderRadius.circular(50.r),
            color: ColorsRes.appColor,
          ),
          tabs: List.generate(
            optionList.length,
                (index) => Padding(
              padding: EdgeInsets.symmetric(horizontal: 4.w), // Additional padding to separate each tab
              child: Tab(
                child: Align(
                  alignment: Alignment.center,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 3),
                    child: Row(
                      children: [
                       // SvgPicture.asset(AppSVG.yellowStarSVG),
                        Gap(4.w),
                        Text(optionList[index].toString()),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
