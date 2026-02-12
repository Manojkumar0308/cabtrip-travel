// @override
// Widget build(BuildContext context) {
//   return Scaffold(
//    // backgroundColor: ColorsRes.offDarkWhite,
//     body: BlocBuilder<HomeCubit, BaseState>(
//       builder: (context, state) {
//         final bloc = context.read<HomeCubit>();
//         return SingleChildScrollView(
//           child: Column(
//             children: [
//               Gap(15.h),
//               /// Banner Carousel
//               CarouselSlider.builder(
//                 itemCount: bloc.bannerList.length,
//                 itemBuilder: (context, index, realIdx) {
//                   final banner = bloc.bannerList[index];
//                   return ClipRRect(
//                     borderRadius: BorderRadius.circular(12),
//                     child: InkWell(
//                       onTap: () {
//                       },
//                       child: Image.asset(
//                         banner.image ?? '',
//                         fit: BoxFit.fill,
//                         width: double.infinity,
//                       ),
//                     ),
//                   );
//                 },
//                 options: CarouselOptions(
//                   height: MediaQuery.of(context).size.width * 9 / 19,
//                   autoPlay: bloc.bannerList.length > 1,
//                   enlargeCenterPage: bloc.bannerList.length > 1,
//                   viewportFraction: 0.95,
//                   aspectRatio: 16 / 9,
//                   autoPlayInterval: const Duration(seconds: 10),
//                   autoPlayAnimationDuration:
//                   const Duration(milliseconds: 1000),
//                   enableInfiniteScroll: bloc.bannerList.length > 1,
//                   onPageChanged: (index, reason) {
//                     bloc.changePosition(index);
//                   },
//                 ),
//               ),
//               Gap(16.h),
//               /// Tab + Select Cards
//               _buildTabBar(context),
//               /// Tab Content
//               SizedBox(
//                 height: MediaQuery.sizeOf(context).height,
//                 child: TabBarView(
//                   controller: _tabController,
//                   children: [
//
//                     // Outstation Tab
//                     OutstationScreen(tripType: selectedType),
//                     // Local Rental Tab
//                     selectedType == 'Airport Transfer'
//                         ? AirportTransferWidgets()
//                         : LocalPackagesWidgets(),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         );
//       },
//     ),
//   );
// }

/// Outstation Select Card
// if (_tabController.index == 0 && selectedIndex == 0)
//
//
//
// /// Local Rental Select Card
// if (_tabController.index == 1 && selectedIndex == 1)
//   SelectRentalOutstationCard(
//     selectTypeList: selectLocalRental,
//     onChanged: (value) async {
//       final pref = await  SharedPreferences.getInstance();
//
//       authCubit.localRentalSelectedType(value, value =='Airport Transfer'?'yes':'no');
//
//
//       print('selected type is ${authCubit.selectedType} and isAirport status ${authCubit.isAirportSelect}');
//       setState(() {
//         SharePreference.setTripType= '';
//         selectedType = value;
//         SharePreference.setTripType = selectedType.toString();
//         // selectedIndex = null; // close after selection
//         final isAirport=   pref.setString('isAirPortSelect', authCubit.isAirportSelect.toString());
//         print('Shared pref value --> $isAirport');
//       });
//     },
//   ),