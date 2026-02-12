import 'package:customer/logic/base_state.dart';

import '../../model/payment_token_model.dart';

sealed  class PaymentToken extends BaseState{}

class PaymentTokenInitialState extends PaymentToken{}

class PaymentTokenLoadingState extends PaymentToken{}

class PaymentTokenLoadedState extends PaymentToken{
  final PaymentTokenModel paymentTokenModel;

  PaymentTokenLoadedState(this.paymentTokenModel);
}

class PaymentTokenErrorState extends PaymentToken{
  final String errMessage;

  PaymentTokenErrorState(this.errMessage);
}