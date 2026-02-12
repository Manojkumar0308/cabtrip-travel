import 'package:customer/core/const/images/app_images.dart';
import 'package:customer/core/const/svg/AppSVG.dart';
import 'package:customer/core/extensions/style_extension.dart';
import 'package:customer/core/general_widgets/custom_leading_appbar.dart';
import 'package:customer/core/general_widgets/dialog_widget.dart';
import 'package:customer/core/general_widgets/show_custom_dialog.dart';
import 'package:customer/core/share_preference.dart';
import 'package:customer/core/styles/colorsRes.dart';
import 'package:customer/logic/base_state.dart';
import 'package:customer/logic/profile/profile_cubit.dart';
import 'package:customer/logic/settings/settings_cubit.dart';
import 'package:customer/view/settings/profile_detail_appbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart' show BlocBuilder, ReadContext;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/routes/routes_constant.dart';
class SettingScreen extends StatefulWidget {
  const SettingScreen({super.key});

  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  String appVersion = '';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      bottomNavigationBar: Container(
        height: 40.0,
        color: Colors.white,
        width: double.infinity,
        child:  Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '${'App Version'} 1.0.0 ',
                style: context.bodyTxtStyle.copyWith(
                  color: ColorsRes.bgColorDark,
                  fontSize: 14,
                ),
              ),
              Text(
                'Update',
                style: context.bodyTxtStyle.copyWith(
                  color: Colors.blue,
                  fontWeight: FontWeight.w400,
                  fontSize: 14,

                ),
              ),
            ]
          ),
        ),
      ),
      extendBody: false,
      extendBodyBehindAppBar: false,
      appBar: CustomLeadingAppbar(
        screenName: 'Menu',
        centerTitle: true,
        backgroundColor: Colors.white,
        showActions: false,
        iconColor: Colors.black,
      ),
      body:  _buildBody(context),

    );
  }


  Widget _buildBody(BuildContext context) {
    return BlocBuilder<SettingsCubit, BaseState>(
      builder: (context, state) {
        return
        SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Gap(8.h),
              Container(
                margin: EdgeInsets.only(bottom: 10,left: 10,right: 10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.shade300,
                      blurRadius: 6,
                      spreadRadius: 1,
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    InkWell(
                      onTap:(){
              context.push(
              RoutesConstant.USER_PROFILE_SCREEN,
              );
              },
                      child: ProfileDetailAppBar(
                        editProfile: false,
                        name: 'Ashish chauhan',
                        number: '+91-9719437885',
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.0),
                      child: Divider(),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16.0,
                      ),
                      child: _sideOptionListTile(
                        context,
                        svg: AppSVG.wallet,
                        title: 'Wallet',
                        onTap: () {
                          context.push(
                            RoutesConstant.REVIEW_PAY_SCREEN,
                          );
                        },
                      ),
                    ),
                    Gap(12.h),
                  ],
                ),
              ),
              Gap(12.h),


              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: Colors.white,

                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16.0,
                    vertical: 8,
                  ),
                  child: Column(
                    children: [

                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 5.0),
                        child: _sideOptionListTile(
                          context,
                          svg: AppSVG.myTrip,
                          title: 'My Trips',
                          onTap: () {
                                  context.push(
                                    RoutesConstant.MY_TRIP_BOOKING,
                                  );
                          },
                          showButton: true,
                        ),
                      ),
                      const Divider(),
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 5.0),
                        child: _sideOptionListTile(
                          context,
                          svg: AppSVG.help,
                          title: 'Help',
                          onTap: () {
                            context.push(
                              RoutesConstant.HELP_SCREEN,
                            );
                          },
                        ),
                      ),
                      const Divider(),
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 5.0),
                        child: _sideOptionListTile(
                          context,
                          svg: AppSVG.offerCoupon,
                          title: 'Offers & Coupons',
                          onTap: () {


                          },
                        ),
                      ),
                      const Divider(),
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 5.0),
                        child: _sideOptionListTile(
                          context,
                          svg: AppSVG.referEarn,
                          title: 'Refer & Earn',
                          onTap: () {

                          },
                        ),
                      ),

                      // const Divider(),
                      // Padding(
                      //   padding: EdgeInsets.symmetric(vertical: 5.0),
                      //   child: _sideOptionListTile(
                      //     context,
                      //     svg: AppSVG.settings,
                      //     title: 'Settings',
                      //     onTap: () {
                      //
                      //     },
                      //   ),
                      // ),

                      const Divider(),
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 5.0),
                        child: _sideOptionListTile(
                          context,
                          svg: AppSVG.logout,
                          title: 'Logout',
                          onTap: () {
                            showCustomDialog(
                              context,
                              child: CustomInfoWidget(
                                title: 'See You Soon!',
                                contentText: 'Are you sure want to logout?',
                                withoutButtonFunction: () {},
                                buttonVisibility: true,
                                buttonText: 'Cancel',
                                button2Text: 'Logout',
                                button2Visibility: true,
                                onButtonPressed: () {
                                  context.pop();
                                },
                                on2ButtonPressed: () async {
                                  final profile = context.read<ProfileCubit>();
                                  profile.name.clear();
                                  profile.phoneNumber.clear();
                                  profile.dateOfBirth.clear();
                                  profile.userType = '';
                                  profile.email.clear();
                                  profile.userProfileUrl = '';
                                  profile.userProfilePath = '';
                                  profile.district.clear();
                                  profile.specialization.clear();
                                  profile.constituentAssembly.clear();

                                },
                              ),
                            );
                          },
                        ),
                      ),

                      const Divider(),
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 5.0),
                        child: _sideOptionListTileWithImage(
                          context,
                          image: AppImages.deleteAccount,
                          title: 'Delete Account',
                          isFrom: 'Delete',
                          showButton: false,
                          onTap: () async {
                           // await _launchUrl(ApiEndpoints.deleteAccount);
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Gap(36.h),


            ],
          ),
        );
      },
    );
  }

  Widget _sideOptionListTile(
      BuildContext context, {
        required String svg,
        required String title,
        required VoidCallback onTap,
        bool showButton = false,
      }) {
    return Center(
      child: ListTile(
        visualDensity: const VisualDensity(vertical: -4),
        dense: true,
        onTap: onTap,
        contentPadding: EdgeInsets.zero,
        trailing: Icon(
          Icons.arrow_right,
          color: ColorsRes.appColorBlack,
          size: 30,
        ),
        title: Row(
          children: [
            if (svg.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(right: 12.0),
                child: SvgPicture.asset(svg, height: 20),
              ),
            Expanded(
              // Prevents text overflow
              child: Text(
                title,
                maxLines: 1,
                style: context.bodyTxtStyle.copyWith(
                  color: context.appColor.blackColor,
                  fontWeight: FontWeight.bold,
                  overflow: TextOverflow.ellipsis,
                  fontSize: 14,
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }

  Widget _sideOptionListTileWithImage(
      BuildContext context, {
        required String image,
        required String title,
        String? isFrom,
        required VoidCallback onTap,
        bool showButton = false,
      }) {
    return Center(
      child: ListTile(
        visualDensity: const VisualDensity(vertical: -4),
        dense: true,
        onTap: onTap,
        contentPadding: EdgeInsets.zero,
        trailing: Icon(
          Icons.arrow_right,
          color: isFrom == 'Delete' ? Colors.red : context.appColor.blackColor,
          size: 30,
        ),
        title: Row(
          children: [
            if (image.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(right: 12.0),
                child: Image.asset(
                  image,
                  height: 20,
                  width: 20,
                  color:
                  isFrom == 'Delete'
                      ? Colors.red
                      : context.appColor.blackColor,
                ),
              ),
            Expanded(
              // Prevents text overflow
              child: Text(
                title,
                maxLines: 1,
                style: context.bodyTxtStyle.copyWith(
                  color:
                  isFrom == 'Delete'
                      ? Colors.red
                      : context.appColor.blackColor,
                  fontWeight: FontWeight.bold,
                  overflow: TextOverflow.ellipsis,
                  fontSize: 14,
                ),
              ),
            ),
            if (showButton)
              SharePreference.getSubscriptionStatus == 'Active' ?  Padding(
                padding: const EdgeInsets.only(left: 8.0),
                child: Text(
                  '(Active)',
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                  style: context.titleStyle.copyWith(
                    color: ColorsRes.appSecondaryColor,
                    fontSize: 12,
                  ),
                ),
              ): SizedBox.shrink(),
          ],
        ),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    getAppVersion();
  }
  Future<void> getAppVersion() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    //SharePreference.getAppVersion
    String appName = packageInfo.appName;
    String packageName = packageInfo.packageName;
    String version = packageInfo.version; // e.g. "1.0.0"
    String buildNumber = packageInfo.buildNumber; // e.g. "1"
    setState(() {
      appVersion = packageInfo.version;
    });
    print('App Name: $appName');
    print('Package Name: $packageName');
    print('Version: $version');
    print('Build Number: $buildNumber');
  }

}

Future<String> getAppUrl() async {
  PackageInfo packageInfo = await PackageInfo.fromPlatform();
  String packageName = packageInfo.packageName;
  return "https://play.google.com/store/apps/details?id=$packageName";
}
Future<void> _launchUrl(String url) async {
  if (!await launchUrl(Uri.parse(url))) {
    throw Exception('Could not launch $url');
  }




}
