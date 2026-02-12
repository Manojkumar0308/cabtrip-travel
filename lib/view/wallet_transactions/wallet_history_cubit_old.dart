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
//       String customerId,
//       String fDate,
//       String toDate,
//       String pageNo,
//       String perPageRecord,
//       ) async {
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
