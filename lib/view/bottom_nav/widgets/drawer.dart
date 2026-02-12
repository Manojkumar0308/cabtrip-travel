//
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:gap/gap.dart';
// import 'package:go_router/go_router.dart';
// import 'package:package_info_plus/package_info_plus.dart';
// import 'package:partner/core/extensions/style_extension.dart';
// import 'package:share_plus/share_plus.dart';
//
// import '../../../core/const/images/app_images.dart';
// import '../../../core/const/string/app_string.dart';
// import '../../../core/const/svg/AppSVG.dart';
// import '../../../core/general_widgets/dialog_widget.dart';
// import '../../../core/general_widgets/show_custom_dialog.dart';
// import '../../../core/routes/routes_constant.dart';
// import '../../../core/styles/colorsRes.dart';
// import '../../../logic/base_state.dart';
// import '../../../logic/profile/profile_cubit.dart';
//
// class HomeDrawer extends StatelessWidget {
//   const HomeDrawer({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return _buildDrawer(context);
//   }
//
//   Widget _buildDrawer(BuildContext context) {
//     return Container(
//       height: double.infinity,
//       width: double.infinity,
//       padding: EdgeInsets.only(left: 16.w, top: 40.h, right: 16.w),
//       margin: EdgeInsets.only(right: context.width * 0.2),
//       decoration: BoxDecoration(
//           color: context.appColor.whiteColor,
//           borderRadius: BorderRadius.only(
//               topRight: Radius.circular(12.r),
//               bottomRight: Radius.circular(12.r))),
//       child: SingleChildScrollView(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             _profileDetailWidget(),
//             const Divider(),
//             _sideOptionListTile(
//               context,
//               svg: AppSVG.profileActiveSVG,
//               title: AppString.editProfile,
//               onTap: () {
//               },
//             ),
//             Gap(8.h),
//             _sideOptionListTile(context,
//                 svg: AppSVG.referEarnSVG, title: AppString.referEarn,
//                 onTap: () {
//               context.pop();
//             }),
//             Gap(8.h),
//             _sideOptionListTile(context,
//                 svg: AppSVG.privacyPolicySVG,
//                 title: AppString.privacyPolicy, onTap: () async {
//               context.pop();
//             }),
//             Gap(8.h),
//             _sideOptionListTile(context,
//                 svg: AppSVG.helpSVG, title: AppString.support, onTap: () {
//                   context.pop();
//                   context.pushNamed(RoutesConstant.HELP_AND_SUPPORT);
//                 }),
//             Gap(8.h),
//             _sideOptionListTile(context,
//                 svg: AppSVG.shareSVG,
//                 title: AppString.share, onTap: () async {
//                   var url = await getAppUrl();
//                   String customText =
//                       "Stay engaged with local issues, access student mentorship programs, and easily submit your grievances. Join our community and work together with Abhimanyu to make a positive impact in our area. Download now and be part of the change!";
//                   print(url);
//                   await Share.share("$customText \n$url");
//                 }),
//             Gap(8.h),
//             _sideOptionListTile(context,
//                 svg: AppSVG.starSVG, title: AppString.rateUsOnPlayStore, onTap: () {
//                   context.pop();
//                 }),
//             Gap(36.h),
//             Text('App v0.1', style: context.titleStyle.copyWith(
//               color: ColorsRes.lightGrey, fontSize: 22
//             ),),
//             Gap(36.h),
//             _sideOptionListTile(context,
//                 svg: AppSVG.logoutSVG, title: AppString.logout, onTap: () {
//               showCustomDialog(context,
//                   child: CustomInfoWidget(
//                     title: AppString.seeYouSoon,
//                     contentText: AppString.wannaLogout,
//                     withoutButtonFunction: () {},
//                     buttonVisibility: true,
//                     buttonText: AppString.cancel,
//                     button2Text: AppString.logout,
//                     button2Visibility: true,
//                     onButtonPressed: () {
//                       context.pop();
//                     },
//                     on2ButtonPressed: () {
//                       final profile = context.read<ProfileCubit>();
//                       profile.name.clear();
//                       profile.phoneNumber.clear();
//                       profile.dateOfBirth.clear();
//                       profile.userType = '';
//                       profile.email.clear();
//                       profile.userProfileUrl = '';
//                       profile.userProfilePath = '';
//                       profile.district.clear();
//                       profile.specialization.clear();
//                       profile.constituentAssembly.clear();
//                       // GoogleSignIn().signOut();
//                       context.clearAndPush(routePath: RoutesConstant.SEND_OTP);
//                     },
//                   ));
//             }),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _sideOptionListTile(
//     BuildContext context, {
//     required String svg,
//     required String title,
//     required VoidCallback onTap,
//   }) {
//     return Center(
//       child: ListTile(
//         visualDensity: const VisualDensity(
//           vertical: -4
//         ),
//         dense: true,
//         onTap: onTap,
//         contentPadding: EdgeInsets.zero,
//         leading: Container(
//           height: 45,
//           decoration: BoxDecoration(
//             color: ColorsRes.appColorLightest,
//             borderRadius: BorderRadius.all(Radius.circular(5))
//           ),
//           child: Padding(
//             padding: const EdgeInsets.all(6.0),
//             child: SvgPicture.asset(svg, height: 30,),
//           ),
//         ),
//         trailing: Icon(Icons.arrow_forward_ios_sharp, color: ColorsRes.appColorBlack, size: 15,),
//         title: Text(
//           title,
//           style: context.textFieldTextStyle
//               .copyWith(color: context.appColor.blackColor, fontSize: 14),
//         ),
//       ),
//     );
//   }
//
//   Widget _profileDetailWidget() {
//     return BlocBuilder<ProfileCubit, BaseState>(
//       builder: (context, state) {
//         return Container(
//           width: double.infinity,
//           padding: EdgeInsets.symmetric(vertical: 15.h),
//           child: Row(
//             children: [
//               _profileWidget(context),
//               Gap(16.h),
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     "Faisal A.",
//                     // context.read<ProfileCubit>().name.text,
//                     style: context.titleStyle.copyWith(
//                         color: context.appColor.blackColor,
//                         fontWeight: FontWeight.w700),
//                   ),
//                   Text(
//                     "+91-8736051739",
//                     // context.read<ProfileCubit>().name.text,
//                     style: context.titleStyle.copyWith(
//                         color: context.appColor.blackColor,
//                         fontWeight: FontWeight.w700, fontSize: 16),
//                   ),
//                 ],
//               )
//             ],
//           ),
//         );
//       },
//     );
//   }
//
//   Container _profileWidget(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         shape: BoxShape.circle,
//         border: Border.all(
//           color: ColorsRes.appColor,
//           width: 1
//         )
//       ),
//       height: 120.h,
//       width: 100.w,
//       child: CircleAvatar(
//         radius: 25.r,
//         backgroundImage: AssetImage(AppImages.appLogo)
//       ),
//     );
//   }
// }
//
// Future<String> getAppUrl() async {
//   PackageInfo packageInfo = await PackageInfo.fromPlatform();
//   String packageName = packageInfo.packageName;
//   return "https://play.google.com/store/apps/details?id=$packageName";
// }
