

import '../../provider/model/Vahicle_category_model.dart';

abstract class BaseState {}

class InitialState extends BaseState {}

class VehicleCategoryLoaded extends BaseState {
  final VahicleCategoryModel model;

  VehicleCategoryLoaded(this.model);
}
