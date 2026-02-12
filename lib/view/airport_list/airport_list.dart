import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/const/string/app_string.dart';
import '../../core/general_widgets/custom_leading_appbar.dart';
import '../../core/general_widgets/custom_text_form_field_widget.dart';
import '../../core/share_preference.dart';
import '../../core/styles/colorsRes.dart';
import '../../data/repository/api_repository.dart';
import '../../logic/authentication/auth_cubit.dart';
import '../../logic/base_state.dart';
import '../../logic/driverCounter/driver_count_cubit.dart';
import '../../provider/view_model/recent_search.dart';
import 'package:provider/provider.dart';
class AirportListScreen extends StatefulWidget {
  const AirportListScreen({super.key, required this.selectAddressType});
  final String selectAddressType;
  @override
  State<AirportListScreen> createState() => _AirportListScreenState();
}

class _AirportListScreenState extends State<AirportListScreen> {
  final ScrollController _scrollController = ScrollController();
  int pageNo = 1;
  final int perPageRecord = 20;
  String query = '';
  bool isLoading = false;
  bool hasMore = true;
  bool isSearching = false;



  @override
  void initState() {

    super.initState();
    final provider = Provider.of<RecentSearchCity>(context,listen: false);
    provider.loadRecentAirportSearches();
    final bloc = context.read<AuthCubit>();
    bloc.airportSearchController.clear();
    _scrollController.addListener(_onScroll);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<RecentSearchCity>(context, listen: false);
      provider.loadRecentAirportSearches(); // ✅ rebuilds once provider notifies
      fetchStates();
    });
  }

  void _onScroll() {
    if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 200 &&
        !isLoading &&
        hasMore) {
      pageNo++;
      fetchStates();
    }
  }


  void init()async{
    final bloc =  context.read<AuthCubit>();
    bloc.pickupController.clear();
    bloc.dropController.clear();
    bloc.initialState();
    print('bloc ${bloc.isAirportSelect}');
    SharePreference.setPickupCityName = '';
    SharePreference.setPickupCityId = '';
    SharePreference.setDropCityId = '';
    SharePreference.setDropCityName = '';

  }
  Future<void> fetchStates() async {
    setState(() {
      isLoading = true;
    });



    try {
      final pref = await  SharedPreferences.getInstance();
      final isAirport =  pref.getString('isAirPortSelect');
      print('share pref --> $isAirport');
      final list = await ApiRepository().fetchCity(pageNo.toString(), perPageRecord.toString(), query,'yes');
      if (list != null && list.isNotEmpty) {
        context.read<AuthCubit>().appendToFilteredAirportList(list);
      } else {
        if (pageNo == 1) {
          context.read<AuthCubit>().clearFilteredAirportList();
        }
        hasMore = false;
      }
    } catch (e) {
      debugPrint("Error fetching states: $e");
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  void _filterStates(String input) {

    query = input;
    pageNo = 1;
    hasMore = true;
    context.read<AuthCubit>().clearFilteredAirportList();
    setState(() {
      isSearching = true;
      isLoading = false;
    });

    fetchStates().then((_) {
      setState(() => isSearching = false);
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: ColorsRes.appColorWhite,
      appBar: CustomLeadingAppbar(
        screenName: 'Select Airport',
        showActions: false,
        backgroundColor: ColorsRes.appBackgroundColor,
        iconColor: ColorsRes.appColorBlack,
      ),
      body: _buildBody(context),
    );
  }


  Widget _buildBody(BuildContext context) {
    final bloc = context.watch<AuthCubit>();
    final provider = Provider.of<RecentSearchCity>(context);

    final isSearchEmpty = bloc.airportSearchController.text.isEmpty;
    final hasRecentSearches = provider.recentAirportSearches.isNotEmpty;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
          child: SizedBox(
            height: 50.h,
            child: CustomTextFormFieldWidget(
                onChanged: _filterStates,
                controller: bloc.airportSearchController,
              maxLines: 1,
                              maxLength: 50,
                              prefix: Icon(Icons.location_on_outlined, size: 24, color: Colors.black),
                              suffix: isSearching
                                  ? Padding(
                                padding: const EdgeInsets.all(15.0),
                                child: SizedBox(
                                  height: 8,
                                  width: 8,
                                  child: CircularProgressIndicator(strokeWidth: 2,color: Colors.grey,),
                                ),
                              )
                                  : null,
              hintText: AppString.enterCity,
                              hintStyleColor: Colors.grey,
                              keyBoardType: TextInputType.text,
                              filledColor: ColorsRes.offDarkWhite,
                              filled: true,

            ),
          ),
        ),
        if (provider.recentAirportSearches.isNotEmpty)
          _buildRecentSearchList(provider, bloc),

        // 🔹 API City List — takes remaining space
        Expanded(child: _buildCityList(bloc)),
      ],
    );
  }

  Widget _buildCityList(AuthCubit bloc) {
    final driverCubit = context.read<DriverContCubit>();
    final authCubit = context.read<AuthCubit>();
    if (!isLoading && bloc.airportfilteredCityList.isEmpty && query.isNotEmpty) {
      return const Center(
        child: Text(
          'No Airports found',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500,color: Colors.grey),
        ),
      );
    }
    return ListView.builder(
      controller: _scrollController,
      itemCount: bloc.airportfilteredCityList.length + (hasMore ? 1 : 0),
      itemBuilder: (context, index) {
        if (index < bloc.airportfilteredCityList.length) {
          final city = bloc.airportfilteredCityList[index];
          print('airport city List is $city');
          return GestureDetector(
            onTap: () async {
              final selectedCity = {
                'id': city.id,
                'cityName': city.cityName,
              };

              // Add to recent search
              await Provider.of<RecentSearchCity>(context, listen: false)
                  .addRecentAirportSearch(selectedCity);


              if (authCubit.selectedAirportOption == AirportOption.pickup) {
                driverCubit.updateDriverPickupLocation(
                    city.cityName.toString());
                SharePreference.setAirportId = city.id ?? 'N/A';
                bloc.updatePickupCityName(city.cityName ?? '', city.id ?? '');


              } else if (authCubit.selectedAirportOption == AirportOption.drop) {
                driverCubit.updateDriverDropLocation(
                    city.cityName.toString());

                bloc.updateDropCityName(city.cityName ?? '', city.id ?? '');

                SharePreference.setAirportId = city.id ?? 'N/A';
              }



              else {
                SharePreference.setAirportId = city.id ?? 'N/A';
                // bloc.updateCityName(city.cityName ?? '', city.id ?? '');
              }

              context.pop();
            },
            child: Container(
              height: 45.0,
              margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 16),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,


              ),
              child: Row(
                children: [
                  Icon(Icons.local_airport_outlined, color: ColorsRes.appColor, size: 20),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      city.cityName ?? '',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: ColorsRes.appColorBlack,
                      ),
                    ),
                  ),
                  const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.black),
                ],
              ),
            ),
          );
        } else {
          return (isLoading && isSearching == false)
              ? Padding(
            padding: const EdgeInsets.only(top:30),
            child: const Center(child: CircularProgressIndicator()),
          )
              : const SizedBox.shrink();
        }
      },
    );
  }
  Widget _buildRecentSearchList(RecentSearchCity provider, AuthCubit bloc) {
    final driverCubit = context.read<DriverContCubit>();
    final authCubit = context.read<AuthCubit>();
    if (provider.recentAirportSearches.isEmpty) {
      return const SizedBox.shrink();
    }

    final size = MediaQuery.of(context).size;
    final recentList = provider.recentAirportSearches.take(10).toList();
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with Clear button
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Recent Searches',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              TextButton(
                onPressed: () async {
                  provider.recentAirportSearches.clear();
                  await provider.clearRecentAirportSearches();
                  setState(() {});
                },
                child: Text(
                  'Clear',
                  style: TextStyle(
                    color: ColorsRes.appColorBlue,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),

          // Recent search chips
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: provider.recentAirportSearches.take(10).map((city) {
              return GestureDetector(
                onTap: () {
                  if (authCubit.selectedAirportOption == AirportOption.pickup) {
                    SharePreference.setAirportId = city['id'] ?? 'N/A';
                    bloc.updatePickupCityName(
                        city['cityName'] ?? '', city['id'] ?? '');
                    driverCubit.updateDriverPickupLocation(
                        city['cityName'].toString());
                  } else if (authCubit.selectedAirportOption == AirportOption.drop) {
                    SharePreference.setAirportId = city['id'] ?? 'N/A';
                    bloc.updateDropCityName(
                        city['cityName'] ?? '', city['id'] ?? '');
                    driverCubit.updateDriverDropLocation(
                        city['cityName'].toString());
                  }

                  SharePreference.setAirportId = city['id'] ?? 'N/A';
                  context.pop();
                },
                child: Container(
                  width: size.width * 0.43,
                  padding:
                  const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.grey, width: 0.7),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.2),
                        blurRadius: 3,
                        offset: const Offset(1, 1),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.history, size: 18, color: Colors.grey),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          city['cityName'] ?? '',
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }


}


class Destination {
  TextEditingController controller;
  String? cityId;

  Destination({required this.controller, this.cityId});
}

