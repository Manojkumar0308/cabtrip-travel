import 'package:customer/logic/base_state.dart';
import 'package:customer/view/wallet/models/wallet_balance_model.dart';

abstract class WalletBalanceState{}

class WalletBalanceInitialState extends WalletBalanceState{}

class WalletBalanceLoadingState extends WalletBalanceState{



}

class WalletBalanceLoadedState extends WalletBalanceState{
  final WalletBalanceModel walletBalanceModel;

  WalletBalanceLoadedState(this.walletBalanceModel);
}


class WalletBalanceErrorState extends WalletBalanceState{}

class WalletBalanceUpdatedState extends WalletBalanceState{
  final String fromDate;
  final String toDate;
  final bool isFromDateSelected;
  final bool isToDateSelected;

  WalletBalanceUpdatedState({
    required this.fromDate,
    required this.toDate,
    required this.isFromDateSelected,
    required this.isToDateSelected,
  });
}
class WalletBalToggleState extends WalletBalanceState{
  final bool showCalender;

  WalletBalToggleState(this.showCalender);
}