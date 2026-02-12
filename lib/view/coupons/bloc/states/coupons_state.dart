import '../../models/coupon_model.dart';

abstract class CouponsBaseState{}

class CouponsInitialState extends CouponsBaseState{}

class CouponsLoadingState extends CouponsBaseState{}

class CouponsLoadedState extends CouponsBaseState {
  final CouponModel couponModel;
  final bool isCouponApplied;
  final String? appliedCouponId;
  final String? appliedCouponCode;
  final String? appliedCouponAmount;

  CouponsLoadedState(
      this.couponModel, {
        this.isCouponApplied = false,
        this.appliedCouponId,
        this.appliedCouponCode,
        this.appliedCouponAmount,
      });
}

class CouponsErrorState extends CouponsBaseState{
  final String error;

  CouponsErrorState(this.error);
}

class CouponAppliedState extends CouponsBaseState {
  final String id;
  final String code;
  final String amount;
  CouponAppliedState( {
    required this.id,
    required this.code,
    required this.amount,
  });
}

class CouponClearedState extends CouponsBaseState {}