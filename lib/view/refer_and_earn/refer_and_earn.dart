import 'package:clipboard/clipboard.dart';
import 'package:customer/core/styles/colorsRes.dart';
import 'package:customer/provider/data/global_data/global_user_data.dart';
import 'package:customer/utils/box_shadow.dart';
import 'package:customer/utils/headings.dart';
import 'package:customer/view/refer_and_earn/bloc/refer_earn_states.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import '../../core/general_widgets/custom_appbar.dart';
import '../settings/help_n_support_methods.dart';
import 'package:share_plus/share_plus.dart';

import 'bloc/refer_earn_cubit.dart';
class ReferAndEarn extends StatefulWidget {
  const ReferAndEarn({super.key, required this.showAppbar});
  final bool showAppbar;

  @override
  State<ReferAndEarn> createState() => _ReferAndEarnState();
}

class _ReferAndEarnState extends State<ReferAndEarn> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    final userId = GlobalUser.userData?.id ??'N/A';
    super.initState();
    _tabController = TabController(length: 2, vsync: this);

    final cubit = context.read<ReferEarnCubit>();
    cubit.fetchEarnings(customerId: userId);

    _scrollController.addListener(() {
      final cubit = context.read<ReferEarnCubit>();
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent &&
          cubit.hasMoreData &&
          !cubit.isLoadingMore) {
        cubit.fetchEarnings(customerId: userId);
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    _scrollController.dispose();
    super.dispose();
  }
String url = 'https://docs.flutter.dev/deployment/android';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: widget.showAppbar ==true ?  CustomAppbar(screenName: 'Refer & Earn', showActions: true):null,
      backgroundColor: ColorsRes.appColor,
      body: SafeArea(
        child: Column(
          children: [

            Container(
              padding: EdgeInsets.symmetric(vertical: 20.h),
              child: Column(
                children: [
                  SizedBox(
                    height: 130.h,
                    child: Image.asset(
                      'assets/images/referAndEarn.png',
                      fit: BoxFit.contain,
                    ),
                  ),
                  SizedBox(height: 30.h),
                  Container(
                    width: 220.w,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(13),
                      color: const Color(0xFFECECEC),
                    ),
                    child: TabBar(
                      controller: _tabController,
                      dividerColor: Colors.transparent,
                      indicatorSize: TabBarIndicatorSize.tab,
                      indicator: BoxDecoration(
                        borderRadius: BorderRadius.circular(13),
                        color: ColorsRes.buttonColor,
                      ),
                      labelColor: Colors.black,
                      unselectedLabelColor: Colors.grey,
                      tabs: const [
                        Tab(text: "Refer"),
                        Tab(text: "My Earning"),
                      ],
                    ),
                  ),
                ],
              ),
            ),


            Expanded(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: BoxShadows.lightShadow,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                ),
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    referWidget(),
                    myEarningWidget(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget referWidget(){
    print('referral code ${GlobalUser.userData?.customerCode}');
    String code = GlobalUser.userData?.customerCode ?? 'N/A';
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 25),
      child: SingleChildScrollView(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start,
          children: [
          numberWidget('1','Invite your friend to install the App with the link'),
          Image.asset('assets/images/referRightArrow.png',height: 40.h,),
          numberWidget('2','Your friend places a minimum order of ₹ 300'),
          Padding(
            padding: const EdgeInsets.only(left: 20),
            child: Image.asset('assets/images/refer_left_arrow.png',height: 40.h),
          ),
          numberWidget('3','you get ₹ 150 once the return period is over'),
           Gap(10.h),
            code.isNotEmpty ?   Stack(

        
               alignment: AlignmentGeometry.directional(0, 0),
              children: [
                Image.asset('assets/images/couponRefer.png'),
        Positioned(
                  left: 35,
                  right: 35,
                  child: Align(
                    alignment: Alignment.center,
                    child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                      CustomText(text: 'Invite Code : $code'),
                      InkWell(
                          onTap: (){
                            FlutterClipboard.copy(code);
                          },
                          child: Icon(Icons.copy)),

                    ],),
                  ),
                ),
              ],
            ):SizedBox.shrink(),
            SizedBox(height: 20,),
            code.isNotEmpty ?  InkWell(
              onTap: ()async{
                  await Share.share('''Get instant access to our services by installing the app today.Enter your invite code-{ $code } during signup for special benefits.Download here: $url''');
              },
              child: Container(
              height: 50,
                width: double.infinity,
                decoration: BoxDecoration(color: ColorsRes.buttonColor,borderRadius: BorderRadius.circular(10)),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Center(child: CustomText(text: 'Invite Now',fontWeight: FontWeight.w500,fontSize: 14,color: Colors.white,)),
                ),
              ),
            ):SizedBox.shrink()
        ],),
      ),
    );
  }


  Widget myEarningWidget(){
    final cubit = context.read<ReferEarnCubit>();
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child:
        BlocBuilder<ReferEarnCubit, ReferEarnStates>(
          builder: (context, state) {
      
      
            if (state is ReferEarnLoadingState && cubit.earnings.isEmpty) {
              return const Center(child: CircularProgressIndicator());
            }
      
            if (state is ReferErrorState) {
              return Padding(
                padding: const EdgeInsets.only(top:50.0),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(
                        height: 130.h,
                        child: Image.asset(
                          'assets/images/empty-box.png',
                          fit: BoxFit.contain,
                        ),
                      ),
                      SizedBox(height: 10,),
                      CustomText(
                        text: state.error,
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                      ),
                    ],
                  ),
                ),
              );
            }
      
            if (state is ReferEarnLoadedState) {
              final earningData = state.referEarnModel;
      
              if (earningData == null || earningData.data == null || earningData.data!.isEmpty) {
                return  Padding(
                  padding: const EdgeInsets.only(top:50.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(
                        height: 130.h,
                        child: Image.asset(
                          'assets/images/no-money.png',
                          fit: BoxFit.contain,
                        ),
                      ),
                      SizedBox(height: 10,),
                      CustomText(
                        text: 'No earnings yet',
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ],
                  ),
                );
              }
      
      
              return Column(
                children: [
                  const SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: DottedBorder(
                      borderType: BorderType.RRect,
                      radius: const Radius.circular(10),
                      child: Row(
                        children: [
                          Image.asset('assets/images/my_earning.png', height: 60.h),
                          Gap(10.w),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CustomText(
                                text: '₹${earningData.totalEarning ?? '0'}',
                                fontWeight: FontWeight.w700,
                                fontSize: 14,
                              ),
                              Gap(5.h),
                               CustomText(
                                text: 'You’ve earned till now.',
                                fontWeight: FontWeight.w500,
                                fontSize: 10,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  ListView.builder(
                    controller: _scrollController,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: earningData.data!.length + 1,
                    itemBuilder: (context, index) {
                      if (index == earningData.data!.length) {
                        // show loader at bottom when more data loading
                        if (cubit.isLoadingMore) {
                          return const Padding(
                            padding: EdgeInsets.all(12.0),
                            child: Center(child: CircularProgressIndicator()),
                          );
                        } else {
                          return const SizedBox.shrink();
                        }
                      }
                      final earnings = earningData.data![index];
                      return Container(
                        margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: BoxShadows.lightShadow,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Image.asset('assets/images/reupeee.png', height: 40.h),
                                Gap(10.w),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    CustomText(
                                      text: earnings.fullName ?? 'N/A',
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    CustomText(
                                      text: earnings.date ?? '',
                                      fontSize: 12,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            CustomText(
                              text: '₹${earnings.amount ?? '0'}',
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ],
              );
            }
      
            // 🟣 4. Default empty state
            return const SizedBox.shrink();
          },
        )
      
      ),
    );
  }

  Widget numberWidget(String?number,title){
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Color(0xFFF7F4DB)
          ),
          child: Container(
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: ColorsRes.buttonColor,
            ),
            child: CustomText(text: number.toString()),
          ),
        ),
        Gap(20.w),
        SizedBox(
          width: 250.w,
            child: CustomText(text: title,fontSize: 14,fontWeight: FontWeight.w500))
      ],
    );
  }

}
