import 'package:customer/core/const/svg/AppSVG.dart';
import 'package:customer/core/extensions/style_extension.dart';
import 'package:customer/logic/profile/profile_cubit.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import '../../core/const/images/app_images.dart';
import '../../logic/base_state.dart';
class ProfileDetailAppBar extends StatelessWidget {
  bool editProfile = false;
  String name;
  String number;

  ProfileDetailAppBar(
      {super.key,
      required bool editProfile,
      required this.name,
      required this.number,});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileCubit, BaseState>(
      builder: (context, state) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(right: 0.0),
                        child: SvgPicture.asset(AppSVG.profileSetting, height: 24),
                      ),
                      Gap(12.h),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              name,

                              style: context.titleStyle.copyWith(
                                color: context.appColor.blackColor,
                                fontWeight: FontWeight.w700,
                                overflow: TextOverflow.ellipsis,

                              ),
                              maxLines: 1,
                            ),
                            Gap(4.h),
                            Row(
                              children: [
                                Text(
                                  number,
                                  // context.read<ProfileCubit>().name.text,
                                  style: context.bodyTxtStyle.copyWith(
                                    color: context.appColor.blackColor,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            
            Icon( Icons.arrow_forward_ios,
              color: Colors.grey,
              size: 14,)

          ],
        );
      },
    );
  }

  Container _profileWidget(BuildContext context, String? url) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,

      ),
      height: 30.h,
      width: 30.w,
      child: Padding(
        padding: const EdgeInsets.all(2.0),
        child: CircleAvatar(
          radius: 30.r,
          backgroundImage: AssetImage(AppImages.profile),
          onBackgroundImageError: (exception, stackTrace) {
            debugPrint("Failed to load image: $exception");
          },
        ),
      ),
    );
  }
}
