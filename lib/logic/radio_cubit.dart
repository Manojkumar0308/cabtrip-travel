import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:customer/logic/base_state.dart';

class RadioCubit extends Cubit<BaseState> {
  String selectedTripType = 'One way';
  String selectedRental = 'Local Packages';

  RadioCubit() : super(InitialState());

  void changeTripType(String type) {
    selectedTripType = type;
    emit(TripTypeChanged(selectedTripType));
  }
  void changeRental(String value) {
    selectedRental = value;
    emit(TripTypeChanged(selectedRental));
  }
}

// States
class InitialState extends BaseState {}

class TripTypeChanged extends BaseState {
  final String tripType;
  TripTypeChanged(this.tripType);
}
