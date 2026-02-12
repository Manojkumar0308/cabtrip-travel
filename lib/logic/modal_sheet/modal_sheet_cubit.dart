import 'package:flutter_bloc/flutter_bloc.dart';
import '../../provider/model/Vahicle_category_model.dart';

import 'base_state.dart';

class ModalSheetCubit extends Cubit<BaseState> {
  ModalSheetCubit() : super(InitialState());

  void setVehicleCategoryModel(VahicleCategoryModel model) {
    emit(VehicleCategoryLoaded(model));
  }
}
