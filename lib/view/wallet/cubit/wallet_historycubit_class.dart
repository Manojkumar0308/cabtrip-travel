// import 'package:customer/logic/base_state.dart';
//
// import 'package:customer/view/wallet/services/api_service.dart';
// import 'package:customer/view/wallet/cubit/wallet_history_state.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:intl/intl.dart';
//
// import '../models/wallet_history.dart';
//
// class WalletHistoryCubit extends Cubit<WalletHistoryState> {
//   WalletHistoryCubit() : super(WalletHistoryInitialState());
//   final List<WalletHistoryData> _allHistory = [];
//   int _currentPage = 1;
//   bool _isFetching = false;
//   bool _hasMoreData = true;
//
//   List<WalletHistoryData> get allHistory => _allHistory;
//   bool get hasMoreData => _hasMoreData;
//   Future<void> fetchWalletHistory(
//     String customerId,
//     String fDate,
//     String toDate,
//     String pageNo,
//     String perPageRecord,
//   ) async {
//
//     emit(WalletHistoryLoadingState());
//     print('loading start.....');
//
//     try {
//       final response = await AmountRepository().getWalletHistory(
//         customerId,
//         fDate,
//         toDate,
//         pageNo,
//         perPageRecord,
//       );
//       if (response?.status != null) {
//         emit(WalletHistoryLoadedState(response?.data ?? []));
//       } else {
//         emit(WalletHistoryLoadedState(response?.data ?? []));
//       }
//     } catch (e) {
//       print('Error: $e');
//     }
//   }
//
//   String _formatDate(DateTime dt) => DateFormat('yyyy-MM-dd').format(dt);
//
//   DateTime _dateOneMonthBefore(DateTime dt) {
//     // previous month and year
//     final prevMonth = dt.month == 1 ? 12 : dt.month - 1;
//     final prevYear = dt.month == 1 ? dt.year - 1 : dt.year;
//
//     // last day of previous month:
//     final lastDayPrevMonth = DateTime(prevYear, prevMonth + 1, 0).day;
//
//     // choose min(day, lastDayPrevMonth) to avoid invalid dates (e.g., Feb 30)
//     final day = dt.day <= lastDayPrevMonth ? dt.day : lastDayPrevMonth;
//
//     return DateTime(prevYear, prevMonth, day, dt.hour, dt.minute, dt.second, dt.millisecond, dt.microsecond);
//   }
//
//   String getToDate() {
//     final now = DateTime.now();
//     return _formatDate(now);
//   }
//
//   String getFromDateOneMonthAgo() {
//     final now = DateTime.now();
//     final prev = _dateOneMonthBefore(now);
//     return _formatDate(prev);
//   }
// }


//new code with pagination

import 'package:customer/logic/base_state.dart';
import 'package:customer/view/wallet/services/api_service.dart';
import 'package:customer/view/wallet/cubit/wallet_history_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl/intl.dart';
import '../../../../core/styles/colorsRes.dart';
import '../models/wallet_history.dart';

class WalletHistoryCubit extends Cubit<WalletHistoryState> {
  WalletHistoryCubit() : super(WalletHistoryInitialState());

  final List<WalletHistoryData> _allHistory = [];
  int _currentPage = 1;
  bool _isFetching = false;
  bool _hasMoreData = true;
  List<WalletHistoryData> get allHistory => _allHistory;
  bool get hasMoreData => _hasMoreData;
  int get currentPage => _currentPage;

  Future<bool> fetchWalletHistory(
      String customerId,
      String fDate,
      String toDate, {
        int perPageRecord = 10,
        bool isInitial = false,
      }) async {
    if (_isFetching) return true;
    _isFetching = true;

    bool hasNewData = false;

    try {
      print("📤 Fetch wallet history: page=$_currentPage");

      final response = await AmountRepository().getWalletHistory(
        customerId,
        fDate,
        toDate,
        _currentPage.toString(),
        perPageRecord.toString(),
      );

      print("📥 Response for page $_currentPage: ${response.status}");

      if (response.status == true && response.data != null) {
        final List<WalletHistoryData> newHistory = response.data!;

        if (isInitial) {
          // ✅ clear previous data for new filter/search
          _allHistory.clear();
        }

        if (newHistory.isNotEmpty) {
          _allHistory.addAll(newHistory);
          hasNewData = true;

          // only increment if more data available
          if (newHistory.length >= perPageRecord) {
            _currentPage++;
          } else {
            _hasMoreData = false;
          }
        } else {
          _hasMoreData = false;
        }

        // ✅ Emit fresh model to rebuild UI
        emit(WalletHistoryLoadedState(
          WalletHistoryModel(
            status: true,
            data: List.from(_allHistory), // deep copy
            message: response.message,
          ),
        ));
      } else {
        _hasMoreData = false;
        emit(WalletHistoryLoadedState(
          WalletHistoryModel(
            status: true,
            data: List.from(_allHistory),
            message: response.message ?? 'No record found',
          ),
        ));
      }
    } catch (e) {
      emit(WalletHistoryErrorState('Error occurred: $e'));
    } finally {
      _isFetching = false;
    }

    return hasNewData;
  }


  Future<void> refreshWalletHistory(
      String customerId,
      String fDate,
      String toDate, {
        int perPageRecord = 10,
      }) async {
    await fetchWalletHistory(
      customerId,
      fDate,
      toDate,
      perPageRecord: perPageRecord,
      isInitial: true,
    );
  }

  // Helper: Date formatters (same as before)
  String _formatDate(DateTime dt) => DateFormat('yyyy-MM-dd').format(dt);

  DateTime _dateOneMonthBefore(DateTime dt) {
    final prevMonth = dt.month == 1 ? 12 : dt.month - 1;
    final prevYear = dt.month == 1 ? dt.year - 1 : dt.year;
    final lastDayPrevMonth = DateTime(prevYear, prevMonth + 1, 0).day;
    final day = dt.day <= lastDayPrevMonth ? dt.day : lastDayPrevMonth;
    return DateTime(prevYear, prevMonth, day, dt.hour, dt.minute, dt.second, dt.millisecond, dt.microsecond);
  }

  String getToDate() {
    final now = DateTime.now();
    return _formatDate(now);
  }

  String getFromDateOneMonthAgo() {
    final now = DateTime.now();
    final prev = _dateOneMonthBefore(now);
    return _formatDate(prev);
  }
  Future<void> applyDateFilterAndFetch(

      String customerId,
      String fromDate,
      String toDate, {
        int perPageRecord = 10,
      }) async {
    // ✅ Full reset before API call
    _isFetching = false;
    _currentPage = 1;
    _allHistory.clear();
    _hasMoreData = true;

    // ✅ Emit loading and empty list immediately so UI rebuilds
    emit(WalletHistoryLoadingState());

    print("🔁 Date filter applied -> page reset to $_currentPage");
    print("📤 Sending API call for page $_currentPage");

    await fetchWalletHistory(
      customerId,
      fromDate,
      toDate,
      perPageRecord: perPageRecord,
      isInitial: true,
    );
  }


}
