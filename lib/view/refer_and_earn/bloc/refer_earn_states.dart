import 'package:customer/view/refer_and_earn/model/refer_earn_model.dart';

import '../model/my_earnings_model.dart';

abstract class ReferEarnStates{}

class ReferEarnInitialState extends ReferEarnStates{}

class ReferEarnLoadingState extends ReferEarnStates{}

class ReferEarnLoadedState extends ReferEarnStates{
  final ReferEarnModel? referEarnModel;

  ReferEarnLoadedState(this.referEarnModel);

}

class ReferErrorState extends ReferEarnStates{
final  String error;

  ReferErrorState(this.error);
}