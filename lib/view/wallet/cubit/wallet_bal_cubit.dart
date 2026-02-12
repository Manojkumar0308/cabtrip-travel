
import 'package:customer/logic/base_state.dart';
import 'package:customer/view/wallet/cubit/wallet_bal_state.dart';
import 'package:customer/view/wallet/cubit/wallet_historycubit_class.dart';
import 'package:customer/view/wallet/services/api_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../../provider/data/global_data/global_user_data.dart';
import '../models/wallet_balance_model.dart';


class WalletBalCubit extends Cubit<WalletBalanceState>{
  WalletBalCubit(): super(WalletBalanceInitialState()){
    _setDefaultDate();
  }



String walBal ='N/A';
  String fromDate = 'yyyy-MM-dd';
  String toDate = 'yyyy-MM-dd';

  String showFromDate = 'dd-MM-yyyy';
  String showToDate = 'dd-MM-yyyy';
  bool isFromDateSelected = false;
  bool isToDateSelected = false;

  final DateFormat _dateFormat = DateFormat('yyyy-MM-dd');
  final DateFormat _showDateFormat = DateFormat('dd-MM-yyyy');

  WalletBalanceModel? walletBalanceModel;
  //Date filter picker method
  void _setDefaultDate() {
    final now = DateTime.now();
    final oneMonthAgo = DateTime(now.year, now.month - 1, now.day);
    fromDate = _dateFormat.format(oneMonthAgo);
    toDate = _dateFormat.format(now);
    showFromDate = _showDateFormat.format(oneMonthAgo);
    showToDate = _showDateFormat.format(now);
  }


  Future<void> selectDate(BuildContext context, {required bool isFrom}) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      final formattedDate = _dateFormat.format(picked);
      final showFormattedDate = _showDateFormat.format(picked);
      if (isFrom) {
        fromDate = formattedDate;
        showFromDate = showFormattedDate;
        isFromDateSelected = true;

      } else {
        toDate = formattedDate;
        showToDate = showFormattedDate;
        isToDateSelected = true;

      }

      // Emit a new state so UI rebuilds
      emit(WalletBalanceUpdatedState(
        fromDate: fromDate,
        toDate: toDate,
        isFromDateSelected: isFromDateSelected,
        isToDateSelected: isToDateSelected,

      ));
      if (isFromDateSelected && isToDateSelected) {
        // Wait for UI build to complete before triggering next Cubit
        await Future.delayed(const Duration(milliseconds: 100));

        final historyCubit = BlocProvider.of<WalletHistoryCubit>(context);
        historyCubit.fetchWalletHistory(
          GlobalUser.userData?.id ?? 'N/A',
          fromDate,
          toDate,


        );
      }
    }
  }

  void resetDateFilters() {
    _setDefaultDate();

    isFromDateSelected = false;
    isToDateSelected = false;

    emit(WalletBalanceInitialState());
  }
  final ValueNotifier<String> walletBalanceNotifier = ValueNotifier('0');

  Future<void> getWalletBal(String id) async{
    emit(WalletBalanceLoadingState());
    try{
      final response = await AmountRepository().fetchWalletBal(id);
      if(response?.status == true && response!=null ){
        final balance = response.data ?? '0';


        walletBalanceNotifier.value = balance;
          emit(WalletBalanceLoadedState(response));
          walBal = response.data ?? 'N/A';


      }else{
        if(response!=null){
          walletBalanceNotifier.value = '0';

          emit(WalletBalanceLoadedState(response));
        }

      }
    }catch(e){
      emit(WalletBalanceErrorState());
      print('Error wallet bal cubit $e');
    }
  }

}