import 'package:flutter_bloc/flutter_bloc.dart';





import '../models/wallet_plan_model.dart';
import '../services/api_service.dart';
import 'cubit_states.dart';

class AmountCubit extends Cubit<AmountState> {
  AmountCubit() : super(AmountInitial());
  List<AmountData> amounts = [];
  String selectedAmount = 'N/A';
String amount='N/A';
  void selectedAmountInitial(List<AmountData> amounts) {
    if (amounts.isNotEmpty) {
     selectedAmount = amounts.first.amount.split('.')[0];
    }
  }

  void selectAmount(String amount){
    selectedAmount = amount;
    // emit(AmountLoaded(amounts, selectedAmount));
  }

  Future<void> getAmounts() async {
    emit(AmountLoading());
    print('🌀 AmountCubit: Fetching started');

    try {
      final response = await AmountRepository().fetchAmounts();

      if (response == null) {
        emit(const AmountError("No response from server"));
        print('Null response received');
        return;
      }

      print('API Response status: ${response.status}');
      print(' API Data: ${response.data}');

      if (response.status == true && response.data.isNotEmpty) {
        amounts = response.data;
        selectedAmountInitial(amounts);
        emit(AmountLoaded(amounts, selectedAmount));
        print('AmountLoaded emitted with ${amounts.length} items');
      } else {
        emit(AmountError(response.message.isNotEmpty
            ? response.message
            : "Failed to load data"));
        print(' Error emitted: ${response.message}');
      }
    } catch (e) {
      emit(AmountError("Something went wrong: $e"));
      print(' Exception in Cubit: $e');
    }
  }

  void updateTypedAmount(String value) {
    selectedAmount = value;
    emit(AmountLoaded(amounts, selectedAmount));
  }
}
