import 'package:customer/logic/base_state.dart';

import '../models/wallet_history.dart';


sealed class WalletHistoryState extends BaseState{}

class WalletHistoryInitialState extends WalletHistoryState{}

class WalletHistoryLoadingState extends WalletHistoryState{





}

class WalletHistoryLoadedState extends WalletHistoryState{
  final WalletHistoryModel walletHistoryModel;


  WalletHistoryLoadedState(this.walletHistoryModel);
}

class WalletHistoryErrorState extends WalletHistoryState{
  final String error;

  WalletHistoryErrorState( this.error);
}
class WalletHistoryLoadingMoreState extends WalletHistoryState {
  final WalletHistoryData existingData;

  WalletHistoryLoadingMoreState(this.existingData);
}