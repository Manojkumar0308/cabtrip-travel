import 'package:customer/core/const/string/app_string.dart';
import 'package:customer/core/general_widgets/custom_leading_appbar.dart';
import 'package:customer/core/general_widgets/custom_text_form_field_widget.dart';
import 'package:customer/core/share_preference.dart';
import 'package:customer/core/styles/colorsRes.dart';
import 'package:customer/data/repository/api_repository.dart';
import 'package:customer/logic/authentication/auth_cubit.dart';
import 'package:customer/logic/base_state.dart';
import 'package:customer/logic/driverCounter/driver_count_cubit.dart';
import 'package:customer/view/profile/widgets/city_loader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../provider/view_model/recent_search.dart';
import 'package:provider/provider.dart';

import '../../../utils/headings.dart';

class CityScreen extends StatefulWidget {
  final String selectAddressType;

  const CityScreen({super.key, required this.selectAddressType});

  @override
  State<CityScreen> createState() => _CityScreenState();
}

class _CityScreenState extends State<CityScreen> {
  final ScrollController _scrollController = ScrollController();
  int pageNo = 1;
  final int perPageRecord = 20;
  String query = '';
  bool isLoading = false;
  bool hasMore = true;
  bool isSearching = false;

  List<String> recentSearches = [];

  @override
  void initState() {
    print(
      '🧭 CityScreen opened with selectAddressType => ${widget.selectAddressType}',
    );
    super.initState();
    final provider = Provider.of<RecentSearchCity>(context, listen: false);
    provider.loadRecentSearches();
    _scrollController.addListener(_onScroll);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      fetchStates();
    });
  }
 Future<void> onrefresh()async{
   final provider = Provider.of<RecentSearchCity>(context, listen: false);
  await provider.loadRecentSearches();
   _scrollController.addListener(_onScroll);

   WidgetsBinding.instance.addPostFrameCallback((_) async{
    await fetchStates();
   });
 }
  bool isFetching = false;

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200 &&
        !isLoading &&
        hasMore &&
        !isFetching) {

      isFetching = true;   // prevent double calls
      pageNo++;
      fetchStates().then((_) => isFetching = false);
    }
  }

  void init() async {
    final bloc = context.read<AuthCubit>();
    SharePreference.setDropCityName ='';
    SharePreference.setPickupCityName='';
    bloc.initialState();
    print('bloc ${bloc.isAirportSelect}');
  }

  Future<void> fetchStates() async {
    if (!mounted) return;
    setState(() {
      isLoading = true;
    });

    try {
      final pref = await SharedPreferences.getInstance();
      final isAirport = pref.getString('isAirPortSelect');
      print('share pref --> $isAirport');
      final list = await ApiRepository().fetchCity(
        pageNo.toString(),
        perPageRecord.toString(),
        query,
        'no',
      );
      if (list != null && list.isNotEmpty) {
        context.read<AuthCubit>().appendToFilteredStateList(list);
      } else {
        if (pageNo == 1) {
          context.read<AuthCubit>().clearFilteredStateList();
        }
        hasMore = false;
      }
    } catch (e) {
      debugPrint("Error fetching states: $e");
    } finally {
      if (!mounted) return;
      setState(() {
        isLoading = false;
      });
    }
  }

  void _filterStates(String input) {
    query = input;
    pageNo = 1;
    hasMore = true;
    context.read<AuthCubit>().clearFilteredStateList();
    setState(() {
      isSearching = true;
      isLoading = false;
    });

    fetchStates().then((_) {
      isSearching = false;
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
      resizeToAvoidBottomInset: true,
      appBar: CustomLeadingAppbar(
        screenName: AppString.selectCity,
        showActions: false,
        backgroundColor: ColorsRes.appBackgroundColor,
        iconColor: ColorsRes.appColorBlack,
      ),
      body: RefreshIndicator(
          backgroundColor: ColorsRes.buttonColor,
          color: Colors.white,
          onRefresh: onrefresh,
      child: _buildBody(context)),
    );
  }

  Widget _buildBody(BuildContext context) {
    final provider = Provider.of<RecentSearchCity>(context);
    return BlocBuilder<AuthCubit, BaseState>(
      builder: (context, state) {
        final bloc = context.read<AuthCubit>();
        final isSearchEmpty = bloc.cityController.text.isEmpty;
        final hasRecentSearches = provider.recentSearches.isNotEmpty;
        return ListView(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 10.0,
              ),
              child: SizedBox(
                height: 50.h,
                child: CustomTextFormFieldWidget(
                  onChanged: _filterStates,
                  controller: bloc.cityController,
                  maxLines: 1,
                  maxLength: 50,
                  prefix: Icon(
                    Icons.location_on_outlined,
                    size: 24,
                    color: Colors.black,
                  ),
                  suffix:
                      isSearching
                          ? Padding(
                            padding: const EdgeInsets.all(15.0),
                            child: SizedBox(
                              height: 8,
                              width: 8,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.grey,
                              ),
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
            provider.recentSearches.isNotEmpty
                ? Visibility(
              visible: bloc.cityController.text.isEmpty ? true:false,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomText(
                          text: 'Recent Searches',
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                        TextButton(
                          onPressed: () {
                            provider.recentSearches.clear();
                            setState(() {});
                          },
                          child: CustomText(
                            text: 'Clear',
                            fontWeight: FontWeight.w600,
                            fontSize: 12,
                            color: ColorsRes.appColorBlue,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
                : SizedBox.shrink(),
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: SizedBox(
                width: double.infinity,
                child: Visibility(
                  visible:provider.recentSearches.isNotEmpty && bloc.cityController.text.isEmpty ? true:false,
                  child: _buildRecentSearchList(
                    provider,
                    bloc,
                    widget.selectAddressType,
                  ),
                ),
              ),
            ),
            _buildCityList(bloc, widget.selectAddressType),
          ],
        );
      },
    );
  }

  Widget _buildCityList(AuthCubit bloc, String addressType) {
    SharePreference.setPickupCityName = '';
    SharePreference.setPickupCityId ='';
    final driverCubit = context.read<DriverContCubit>();
    final authCubit = context.read<AuthCubit>();
    if (!isLoading && bloc.filteredCityList.isEmpty && query.isNotEmpty) {
      return const Center(
        child: Text(
          'No city found',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Colors.grey,
          ),
        ),
      );
    }
    return (isLoading && pageNo == 1)
        ? ListView.builder(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemCount: 10,
          itemBuilder: (context, index) {
            return CityScreenLoader();
          },
        )
        : ListView.builder(
          shrinkWrap: true,
          controller: _scrollController,
          itemCount: bloc.filteredCityList.length + (hasMore ? 1 : 0),
          itemBuilder: (context, index) {

            if (index < bloc.filteredCityList.length) {
              final city = bloc.filteredCityList[index];
              return GestureDetector(
                onTap: () async {
                  SharePreference.setPickupCityName = '';
                  SharePreference.setDropCityName = '';
                  driverCubit.pickupAirportCity= '';
                  driverCubit.dropAirportCity= '';
                  SharePreference.setPickupCityId ='';

                  final selectedCity = {
                    'id': city.id,
                    'cityName': city.cityName,
                    'location': city.location,
                  };
 print('selected city $selectedCity');
                  // Add to recent search
                  await Provider.of<RecentSearchCity>(
                    context,
                    listen: false,
                  ).addRecentSearch(selectedCity);

                  print('select Adrress Tpe is ${widget.selectAddressType}');
                  if (addressType == 'pickupCity') {
                    driverCubit.updateDriverPickupLocation(
                      city.location.toString(),
                    );

                    setState(() {
                      SharePreference.setCityName =  city.location.toString();
                      SharePreference.setCityId = city.id.toString();
                      SharePreference.setPickupCityName =
                          city.location.toString();
                      SharePreference.setPickupCityId = city.id.toString();
                      print(
                        '✅ Pickup City Set: ${SharePreference.getPickupCityName}',
                      );

                     driverCubit.pickupAirportCity= SharePreference.getPickupCityName;
                      SharePreference.setAirportCityId =city.id.toString();
                    });
                  } else if (addressType == 'dropCity') {
                    driverCubit.updateDriverDropLocation(
                      city.location.toString(),
                    );

                    setState(() {
                      SharePreference.setCityName =  city.location.toString();
                      SharePreference.setCityId = city.id.toString();
                      SharePreference.setDropCityName =
                          city.location.toString();
                      SharePreference.setDropCityId = city.id.toString();
                      print(
                        '✅ Drop City Set: ${SharePreference.getDropCityName}',
                      );
                      driverCubit.dropAirportCity= SharePreference.getDropCityName;
                      SharePreference.setAirportCityId =city.id.toString();
                    });
                  }
                 else if(authCubit.selectedAirportOption == AirportOption.pickup){
                    SharePreference.setCityName =  city.location.toString();
                    SharePreference.setCityId = city.id.toString();
                    driverCubit.updateDriverPickupLocation(
                      city.location.toString(),
                    );
                    SharePreference.setPickupCityName =
                        city.location.toString();
                  }else if(authCubit.selectedAirportOption == AirportOption.drop){
                    SharePreference.setCityName =  city.location.toString();
                    SharePreference.setCityId = city.id.toString();
                    driverCubit.updateDriverDropLocation(
                      city.location.toString(),
                    );
                    SharePreference.setDropCityName =
                        city.location.toString();
                  }



                  else {
                    bloc.cityController.text = city.location.toString();

                    SharePreference.setCityName = city.location.toString();
                    SharePreference.setCityId = city.id.toString();
                    SharePreference.setAirportCityId =city.id.toString();
                  }

                  context.pop();
                },
                child: Container(
                  height: 45.0,
                  margin: const EdgeInsets.symmetric(
                    vertical: 6,
                    horizontal: 16,
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                    // border: Border.all(color: ColorsRes.buttonColor, width: 0.70),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.location_city,
                        color: ColorsRes.appColor,
                        size: 20,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          city.location ?? '',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: ColorsRes.appColorBlack,
                          ),
                        ),
                      ),
                      const Icon(
                        Icons.arrow_forward_ios,
                        size: 14,
                        color: Colors.black,
                      ),
                    ],
                  ),
                ),
              );
            } else {

            }
            return null;
          },
        );
  }

  Widget _buildRecentSearchList(
    RecentSearchCity provider,
    AuthCubit bloc,
    String addressType,
  ) {
    SharePreference.setPickupCityName = '';
    SharePreference.setPickupCityId ='';
    final driverCubit = context.read<DriverContCubit>();
    final authCubit = context.read<AuthCubit>();
    if (provider.recentSearches.isEmpty) {
      return SizedBox.shrink();
    }
    final size = MediaQuery.of(context).size;

    return Wrap(
      direction: Axis.horizontal,
      spacing: 8,
      runSpacing: 8,
      children:
          provider.recentSearches
              .take(10)
              .map(
                (city) => GestureDetector(
                  onTap: () async {

                    // Set the selected city just like in search
                    if (addressType == 'pickupCity') {
                      driverCubit.updateDriverPickupLocation(
                        city['location'].toString(),
                      );
                      setState(() {
                        SharePreference.setCityName =  city['location'].toString();
                        SharePreference.setCityId = city['id'].toString();
                        SharePreference.setDropCityName =
                            city['location'].toString();
                        SharePreference.setDropCityId = city['id'].toString();
                        print(
                          '✅ Pickup City Set: ${SharePreference.getPickupCityName}',
                        );
                        SharePreference.setAirportCityId =city['id'].toString();
                      });
                    } else if (addressType == 'dropCity') {
                      driverCubit.updateDriverDropLocation(
                        city['location'].toString(),
                      );
                      setState(() {
                        SharePreference.setCityName =  city['location'].toString();
                        SharePreference.setCityId = city['id'].toString();
                        SharePreference.setDropCityName =
                            city['location'].toString();
                        SharePreference.setDropCityId = city['id'].toString();
                        print(
                          '✅ Drop City Set: ${SharePreference.getDropCityName}',
                        );
                        SharePreference.setAirportCityId =city['id'].toString();
                      });
                    }
                    else if(authCubit.selectedAirportOption == AirportOption.pickup){
                      SharePreference.setCityName =  city['location'].toString();
                      SharePreference.setCityId = city['id'].toString();
                      driverCubit.updateDriverPickupLocation(
                        city['location'].toString(),
                      );
                      SharePreference.setPickupCityName =
                          city['location'].toString();

                    }else if(authCubit.selectedAirportOption == AirportOption.drop){
                      SharePreference.setCityName =  city['location'].toString();
                      SharePreference.setCityId = city['id'].toString();
                      driverCubit.updateDriverDropLocation(
                        city['location'].toString(),
                      );
                      SharePreference.setDropCityName =
                          city['location'].toString();
                    }


                    else {

                      bloc.cityController.text = city['location'].toString();

                      SharePreference.setCityName = city['location'].toString();
                      SharePreference.setCityId = city['id'].toString();
                      SharePreference.setAirportCityId =city['id'].toString();
                    }

                    context.pop();
                  },

                  child: Container(
                    width: size.width*0.43,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 8,
                    ),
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
                            city['location']?? '',
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              overflow: TextOverflow.ellipsis
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              )
              .toList(),
    );
  }
}

class Destination {
  TextEditingController controller;
  String? cityId;

  Destination({required this.controller, this.cityId});
}
