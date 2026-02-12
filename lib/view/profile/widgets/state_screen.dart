import 'dart:async';
import 'package:customer/core/const/string/app_string.dart';
import 'package:customer/core/general_widgets/custom_leading_appbar.dart';
import 'package:customer/core/general_widgets/custom_text_form_field_widget.dart';
import 'package:customer/core/share_preference.dart';
import 'package:customer/core/styles/colorsRes.dart';
import 'package:customer/data/model/StateListModel/state_list_model.dart';
import 'package:customer/data/repository/api_repository.dart';
import 'package:customer/logic/authentication/auth_cubit.dart';
import 'package:customer/logic/base_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:shimmer/shimmer.dart';

class StateScreen extends StatefulWidget {
  const StateScreen({super.key});

  @override
  State<StateScreen> createState() => _StateScreenState();
}

class _StateScreenState extends State<StateScreen> {
  bool _isLoading = true;
  bool _isFiltering = false;
  Timer? _debounce;
List<StateList> savedStates = [];
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final auth = context.read<AuthCubit>();
      _fetchStates(auth);
    });
  }

  Future<void> _fetchStates(AuthCubit auth) async {
    try {
      final list = await ApiRepository().fetchStates();
      if (list != null && list.isNotEmpty) {
        auth.updateStateList(list);
      }
    } catch (e) {
      debugPrint("Error fetching states: $e");
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _filterStates(String query) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();

    setState(() => _isFiltering = true);

    _debounce = Timer(const Duration(milliseconds: 400), () {
      final bloc = context.read<AuthCubit>();

      if (query.isEmpty) {
        bloc.updateFilterStateList([]);
      } else {
        final filtered = bloc.stateList
            .where((s) =>
            s.stateName!.toLowerCase().contains(query.toLowerCase()))
            .toList();
        bloc.updateFilterStateList(filtered);
      }

      setState(() => _isFiltering = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsRes.appColorWhite,
      appBar: CustomLeadingAppbar(
        screenName: AppString.selectState,
        showActions: false,
        backgroundColor: ColorsRes.appBackgroundColor,
        iconColor: ColorsRes.appColorBlack,
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    return BlocBuilder<AuthCubit, BaseState>(
      builder: (context, state) {
        final bloc = context.read<AuthCubit>();

        // 🟣 shimmer loading initially
        if (_isLoading) {
          return _buildShimmerList();
        }

        final listToShow = bloc.filteredStateList.isNotEmpty
            ? bloc.filteredStateList
            : bloc.stateList;

        if (listToShow.isEmpty) {
          return const Center(
            child: Text("No states found",
                style: TextStyle(fontSize: 16, color: Colors.grey)),
          );
        }

        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: SizedBox(
                height: 50.h,
                child: CustomTextFormFieldWidget(
                  onChanged: _filterStates,
                  controller: bloc.stateSearchController,
                  maxLines: 1,
                  maxLength: 50,
                  prefix: const Icon(Icons.location_on_outlined,
                      size: 24, color: Colors.black),
                  hintText: AppString.enterState,
                  hintStyleColor: Colors.grey,
                  keyBoardType: TextInputType.text,
                  filledColor: ColorsRes.offDarkWhite,
                  filled: true,

                  // 🟣 suffix loader when filtering
                  suffix: _isFiltering
                      ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: Padding(
                      padding: EdgeInsets.all(15.0),
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.grey,
                      ),
                    ),
                  )
                      : SizedBox(),
                ),
              ),
            ),

            Expanded(
              child: ListView.builder(
                itemCount: listToShow.length,
                itemBuilder: (context, index) {
                  final state = listToShow[index];
                  final isSelected = savedStates.any((s) => s.id == state.id);
                  return GestureDetector(
                    onTap: () {
                      SharePreference.setStateId = '';
                      SharePreference.setStateId = state.id??'N/A';
                      bloc.selectState(state.id ?? '', state.stateName ?? '');
                      setState(() {
                        if (isSelected) {
                          // remove if already added
                          savedStates.removeWhere((s) => s.id == state.id);
                        } else {
                          // add only if not present
                          savedStates.add(state);
                        }
                      });


                      // ✅ Print unique selected states
                      print("---- Saved Unique States ----");
                      for (var s in savedStates) {
                        print('id: ${s.id}, name: ${s.stateName}');
                      }
                      context.pop();
                    },
                    child: Container(
                      height: 50,
                      margin: const EdgeInsets.symmetric(
                          vertical: 6, horizontal: 16),
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(
                          color: ColorsRes.buttonColor,
                          width: 0.7,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Icon(Icons.location_city,
                                  color: ColorsRes.appColor, size: 20),
                              const SizedBox(width: 12),
                              Text(
                                state.stateName ?? '',
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.black,
                                ),
                              ),
                            ],
                          ),
                          const Icon(Icons.arrow_forward_ios,
                              size: 16, color: Colors.black),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }

  // 🟢 shimmer loader widget
  Widget _buildShimmerList() {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: 8,
        itemBuilder: (context, index) {
          return Container(
            height: 50,
            margin: const EdgeInsets.symmetric(vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30),
            ),
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }
}
