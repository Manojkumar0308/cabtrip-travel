import 'package:customer/core/styles/colorsRes.dart';
import 'package:customer/core/general_widgets/custom_appbar.dart';
import 'package:customer/core/toast_helper.dart';
import 'package:customer/provider/data/global_data/global_user_data.dart';
import 'package:customer/view/bookings/my_trip/booking_ride_card_widgets.dart';
import 'package:customer/view/bookings/my_trip/my_trip_loader.dart';
import 'package:customer/view/home/driver/rating_stars_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../utils/headings.dart';
import '../../home/widgets/cancel_ride.dart';
import '../../rating/bloc/rating_cubit.dart';
import '../../rating/bloc/rating_states.dart';
import 'bloc/cubit/my_trip_cubit.dart';

import 'bloc/states/my_trip_states.dart';

class MyTripBookingScreen extends StatefulWidget {
  const MyTripBookingScreen({super.key, required this.showAppBar,this.fromNotification = false,});

  final bool showAppBar;
  final bool fromNotification;
  @override
  State<MyTripBookingScreen> createState() => _MyTripBookingScreenState();
}

class _MyTripBookingScreenState extends State<MyTripBookingScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late MyTripCubit tripCubit;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    tripCubit = context.read<MyTripCubit>();
    _tabController = TabController(length: 4, vsync: this);
    print('from Notification value ${widget.fromNotification}');
    tripCubit.loadTripsForTab(
      TripTabType.newTrip,
      GlobalUser.userData?.id ?? '',
      isInitial: true,
    );

    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) {
        final tabType = TripTabType.values[_tabController.index];
        tripCubit.loadTripsForTab(
          tabType,
          GlobalUser.userData?.id ?? '',
          isInitial: true,
        );
      }
    });

    _scrollController.addListener(() async {
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 100) {
        if (!tripCubit.hasMoreData) {

        }

        final tabType = TripTabType.values[_tabController.index];
        bool hasData = await tripCubit.getTrips(
          GlobalUser.userData?.id ?? '',
          tripCubit.getStatusFromTab(tabType),
          isInitial: false,
        );

        if (!hasData) {

        }
      }
    });
  }

  Future<void> makePhoneCall(String phoneNumber) async {
    final Uri callUri = Uri(scheme: 'tel', path: phoneNumber);
    if (await canLaunchUrl(callUri)) {
      await launchUrl(callUri);
    } else {
      throw 'Could not launch $phoneNumber';
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  Widget _buildTripList(TripTabType tabType) {
    return BlocBuilder<MyTripCubit, MyTripState>(
      builder: (context, state) {
        if (state is MyTripLoadingState && tripCubit.allTrips.isEmpty) {
          final data = state.tripModel;

          final loadData = data?.data?.length ?? 1;

          print('load data length $loadData');
          return ListView.builder(
            shrinkWrap: true,
            itemCount: 10,
            itemBuilder: (_, index) => MyTripLoader(),
          );
        }

        if (state is MyTripErrorState) {
          return Center(
            child: Column(
              children: [
                Image.asset('assets/images/failure_dialog_wallet.png',  height: 140,
                  width: 140,),
                CustomText(
                  text: state.message,
                  color: Colors.red,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ],
            ),
          );
        }

        final trips = tripCubit.allTrips;

        if (trips.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/images/out-of-stock.png',
                  height: 140,
                  width: 140,
                ),
                CustomText(
                  text: "No record available",
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ],
            ),
          );
        }
        if (state is MyTripLoadedState) {
          return RefreshIndicator(
            backgroundColor: ColorsRes.buttonColor,
            color: Colors.white,
            onRefresh: () async {
              await tripCubit.refreshTrips(
                GlobalUser.userData?.id ?? '',
                tripCubit.getStatusFromTab(tabType),
              );
            },
            child: BlocBuilder<RatingCubit, RatingState>(
              builder: (context,state) {
                return ListView.builder(
                  controller: _scrollController,
                  itemCount: trips.length + 1,
                  itemBuilder: (context, index) {
                    if (index < trips.length) {
                      final trip = trips[index];
                      final bool isRated = state.ratedBookings.contains(
                        trip.bookingId,
                      );
                      return BookedRideCard(
                        bookingId: trip.bookingId ?? '',
                        bookingCode: trip.bookingCode ?? 'N/A',
                        pickupDate: trip.pickupOn ?? 'N/A',
                        fromCity: trip.pickupAddress ?? 'N/A',
                        toCity: trip.dropAddress ?? 'N/A',
                        tripType: trip.tripType ?? 'N/A',
                        routes: 'N/A',
                        price: trip.amount ?? 'N/A',
                        onPressed: () {},
                        buttonName: _getButtonName(tabType),
                        isShowButton: _showButton(tabType),
                        isRated: isRated,
                        isRoute: false,
                        isOngoing: tabType == TripTabType.ongoing,
                        isShowViewButton: true,
                        btn2: 'View',
                        distance: 'N/A',
                        tabType: tabType, imageUrl: trip.image ?? '', vehicleType: trip.vehicle ?? 'N/A', cancelTrip: () {

                          final bookId = trip.bookingId ?? 'N/A';
                          print('cancel Ride booking Id ${bookId}');
                        showCancelRideDialog(context, bookId);
                      }, call: () {
                          if(trip.vendorMobile!=null && trip.vendorMobile!.isNotEmpty ) {
                            makePhoneCall('+91${trip.vendorMobile}');
                          }else{
                            showErrorToast(context, 'No number available to call.');
                          }
                      }, rating: trip.rating ?? '0.0',
                      );
                    } else {
                      return tripCubit.hasMoreData
                          ? Padding(
                            padding: EdgeInsets.all(16),
                            child: Center(
                              child: Container(
                                width: 35,
                                height: 35,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: ColorsRes.buttonColor,
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: CircularProgressIndicator(
                                    strokeWidth: 3,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          )
                          : const SizedBox.shrink();
                    }
                  },
                );
              }
            ),
          );
        }
        return SizedBox.shrink();
      },
    );
  }

  String _getButtonName(TripTabType type) {
    switch (type) {
      case TripTabType.newTrip:
        return 'Cancel Trip';
      case TripTabType.ongoing:
        return 'Call';
      case TripTabType.completed:
        return 'Invoice';
      case TripTabType.cancelled:
        return '';
    }
  }

  bool _showButton(TripTabType type) {
    return type != TripTabType.cancelled;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:
          widget.showAppBar
              ? CustomAppbar(screenName: 'My Trips', showActions: true,fromNotification: widget.fromNotification,)
              : null,
      body: Column(
        children: [
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(13),
              color: const Color(0xFFECECEC),
            ),
            child: TabBar(
              labelPadding: EdgeInsets.zero,
              indicatorWeight: 0,

              controller: _tabController,

              dividerColor: Colors.transparent,
              indicator: BoxDecoration(color: ColorsRes.buttonColor),
              labelColor: Colors.black,
              unselectedLabelColor: Colors.grey,
              indicatorSize: TabBarIndicatorSize.tab,
              tabs: const [
                Tab(text: "New"),
                Tab(text: "Ongoing"),
                Tab(text: "Completed"),
                Tab(text: "Cancelled"),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildTripList(TripTabType.newTrip),
                _buildTripList(TripTabType.ongoing),
                _buildTripList(TripTabType.completed),
                _buildTripList(TripTabType.cancelled),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
