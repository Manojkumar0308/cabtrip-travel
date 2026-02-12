import 'package:cached_network_image/cached_network_image.dart';
import 'package:customer/core/routes/routes_constant.dart';
import 'package:customer/core/styles/colorsRes.dart';
import 'package:customer/provider/data/model/Data.dart';
import 'package:customer/utils/box_shadow.dart';
import 'package:customer/utils/headings.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

import '../../core/share_preference.dart';
import '../../provider/data/global_data/global_user_data.dart';

class UserProfileScreen extends StatefulWidget {
  const UserProfileScreen({super.key});

  @override
  State<UserProfileScreen> createState() => _UserProfileScreenState();
}

class _UserProfileScreenState extends State<UserProfileScreen> {
  // Helper method to check if string is null or empty
  bool isNullOrEmpty(String? value) {
    return value == null || value.isEmpty || value.trim().isEmpty;
  }

  @override
  Widget build(BuildContext context) {
    final userData = Data();
    return Scaffold(
      body: SingleChildScrollView(
        child: ValueListenableBuilder(
            valueListenable: GlobalUser.userNotifier,
            builder: (context, value, child) {
              return Column(
                children: [
                  Stack(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(bottom: 80),
                        child: Container(
                          height: 250.h,
                          padding: EdgeInsets.symmetric(horizontal: 20),
                          color: ColorsRes.appColor,
                          child: Column(
                            children: [
                              SizedBox(height: 90.h),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        CustomText(
                                          text: isNullOrEmpty(GlobalUser.userData?.fullName)
                                              ? 'XXXXXX'
                                              : GlobalUser.userData!.fullName!,
                                          fontSize: 20,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.white,
                                          overflow: TextOverflow.ellipsis,
                                          maxLines: 1,
                                        ),
                                        SizedBox(height: 10),
                                        Row(
                                          children: [
                                            Icon(
                                              GlobalUser.userData?.gender == 'Male'
                                                  ? Icons.male
                                                  : Icons.female,
                                              color: Colors.white,
                                              size: 18,
                                            ),
                                            SizedBox(width: 2),
                                            CustomText(
                                              text: isNullOrEmpty(GlobalUser.userData?.gender)
                                                  ? 'XXXXXX'
                                                  : GlobalUser.userData!.gender!,
                                              fontSize: 16,
                                              fontWeight: FontWeight.w600,
                                              color: Colors.white,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                  Stack(
                                    children: [
                                      // Profile picture container
                                      Container(
                                        height: 70.h,
                                        width: 70.w,
                                        margin: EdgeInsets.all(5),
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: Colors.white,
                                          border: Border.all(
                                            color: Colors.grey.shade300,
                                            width: 1,
                                          ),
                                        ),
                                        child: Container(
                                          decoration: BoxDecoration(shape: BoxShape.circle),
                                          child: ValueListenableBuilder(
                                              valueListenable: GlobalUser.userNotifier,
                                              builder: (context, value, child) {
                                                return ClipOval(
                                                  child: CachedNetworkImage(
                                                    imageUrl: isNullOrEmpty(
                                                        GlobalUser.userData?.profileImage)
                                                        ? SharePreference.getProfilePicture
                                                        : GlobalUser.userData!.profileImage!,
                                                    fit: BoxFit.cover,
                                                    errorWidget: (context, url, error) => Icon(
                                                      Icons.broken_image,
                                                      size: 25,
                                                      color: Colors.grey,
                                                    ),
                                                    placeholder: (context, url) => Center(
                                                      child: CupertinoActivityIndicator(),
                                                    ),
                                                  ),
                                                );
                                              }),
                                        ),
                                      ),

                                      // Edit icon
                                      Positioned(
                                        bottom: 0,
                                        right: 0,
                                        child: InkWell(
                                          onTap: () {
                                            context.push(RoutesConstant.COMPLETE_PROFILE);
                                          },
                                          child: CircleAvatar(
                                            backgroundColor: Colors.white,
                                            radius: 12,
                                            child: Icon(
                                              Icons.edit_outlined,
                                              size: 14,
                                              color: Colors.black,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 0,
                        left: 10,
                        right: 10,
                        child: Container(
                          height: 150.h,
                          padding: EdgeInsets.all(10),
                          width: MediaQuery.of(context).size.width,
                          margin: EdgeInsets.symmetric(horizontal: 10),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(15),
                            boxShadow: BoxShadows.defaultShadow,
                          ),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  Icon(Icons.phone_rounded, size: 18),
                                  Gap(10.w),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      CustomText(
                                        text: 'Phone Number',
                                        fontWeight: FontWeight.w600,
                                        fontSize: 16,
                                      ),
                                      Gap(10.h),
                                      CustomText(
                                        text: isNullOrEmpty(GlobalUser.userData?.mobile)
                                            ? 'XXXXXXX'
                                            : GlobalUser.userData!.mobile!,
                                        fontWeight: FontWeight.w600,
                                        fontSize: 12,color: isNullOrEmpty(GlobalUser.userData?.mobile)?Colors.grey:Colors.black,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              Gap(5.h),
                              Divider(),
                              Gap(5.h),
                              Row(
                                children: [
                                  Icon(Icons.email_outlined, size: 18),
                                  Gap(10.w),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      CustomText(
                                        text: 'E-MAIL',
                                        fontWeight: FontWeight.w600,
                                        fontSize: 16,
                                      ),
                                      Gap(10.h),
                                      CustomText(
                                        text: isNullOrEmpty(GlobalUser.userData?.emailId)
                                            ? 'XXXXXX'
                                            : GlobalUser.userData!.emailId!,
                                        fontWeight: FontWeight.w600,
                                        fontSize: 12,color: isNullOrEmpty(GlobalUser.userData?.emailId)?Colors.grey:Colors.black,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                          top: 50, left: 10, child: BackButton(color: Colors.white)),
                    ],
                  ),
                  SizedBox(height: 20),
                  Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Container(
                      width: double.infinity,
                      margin: EdgeInsets.all(10),
                      padding: EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: BoxShadows.defaultShadow,
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Icon(Icons.person, size: 18),
                              SizedBox(width: 10),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CustomText(
                                    text: 'Customer Code',
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16,
                                  ),
                                  SizedBox(height: 5),
                                  CustomText(
                                    text: isNullOrEmpty(GlobalUser.userData?.customerCode)
                                        ? 'XXXXXXX'
                                        : GlobalUser.userData!.customerCode!,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 12,
                                    overflow: TextOverflow.ellipsis,color: isNullOrEmpty(GlobalUser.userData?.customerCode)?Colors.grey:Colors.black,
                                  ),
                                ],
                              ),
                            ],
                          ),
                          SizedBox(height: 5),
                          Divider(),
                          if (!isNullOrEmpty(GlobalUser.userData?.referralCode))
                            Row(
                              children: [
                                Icon(Icons.local_offer_rounded, size: 18),
                                SizedBox(width: 10),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    CustomText(
                                      text: 'Referral Code',
                                      fontWeight: FontWeight.w600,
                                      fontSize: 16,
                                    ),
                                    SizedBox(height: 5),
                                    CustomText(
                                      text: GlobalUser.userData!.referralCode!,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 12,
                                      overflow: TextOverflow.ellipsis,
                                      color:isNullOrEmpty(GlobalUser.userData?.referralCode)?Colors.grey:Colors.black,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          if (!isNullOrEmpty(GlobalUser.userData?.referralCode)) Divider(),
                          Row(
                            children: [
                              Icon(Icons.question_mark, size: 18),
                              SizedBox(width: 10),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CustomText(
                                    text: 'Profile Status',
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16,
                                  ),
                                  SizedBox(height: 5),
                                  CustomText(
                                    text: isNullOrEmpty(GlobalUser.userData?.profileStatus)
                                        ? 'XXXXXXX'
                                        : GlobalUser.userData!.profileStatus!,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 12,
                                    overflow: TextOverflow.ellipsis,
                                    color: GlobalUser.userData?.profileStatus == 'Active'
                                        ? Colors.green
                                        : Colors.red,
                                  ),
                                ],
                              ),
                            ],
                          ),
                          SizedBox(height: 5),
                          Divider(),
                          Row(
                            children: [
                              Icon(Icons.verified_rounded, size: 18, color: ColorsRes.appColor),
                              SizedBox(width: 10),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CustomText(
                                    text: 'KYC Status',
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16,
                                  ),
                                  SizedBox(height: 5),
                                  CustomText(
                                    text: isNullOrEmpty(GlobalUser.userData?.kycStatus)
                                        ? 'XXXXXXX'
                                        : GlobalUser.userData!.kycStatus!,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 12,
                                    overflow: TextOverflow.ellipsis,
                                    color: GlobalUser.userData?.kycStatus == 'Pending'
                                        ? Colors.red
                                        : Colors.green,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Container(
                      width: double.infinity,
                      margin: EdgeInsets.all(10),
                      padding: EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: BoxShadows.defaultShadow,
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Icon(Icons.home, size: 18),
                              SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    CustomText(
                                      text: 'Address',
                                      fontWeight: FontWeight.w600,
                                      fontSize: 16,
                                    ),
                                    SizedBox(height: 5),
                                    CustomText(
                                      text: isNullOrEmpty(GlobalUser.userData?.address)
                                          ? 'XXXXXXX'
                                          : GlobalUser.userData!.address!,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 12,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,color:isNullOrEmpty(GlobalUser.userData?.address)?Colors.grey:Colors.black,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 5),
                          Divider(),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Icon(Icons.location_on, size: 18),
                              SizedBox(width: 10),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CustomText(
                                    text: 'State',
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16,
                                  ),
                                  SizedBox(height: 5),
                                  CustomText(
                                    text: isNullOrEmpty(GlobalUser.userData?.stateName)
                                        ? 'XXXXXXX'
                                        : GlobalUser.userData!.stateName!,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 12,
                                    overflow: TextOverflow.ellipsis,color:isNullOrEmpty(GlobalUser.userData?.stateName)?Colors.grey:Colors.black,
                                  ),
                                ],
                              ),
                            ],
                          ),
                          SizedBox(height: 5),
                          Divider(),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Icon(Icons.location_city, size: 18),
                              SizedBox(width: 10),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CustomText(
                                    text: 'City',
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16,
                                  ),
                                  SizedBox(height: 5),
                                  CustomText(
                                    text: isNullOrEmpty(GlobalUser.userData?.cityName)
                                        ? 'XXXXXXX'
                                        : GlobalUser.userData!.cityName!,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 12,
                                    overflow: TextOverflow.ellipsis,color:isNullOrEmpty(GlobalUser.userData?.cityName)?Colors.grey:Colors.black,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 50),
                ],
              );
            }),
      ),
    );
  }
}