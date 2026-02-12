import 'package:customer/logic/base_state.dart';
import 'package:customer/view/wallet/models/wallet_balance_model.dart';

import '../models/verify_payment_modell.dart';

sealed class VerifyPaymentState extends BaseState{}

class VerifyPaymentInitialState extends VerifyPaymentState{}

class VerifyPaymentLoadingState extends VerifyPaymentState{



}

class VerifyPaymentLoadedState extends VerifyPaymentState{
  final VerifyPaymentModel verifyPaymentModel;

  VerifyPaymentLoadedState(this.verifyPaymentModel);
}

class VerifyPaymentErrorState extends VerifyPaymentState{
  final String message;
  VerifyPaymentErrorState(this.message);
}