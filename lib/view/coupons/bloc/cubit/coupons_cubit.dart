import 'package:customer/view/coupons/bloc/states/coupons_state.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../provider/data/global_data/global_user_data.dart';
import '../../../bookings/booking/bloc/booking_detail_cubit.dart';
import '../../../bookings/booking/bloc/booking_detail_states.dart';
import '../../models/coupon_model.dart';
import '../../services/coupon_api_service.dart';

class CouponsCubit extends Cubit<CouponsBaseState>{
  CouponsCubit():super(CouponsInitialState());

  List<CouponModelData> coupons =[];
  String? selectedCouponIds;
  String? selectedCouponCode;
  String? selectedCouponAmount;
  CouponModelData? selectedCouponData;
  final ValueNotifier<String?> selectedCouponId = ValueNotifier(null);
  Future<dynamic> getCoupons(String customerId,String bookingId) async{
    try{
      emit(CouponsLoadingState());

      final response = await CouponApiService.fetchCoupons(customerId, bookingId);

      if(response.status == true){
     coupons = response.data ?? [];
        emit(CouponsLoadedState(response));
      }
      else{


        emit(CouponsErrorState('No coupons available'));
      }
    }catch(e){
      emit(CouponsErrorState(e.toString()));
    }
  }
  void applyCoupon(String id, String code, String amount,BuildContext context) {



    selectedCouponIds = id;
    selectedCouponCode = code;
    selectedCouponAmount = amount;


    print('✅ Coupon applied: $selectedCouponIds with $selectedCouponCode');

    // Re-emit CouponsLoadedState with applied flag
    final currentState = state;
    if (currentState is CouponsLoadedState) {
      emit(CouponsLoadedState(
        currentState.couponModel,
        isCouponApplied: true,
        appliedCouponId: id,
        appliedCouponCode: code,
        appliedCouponAmount: amount,
      ));
    }
  }
  void removeCoupon(String currentAmount,BuildContext context) {
    final current = double.tryParse(currentAmount) ?? 0.0;
    final discount = double.tryParse(selectedCouponAmount ?? "0.0") ?? 0.0;

    // Restore original amount
    final newAmount = (current + discount).clamp(0, double.infinity);

    print('❌ Coupon removed');
    print('💰 Old payable: $current | Discount reverted: $discount | New total: $newAmount');

    selectedCouponIds = null;
    selectedCouponCode = null;
    selectedCouponAmount = null;
    selectedCouponData = null;

    final currentState = state;
    if (currentState is CouponsLoadedState) {
      emit(CouponsLoadedState(
        currentState.couponModel,
        isCouponApplied: false,
      ));
    }

    // 🔄 Optional: Update another cubit responsible for payment total
    try {
      final bookingCubit = BlocProvider.of<BookingDetailCubit>(context, listen: false);
      bookingCubit.updatePayableAmount(newAmount.toStringAsFixed(2));
    } catch (e) {
      print("BookingCubit not found or not needed here: $e");
    }
  }


  void clearCoupon() {
    print('🧹 Clearing coupon data completely');
    print('🔍 Before Clear - Amount: $selectedCouponAmount, Code: $selectedCouponCode');

    // Set to null instead of empty string for better null checks
    selectedCouponIds = null;
    selectedCouponCode = null;
    selectedCouponAmount = null;
    selectedCouponData = null;
    selectedCouponId.value = null;

    print('✅ After Clear - Amount: $selectedCouponAmount, Code: $selectedCouponCode');

    // Re-emit CouponsLoadedState without applied flag
    final currentState = state;
    if (currentState is CouponsLoadedState) {
      emit(CouponsLoadedState(
        currentState.couponModel,
        isCouponApplied: false,
      ));
    }
  }
  }


