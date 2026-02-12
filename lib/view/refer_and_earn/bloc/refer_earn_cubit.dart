import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../model/my_earnings_model.dart';
import '../model/refer_earn_model.dart';

import '../service/referral_api_service.dart';
import 'refer_earn_states.dart';

class ReferEarnCubit extends Cubit<ReferEarnStates> {
  ReferEarnCubit() : super(ReferEarnInitialState());

  List<ReferEarnData> earnings = []; // list of earnings data from API
  int currentPage = 1;
  bool hasMoreData = true;
  bool isLoadingMore = false;

  String fromDate = DateFormat('yyyy-MM-dd').format(DateTime.now());
  String toDate = DateFormat('yyyy-MM-dd').format(DateTime.now());

  Future<void> fetchEarnings({
    required String customerId,
    bool isRefresh = false,
  }) async {
    if (isRefresh) {
      currentPage = 1;
      hasMoreData = true;
      earnings.clear();
    }

    if (!hasMoreData || isLoadingMore) return;

    isLoadingMore = true;
    emit(ReferEarnLoadingState());

    try {
      final result = await ReferralApiRepo.fetchReferralEarning(
        customerId,
        currentPage.toString(),
        "10",
        "",
        "",
      );

      if (result.status == true) {
        if (result.data == null || result.data!.isEmpty) {
          hasMoreData = false;
        } else {

          earnings.addAll(result.data!);
          currentPage++;
        }


        final updatedModel = ReferEarnModel(
          status: result.status,
          message: result.message,
          totalEarning: result.totalEarning,
          data: List.from(earnings),
        );

        emit(ReferEarnLoadedState(updatedModel));
      } else {
        emit(ReferErrorState(result.message ?? "Something went wrong"));
      }
    } catch (e) {
      emit(ReferErrorState("Error: $e"));
    } finally {
      isLoadingMore = false;
    }
  }

  /// Filter by date range
  Future<void> filterByDate({
    required String customerId,
    required String from,
    required String to,
  }) async {
    fromDate = from;
    toDate = to;
    await fetchEarnings(customerId: customerId, isRefresh: true);
  }
}
