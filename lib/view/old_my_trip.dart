// import 'package:customer/core/styles/colorsRes.dart';
// import 'package:customer/core/general_widgets/custom_appbar.dart';
// import 'package:customer/provider/data/global_data/global_user_data.dart';
// import 'package:customer/view/bookings/my_trip/booking_ride_card_widgets.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'bloc/cubit/my_trip_cubit.dart';
//
// class MyTripBookingScreen extends StatefulWidget {
//   const MyTripBookingScreen({super.key, required this.showAppBar});
//
//   final bool showAppBar;
//
//   @override
//   State<MyTripBookingScreen> createState() => _MyTripBookingScreenState();
// }
//
// class _MyTripBookingScreenState extends State<MyTripBookingScreen>
//     with SingleTickerProviderStateMixin {
//   late TabController _tabController;
//
//   @override
//   void initState() {
//     final cubit = context.read<MyTripCubit>();
//     super.initState();
//     _tabController = TabController(length: 4, vsync: this);
//     cubit.loadTripsForTab(
//       TripTabType.newTrip,
//       GlobalUser.userData?.id ?? 'N/A',
//       isInitial: true,
//     );
//   }
//
//   @override
//   void dispose() {
//     _tabController.dispose();
//     super.dispose();
//   }
//
//   Widget buildStaticTab(TripTabType tabType) {
//     return SingleChildScrollView(
//       child: Column(
//         children: List.generate(5, (index) {
//           switch (tabType) {
//             case TripTabType.newTrip:
//               return BookedRideCard(
//                 bookingId: "ID1234514672",
//                 pickupDate: "Tomorrow, 25 Mar 07:30 AM",
//                 fromCity: "Lucknow, Uttar Pradesh",
//                 toCity: "Noida, Uttar Pradesh",
//                 tripType: "OutStation",
//                 routes: 'Delhi/Mumbai/Agra',
//                 price: "2344",
//                 onPressed: () {},
//                 buttonName: 'Cancel Trip',
//                 isShowButton: true,
//                 isRated: false,
//                 isRoute: true,
//                 isOngoing: false,
//                 isShowViewButton: true,
//                 btn2: 'View',
//                 distance: '345',
//                 tabType: tabType,
//               );
//             case TripTabType.ongoing:
//               return BookedRideCard(
//                 bookingId: "ID1234514672",
//                 pickupDate: "Tomorrow, 25 Mar 07:30 AM",
//                 fromCity: "Lucknow, Uttar Pradesh",
//                 toCity: "Noida, Uttar Pradesh",
//                 tripType: "OutStation",
//                 routes: 'Delhi/Mumbai/Agra',
//                 price: "2344",
//                 onPressed: () {},
//                 buttonName: 'Cancel Trip',
//                 isShowButton: true,
//                 isRoute: true,
//                 isOngoing: true,
//                 isRateUs: true,
//                 btn2: 'Call',
//                 distance: '356',
//                 tabType: tabType,
//               );
//             case TripTabType.completed:
//               return BookedRideCard(
//                 bookingId: "ID1234514672",
//                 pickupDate: "Tomorrow, 25 Mar 07:30 AM",
//                 fromCity: "Lucknow, Uttar Pradesh",
//                 toCity: "Noida, Uttar Pradesh",
//                 tripType: "OutStation",
//                 routes: 'Delhi/Mumbai/Agra',
//                 price: "2344",
//                 onPressed: () {},
//                 buttonName: 'Invoice',
//                 isShowButton: true,
//                 isCompleted: true,
//                 isRated: index == 2,
//                 isRoute: false,
//                 isOngoing: false,
//                 isShowViewButton: true,
//                 btn2: index == 2 ? 'Rated' : 'Rate us',
//                 distance: '654',
//                 tabType: tabType,
//               );
//             case TripTabType.cancelled:
//               return BookedRideCard(
//                 bookingId: "ID1234514672",
//                 pickupDate: "Tomorrow, 25 Mar 07:30 AM",
//                 fromCity: "Lucknow, Uttar Pradesh",
//                 toCity: "Noida, Uttar Pradesh",
//                 tripType: "OutStation",
//                 routes: 'Delhi/Mumbai/Agra',
//                 price: "2344",
//                 onPressed: () {},
//                 buttonName: '',
//                 isShowButton: false,
//                 isRoute: false,
//                 isOngoing: false,
//                 isShowViewButton: false,
//                 btn2: '',
//                 distance: '546',
//                 tabType: tabType,
//               );
//           }
//         }),
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar:
//           widget.showAppBar
//               ? CustomAppbar(screenName: 'My Trips', showActions: true)
//               : null,
//       body: Column(
//         children: [
//           Container(
//             margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(13),
//               color: const Color(0xFFECECEC),
//             ),
//             child: TabBar(
//               indicatorPadding: const EdgeInsets.symmetric(
//                 horizontal: 0,
//                 vertical: 0,
//               ),
//               dividerHeight: 10,
//               labelPadding: EdgeInsets.zero,
//               padding: EdgeInsets.zero,
//               dividerColor: Colors.transparent,
//               controller: _tabController,
//               indicator: BoxDecoration(
//                 color: ColorsRes.buttonColor,
//                 borderRadius: BorderRadius.circular(13),
//               ),
//               labelColor: Colors.black,
//               unselectedLabelColor: Colors.grey,
//               indicatorSize: TabBarIndicatorSize.tab,
//               tabs: const [
//                 Tab(text: "New"),
//                 Tab(text: "Ongoing"),
//                 Tab(text: "Completed"),
//                 Tab(text: "Cancel"),
//               ],
//             ),
//           ),
//           Expanded(
//             child: TabBarView(
//               controller: _tabController,
//               children: [
//                 buildStaticTab(TripTabType.newTrip),
//                 buildStaticTab(TripTabType.ongoing),
//                 buildStaticTab(TripTabType.completed),
//                 buildStaticTab(TripTabType.cancelled),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
