import 'package:customer/core/extensions/style_extension.dart';
import 'package:customer/core/general_widgets/common_utils.dart';
import 'package:customer/core/general_widgets/show_snackbar.dart';
import 'package:customer/core/utils/helper.dart';
import 'package:customer/data/model/Logout/logout_model.dart';
import 'package:customer/data/model/loginModel/login_model.dart';
import 'package:customer/data/repository/api_repository.dart';
import 'package:customer/provider/data/global_data/global_user_data.dart';
import 'package:customer/utils/headings.dart';
import 'package:customer/view/bookings/my_trip/my_trip.dart';
import 'package:customer/view/profile/widgets/image_picker_cubit.dart';
import 'package:customer/view/refer_and_earn/refer_and_earn.dart';
import 'package:customer/view/review_pay_screen/review_pay_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shimmer/shimmer.dart';
import '../../core/const/images/app_images.dart';
import '../../core/const/svg/AppSVG.dart';
import '../../core/general_widgets/dialog_widget.dart';
import '../../core/general_widgets/show_custom_dialog.dart';
import '../../core/routes/routes_constant.dart';
import '../../core/share_preference.dart';
import '../../core/styles/colorsRes.dart';
import '../../logic/base_state.dart';
import '../../logic/bottom_nav/bottom_nav_cubit.dart';
import '../../logic/home/home_cubit.dart';
import '../../logic/profile/profile_cubit.dart';
import '../../logic/radio_cubit.dart';
import '../delete_account/service/delete_api_service.dart';
import '../home/home_screen.dart';
import '../rating/view/submit_rating.dart';
import '../settings/profile_detail_appbar.dart';
import '../wallet/cubit/wallet_bal_cubit.dart';
import '../wallet/cubit/wallet_bal_state.dart';
import '../wallet/my_wallet.dart';
import 'package:flutter_advanced_drawer/flutter_advanced_drawer.dart';

class BottomNavScreen extends StatefulWidget {
  final int index;

  const BottomNavScreen({super.key, this.index = 0});

  @override
  State<BottomNavScreen> createState() => _BottomNavScreenState();
}

class _BottomNavScreenState extends State<BottomNavScreen>
    with SingleTickerProviderStateMixin {
  final _scaffoldKey = GlobalKey<ScaffoldState>();
  var notificationCount = '0';
  String appVersion = '';
  int _currentIndex = 0;
  late PageController _pageController;
  final _advancedDrawerController = AdvancedDrawerController();

  void _handleMenuButtonPressed() {
    _advancedDrawerController.showDrawer();
  }

  @override
  void initState() {
    super.initState();

    context.read<BottomNavCubit>().updateMessageShow(false);
    _currentIndex = widget.index;
    _pageController = PageController(initialPage: _currentIndex);
    getAppVersion();
    if( GlobalUser.userData?.bookingId==null || GlobalUser.userData?.bookingId == ""){
return;

    }else{
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          showDialog(
            context: context,
            builder: (_) => SubmitRatingDialog(bookingId: GlobalUser.userData?.bookingId ??'',),
          );
        }
      });
    }

  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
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
  @override
  Widget build(BuildContext context) {

    return AdvancedDrawer(
      backdrop: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
         color: Colors.white,

        ),
      ),
      controller: _advancedDrawerController,
      animationCurve: Curves.easeInOut,
      animationDuration: const Duration(milliseconds: 300),
      animateChildDecoration: true,
      rtlOpening: false,
      openScale: 1.0,
      disabledGestures: false,
     drawer: SafeArea(
    child: Padding(
      padding: EdgeInsets.only(left: 16.0,right:16.0,bottom: 5.0,top:0),
      child: Column(
        mainAxisSize: MainAxisSize.max,

        children: [
          Image.asset(AppImages.appLogo,width: 150,height: 150,),
          ValueListenableBuilder(
              valueListenable:GlobalUser.userNotifier ,
           builder: (context, user, _) {
             return InkWell(
               onTap: (){

                 context.push(
                 RoutesConstant.USER_PROFILE_SCREEN).then((value){
                   // _advancedDrawerController.hideDrawer();
                 });

               },
               child: ProfileDetailAppBar(
                 editProfile: false,
                 name: GlobalUser.userData?.fullName ?? 'XXXX XXXX',
                 number: GlobalUser.userData?.mobile ?? 'XXXXXXXXXX',
               ),
             );
           }
         ),
          Divider(),
          _sideOptionListTile(context,
            svg: AppSVG.wallet,
            title: 'Wallet',
            onTap: ()async {
              // _advancedDrawerController.hideDrawer();

              context.push(
                RoutesConstant.MY_WALLET,
              ).then((value){
                // _advancedDrawerController.hideDrawer();
              });

            },),
          Divider(),
          _sideOptionListTile(
            context,
            svg: AppSVG.myTrip,
            title: 'My Trips',
            onTap: () {
              // _advancedDrawerController.hideDrawer();
              context.push(
                RoutesConstant.MY_TRIPS,
              ).then((value){
                // _advancedDrawerController.hideDrawer();
              });

            },
            showButton: true,
          ),
          Divider(),
          _sideOptionListTile(
            context,
            svg: AppSVG.help,
            title: 'Help',
            onTap: () {
              // _advancedDrawerController.hideDrawer();
              context.push(
                RoutesConstant.HELP_SCREEN,
              ).then((value){
                // _advancedDrawerController.hideDrawer();
              });

            },
          ),
          Divider(),
          _sideOptionListTile(
            context,
            svg: AppSVG.offerCoupon,
            title: 'Offers & Coupons',
            onTap: () {

              context.push(
                  RoutesConstant.COUPONS);
            },
          ),
          Divider(),

          _sideOptionListTile(
            context,
            svg: AppSVG.referEarn,
            title: 'Refer & Earn',
            onTap: () {
              // _advancedDrawerController.hideDrawer();
              context.push(
                RoutesConstant.REFER_EARN,
              ).then((value){
                // _advancedDrawerController.hideDrawer();
              });

            },
          ),
          Divider(),
          _sideOptionListTile(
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

                    if(GlobalUser.userData?.id!=null){
                      final response = await ApiRepository().logout(GlobalUser.userData!.id.toString());
                      if (response?.status == true) {
                        SharePreference.deleteAll();
                        GlobalUser.clear();
                        if (context.canPop()) {
                          context.pop();
                        }


                        context.clearAndPush(routePath: RoutesConstant.SEND_OTP, extra: {});

                      } else {

                        messageShow("Logout failed. Please try again.", context.read<BottomNavCubit>());
                        if (context.canPop()) context.pop(); // only pop if dialog still open
                      }

                      showSnackBars(context: context, message: response!.message.toString());
                    }


                    }


                ),
              );
              _advancedDrawerController.hideDrawer();
            },
          ),
          Divider(),
          _sideOptionListTileWithImage(
            context,
            image: AppImages.deleteAccount,
            title: 'Delete Account',
            isFrom: 'Delete',
            showButton: false,
            onTap: () async {
              showCustomDialog(
                context,
                child: CustomInfoWidget(
                    title: 'Delete Account!',
                    contentText: 'Are you sure want to Delete?',
                    withoutButtonFunction: () {},
                    buttonVisibility: true,
                    buttonText: 'Cancel',
                    button2Text: 'Delete',
                    button2Visibility: true,
                    onButtonPressed: () {
                      context.pop();
                    },
                    on2ButtonPressed: () async {
                      if(GlobalUser.userData?.id!=null) {
                     final response = await DeleteApiRepo.deleteAccount(GlobalUser.userData?.id ??'N/A', context);
                     if(response == null){
                       if (context.canPop()) {
                         context.pop();
                       }
                       showSnackBars(context: context, message: 'Something went wrong with no response',widget: Icon(Icons.error,size: 18,color: Colors.red,),);
                     }
                     else if(response.status == true){
                       context.read<ImagePickerCubit>().clearImage();
                       showSnackBars(context: context, message: '${response.message}',widget: Icon(Icons.check_circle,size: 18,color: ColorsRes.walletBalGreen,),);
                       SharePreference.deleteAll();
                       GlobalUser.clear();
                       if (context.canPop()) {
                         context.pop();
                       }


                       context.clearAndPush(routePath: RoutesConstant.SEND_OTP, extra: {});
                     }else{
                       if (context.canPop()) {
                         context.pop();
                       }
                       showSnackBars(context: context, message: '${response.message}',widget: Icon(Icons.error,size: 18,color: Colors.red,),);
                     }
                      }


                    }


                ),
              );
              _advancedDrawerController.hideDrawer();
            },
          ),
          Spacer(),
          CustomText(text: 'App version: $appVersion',fontSize: 12,fontWeight: FontWeight.w500,)
        ],
      ),
    ),
    ),
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        extendBody: false,
        extendBodyBehindAppBar: false,
        key: _scaffoldKey,
        body: Stack(
          children: [
            RefreshIndicator(
              backgroundColor: ColorsRes.buttonColor,
              color: Colors.white,
              onRefresh: () async {},

              child: _buildBody(),
            ),
          ],
        ),
        appBar: AppBar(
          backgroundColor: Colors.white,
          centerTitle: _currentIndex == 0 ? false : true,
          title:
              _currentIndex == 0
                  ? Row(
                    children: [
                      Text(
                        Helper.getGreetingWithName(),
                        style: context.dropdowntext.copyWith(
                          color: Colors.black,
                          fontSize: 16,
                          fontWeight: FontWeight.w300,
                          decoration: TextDecoration.none,
                        ),
                      ),
                      Expanded(
                        child: ValueListenableBuilder(
                          valueListenable: GlobalUser.userNotifier,
                          builder: (context, value, child) {
                            return Text(
                             GlobalUser.userData?.fullName ?? 'XXXX',
                              style: context.hinttext2.copyWith(
                                color: Colors.black,
                                fontSize: 18,
                                fontWeight: FontWeight.w400,
                                decoration: TextDecoration.none,
                                overflow: TextOverflow.ellipsis
                              ),
                            );
                          }
                        ),
                      ),
                    ],
                  )
                  : false || _currentIndex == 1
                  ? CustomText(
                    text: 'My Trips',
                    fontWeight: FontWeight.w600,
                    fontSize: 20,
                  )
                  : false || _currentIndex == 2
                  ? CustomText(
                    text: 'Top Up',
                    fontWeight: FontWeight.w600,
                    fontSize: 20,
                  )
                  : false || _currentIndex == 3
                  ? CustomText(
                    text: 'Refer & Earn',
                    fontWeight: FontWeight.w600,
                    fontSize: 20,
                  )
                  : null,
          leading: Padding(
            padding: const EdgeInsets.only(left: 10.0),
            child: GestureDetector(
              onTap: () {
                _handleMenuButtonPressed();
                // context.push(RoutesConstant.SETTING_SCREEN).then((_) {});
              },
              child: ValueListenableBuilder<AdvancedDrawerValue>(
                  valueListenable: _advancedDrawerController,
                builder: (_, value, __) {
                  return AnimatedSwitcher(
                     duration: Duration(milliseconds: 250),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: value.visible ? Icon(
                        Icons.clear ,
                        key: ValueKey<bool>(value.visible),
                      ):
                      SvgPicture.asset( AppSVG.menu, height: 28, width: 28, key: ValueKey<bool>(value.visible),)

                      // SvgPicture.asset( value.visible ?AppSVG.menu: AppSvg., height: 20, width: 20, key: ValueKey<bool>(value.visible),),
                    ),
                  );
                }
              ),
            ),
          ),
          actions: [

            _currentIndex == 2 ?  Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(
              AppSVG.amountWallet,
              height: 20,
              width: 20,
              fit: BoxFit.cover,
            ),
            SizedBox(width: 5),
            ValueListenableBuilder<String>(
              valueListenable: context.read<WalletBalCubit>().walletBalanceNotifier,
              builder: (context, balance, _) {
                final displayBal = balance.split('.')[0];
                return AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: Text(
                    '₹ $displayBal',
                    key: ValueKey(balance),
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                );
              },
            )

            // BlocBuilder<WalletBalCubit,WalletBalanceState>(
            //   builder: (context,state) {
            //     if(state is WalletBalanceLoadedState) {
            //     final bal =  state.walletBalanceModel.data;
            //       return Flexible(
            //         child: CustomText(
            //         text: '₹ ${bal.toString().split('.')[0]}',
            //         fontSize: 10,
            //         fontWeight: FontWeight.w600,
            //                         ),
            //       );
            //     }
            //     return SizedBox.shrink();
            //   }
            // ),
          ],
        ),
      ):

            GestureDetector(
              onTap: () {
                context.push(RoutesConstant.NOTIFICATIONS);
              },
              child: Padding(
                padding: const EdgeInsets.only(right: 16.0),
                child: SvgPicture.asset(
                  AppSVG.notification,
                  height: 22,
                  width: 22,
                ),
              ),
            ),
          ],
        ),

        bottomNavigationBar: BottomNavigationBar(
          backgroundColor: Colors.white,
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
            _pageController.jumpToPage(index);
          },
          type: BottomNavigationBarType.fixed,
          selectedItemColor: ColorsRes.appColor,
          unselectedItemColor: Colors.grey,
          showUnselectedLabels: true,
          items: [
            BottomNavigationBarItem(
              icon: Image.asset(
                'assets/bottomNav/home.png',
                height: 22.h,
                color: _currentIndex == 0 ? ColorsRes.appColor : ColorsRes.grey,
              ),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Image.asset(
                'assets/bottomNav/route.png',
                height: 22.h,
                color: _currentIndex == 1 ? ColorsRes.appColor : ColorsRes.grey,
              ),
              label: 'My Trips',
            ),
            BottomNavigationBarItem(
              icon: Image.asset(
                'assets/bottomNav/wallet.png',
                height: 22.h,
                color: _currentIndex == 2 ? ColorsRes.appColor : ColorsRes.grey,
              ),
              label: 'Wallet',
            ),
            BottomNavigationBarItem(
              icon: Image.asset(
                'assets/bottomNav/cost.png',
                height: 22.h,
                color: _currentIndex == 3 ? ColorsRes.appColor : ColorsRes.grey,
              ),
              label: 'Refer & Earn',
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
          Icons.arrow_forward_ios,
          color: isFrom == 'Delete' ? Colors.red : context.appColor.blackColor,
          size: 16,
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
                  fontWeight: FontWeight.w600,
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
  Widget _buildBody() {
    return PageView.builder(
      controller: _pageController,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 4,
      itemBuilder: (context, index) {
        switch (index) {
          case 0:
            print("Building HomeScreen");
            return HomeScreen();
          case 1:
            return MyTripBookingScreen(showAppBar: false,);
          case 2:
            // return ReviewPayScreen();
            return MyWallet(showAppbar: false,);
          case 3:
            return ReferAndEarn(showAppbar: false,);
          default:
            return SizedBox.shrink();
        }
      },
    );

  }

  void messageShow(String msg, BottomNavCubit cubit) async {
    if (cubit.isMessageShowing) return;
    context.read<BottomNavCubit>().updateMessageShow(true);
    final snackBar = SnackBar(
      content: Text(msg),
      duration: Duration(seconds: 2),
    );
    final controller = ScaffoldMessenger.of(context).showSnackBar(snackBar);
    await controller.closed;
    context.read<BottomNavCubit>().updateMessageShow(false);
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
          Icons.arrow_forward_ios,
          color: Colors.grey,
          size: 14,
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
                  fontWeight: FontWeight.w500,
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
}
