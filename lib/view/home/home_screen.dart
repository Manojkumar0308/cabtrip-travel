import 'package:carousel_slider_plus/carousel_slider_plus.dart';
import 'package:customer/core/const/string/app_string.dart';
import 'package:customer/core/extensions/style_extension.dart';
import 'package:customer/core/share_preference.dart';
import 'package:customer/core/styles/colorsRes.dart';
import 'package:customer/logic/authentication/auth_cubit.dart';
import 'package:customer/logic/base_state.dart';
import 'package:customer/logic/home/home_cubit.dart';
import 'package:customer/provider/data/global_data/global_user_data.dart';
import 'package:customer/provider/view_model/category_view_model.dart';

import 'package:customer/view/home/widgets/outstation_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import '../../logic/radio_cubit.dart';
import '../../provider/view_model/create_booking_view_model.dart';
import '../rating/view/submit_rating.dart';
import 'local_rental/airpost_transafer.dart';
import 'local_rental/local_packages.dart';
import 'package:flutter/cupertino.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  late TabController _tabController;

  final List<String> selectLocalRental = ['Local Packages', 'Airport Transfer'];
  String? selectedTypeRental = 'Local Packages';
  final List<String> selectOutstationList = ['One way', 'Round trip'];
  String? selectedType = 'One way';
  int selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(_handleTabChange);
    // if(GlobalUser.userData?.bookingId =="" && GlobalUser.userData?.bookingId==null){
    //
    //
    // }else{
    //   showDialog(context: context, builder: (_)=>SubmitRatingDialog());
    // }
  }

  void _handleTabChange() {
    if (_tabController.indexIsChanging) return;
    setState(() {
      selectedIndex = _tabController.index;
    });
    context.read<HomeCubit>().setChangeTab(_tabController.index);
    context.read<AuthCubit>().initialState();
    final provider = Provider.of<CreateBookingViewModel>(
      context,
      listen: false,
    );
    final vehicleController = Provider.of<CategoryViewModel>(
      context,
      listen: false,
    );
    provider.selectedPackages.text = '';
    vehicleController.categoryControllerLocal.text = "";
  }

  @override
  void dispose() {
    _tabController.removeListener(_handleTabChange);
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<HomeCubit, BaseState>(
        builder: (context, state) {
          final bloc = context.watch<HomeCubit>();

          return SafeArea(
            child: Column(
              children: [
                /// Banner (Carousel)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: CarouselSlider.builder(
                    itemCount: bloc.bannerList.length,
                    itemBuilder: (context, index, realIdx) {
                      final banner = bloc.bannerList[index];
                      return ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: InkWell(
                          onTap: () {},
                          child:
                              banner.isAsset
                                  ? Image.asset(
                                    banner.image ?? '',
                                    fit: BoxFit.fill,
                                    width: double.infinity,
                                  )
                                  : Image.network(
                                    banner.image ?? '',
                                    fit: BoxFit.fill,
                                    width: double.infinity,
                                    errorBuilder:
                                        (context, error, stackTrace) =>
                                            const Icon(
                                              Icons.broken_image,
                                              size: 50,
                                              color: Colors.grey,
                                            ),
                                    loadingBuilder: (
                                      context,
                                      child,
                                      loadingProgress,
                                    ) {
                                      if (loadingProgress == null) return child;
                                      return Shimmer.fromColors(
                                        baseColor: Colors.grey.shade300,
                                        highlightColor: Colors.grey.shade100,
                                        child: Container(
                                          width: double.infinity,
                                          height: 100,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              15,
                                            ),
                                            color: Colors.grey,
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                        ),
                      );
                    },
                    options: CarouselOptions(
                      height: MediaQuery.of(context).size.width * 9 / 19,
                      autoPlay: bloc.bannerList.length > 1,
                      enlargeCenterPage: bloc.bannerList.length > 1,
                      viewportFraction: 0.95,
                      aspectRatio: 16 / 9,
                      autoPlayInterval: const Duration(seconds: 5),
                      autoPlayAnimationDuration: const Duration(
                        milliseconds: 1000,
                      ),
                      enableInfiniteScroll: bloc.bannerList.length > 1,
                      onPageChanged: (index, reason) {
                        bloc.changePosition(index);
                      },
                    ),
                  ),
                ),

                /// Tab Bar
                BlocBuilder<RadioCubit, BaseState>(
                  builder: (context, state) {
                    return _buildTabBar(context);
                  },
                ),

                /// Tab View
                Expanded(
                  child: TabBarView(
                    controller: _tabController,
                    children: [
                      OutstationScreen(
                        tripType: context.read<RadioCubit>().selectedTripType,
                      ),
                      BlocBuilder<RadioCubit, BaseState>(
                        builder: (context, state) {
                          final cubit = context.watch<RadioCubit>();
                          return cubit.selectedRental == 'Local Packages'
                              ? LocalPackagesWidgets()
                              : AirportTransferWidgets();
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildTabBar(BuildContext context) {
    final provider = Provider.of<CategoryViewModel>(context);
    final createBookingProvider = Provider.of<CreateBookingViewModel>(context);
    final authCubit = context.read<AuthCubit>();
    final radioCubit = context.read<RadioCubit>();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment:
            selectedIndex == 0
                ? CrossAxisAlignment.start
                : CrossAxisAlignment.end,
        children: [
          Container(
            decoration: BoxDecoration(
              color: ColorsRes.lightGrey.withOpacity(0.4),
              borderRadius: BorderRadius.circular(30),
            ),
            child: TabBar(
              controller: _tabController,
              indicator: BoxDecoration(
                color: ColorsRes.buttonColor,
                borderRadius: BorderRadius.circular(30),
              ),
              labelColor: Colors.black,
              unselectedLabelColor: ColorsRes.appColorBlack,
              labelStyle: context.bodyTxtStyle.copyWith(
                fontWeight: FontWeight.normal,
              ),
              unselectedLabelStyle: context.bodyTxtStyle,
              indicatorWeight: 0,
              dividerColor: Colors.transparent,
              indicatorSize: TabBarIndicatorSize.tab,
              tabs: [
                Tab(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(AppString.outstation),
                      SizedBox(width: 10),
                      InkWell(
                        onTap:
                            () => setState(() {
                              selectedIndex = 0;
                              SharePreference.setPackageId = '';
                              createBookingProvider.selectedPackages.text = '';

                              SharePreference.setTripType = '';
                              provider.categoryControllerOutstationOneway.text =
                                  '';
                              authCubit.initialState();
                            }),
                        child: const Icon(Icons.arrow_forward_ios, size: 14),
                      ),
                    ],
                  ),
                ),
                Tab(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(AppString.localRental),
                      SizedBox(width: 10),
                      InkWell(
                        onTap:
                            () => setState(() {
                              SharePreference.setPackageId = '';
                              createBookingProvider.selectedPackages.text = '';
                              SharePreference.setTripType = '';
                              provider.categoryControllerOutstationOneway.text =
                                  '';
                              authCubit.initialState();
                              selectedIndex = 1;
                            }),
                        child: const Icon(Icons.arrow_forward_ios, size: 14),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),

          /// Conditional Radio Buttons
          selectedIndex == 0
              ? Row(
                children:
                    selectOutstationList.map((type) {
                      return Row(
                        children: [
                          Transform.scale(
                            scale: 1.2,
                            child: Radio<String>(
                              activeColor: ColorsRes.buttonColor,
                              value: type,
                              groupValue: radioCubit.selectedTripType,
                              onChanged: (value) {
                                SharePreference.setPackageId = '';
                                createBookingProvider.selectedPackages.text =
                                    '';
                                SharePreference.setTripType = '';
                                provider
                                    .categoryControllerOutstationOneway
                                    .text = '';
                                authCubit.initialState();
                                radioCubit.changeTripType(value!);
                                SharePreference.setTripType =
                                    value.toLowerCase();
                                print(SharePreference.tripType);
                              },
                            ),
                          ),
                          Text(type),
                        ],
                      );
                    }).toList(),
              )
              : Row(
                children:
                    selectLocalRental.map((rental) {
                      return Row(
                        children: [
                          Transform.scale(
                            scale: 1.2,
                            child: Radio<String>(
                              activeColor: ColorsRes.buttonColor,
                              value: rental,
                              groupValue: radioCubit.selectedRental,
                              onChanged: (value) {
                                authCubit.initialState();
                                provider.categoryControllerAirport.text = '';
                                provider
                                    .categoryControllerOutstationOneway
                                    .text = '';
                                SharePreference.setPackageId = '';
                                createBookingProvider.selectedPackages.text =
                                    '';
                                provider.selectedVehicleId = '';
                                provider.categoryControllerLocal.text = '';
                                radioCubit.changeRental(value!);
                                SharePreference.setTripType =
                                    value == 'Local Packages'
                                        ? 'local'
                                        : 'airport';
                                print(
                                  'isAirport ---> ${SharePreference.tripType}',
                                );
                                if (value == 'Airport Transfer') {
                                  SharePreference.setTripMode = 'pickup';
                                  authCubit.selectedAirportOption =
                                      AirportOption.pickup;
                                }
                              },
                            ),
                          ),
                          Text(rental),
                        ],
                      );
                    }).toList(),
              ),
        ],
      ),
    );
  }
}
