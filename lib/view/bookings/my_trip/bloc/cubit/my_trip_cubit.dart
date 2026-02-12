import 'package:customer/core/general_widgets/common_utils.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import '../../../../../core/styles/colorsRes.dart';
import '../../model/my_trip_model.dart';
import '../states/my_trip_states.dart';
import '../../service/my_trip_services.dart';
import '../../booking_ride_card_widgets.dart';

class MyTripCubit extends Cubit<MyTripState> {
  MyTripCubit() : super(MyTripInitialState());

  final List<TripModelData> _allTrips = [];
  int _currentPage = 1;
  bool _isFetching = false;
  bool _hasMoreData = true;

  List<TripModelData> get allTrips => _allTrips;
  bool get hasMoreData => _hasMoreData;

  Future<bool> getTrips(

      String customerId,
      String status, {
        int perPageRecord = 10,
        bool isInitial = false,
      }) async {
    if (_isFetching) return true;
    _isFetching = true;

    bool hasNewData = false;

    if (isInitial) {
      _currentPage = 1;
      _allTrips.clear();
      _hasMoreData = true;
      emit(MyTripLoadingState(null));
    }

    try {
      final response = await MyTripRepository.fetchTrips(
        customerId,
        status,
        _currentPage.toString(),
        perPageRecord.toString(),
      );

      if (response.status == true && response.data != null) {
        final List<TripModelData> newTrips = response.data!;

        // ✅ Detect end of list properly
        if (newTrips.isEmpty) {
          _hasMoreData = false;
          if (!isInitial) {


          }
        } else {
          _allTrips.addAll(newTrips);
          _currentPage++;
          hasNewData = true;

          // ✅ If returned items < perPage → no more pages
          if (newTrips.length < perPageRecord) {
            _hasMoreData = false;
          }
        }

        emit(MyTripLoadedState(TripModel(
          status: true,
          data: _allTrips,
          message: response.message,
        )));
      } else {
        if (response.message?.toLowerCase().contains('no record') ?? false) {
          _hasMoreData = false;
          if (!isInitial) {

          }
          emit(MyTripLoadedState(TripModel(
            status: true,
            data: _allTrips,
            message: response.message,
          )));
        } else {
          emit(MyTripErrorState(response.message ?? 'Failed to fetch trips'));
        }
      }
    } catch (e) {
      emit(MyTripErrorState('Error occurred: $e'));
    } finally {
      _isFetching = false;
    }

    return hasNewData;
  }

  Future<void> refreshTrips(String customerId, String status,
      {int perPageRecord = 10}) async {
    await getTrips(customerId, status,
        perPageRecord: perPageRecord, isInitial: true);
  }

  String getStatusFromTab(TripTabType tabType) {
    switch (tabType) {
      case TripTabType.newTrip:
        return 'new';
      case TripTabType.ongoing:
        return 'ongoing';
      case TripTabType.completed:
        return 'completed';
      case TripTabType.cancelled:
        return 'cancelled';
    }
  }

  void loadTripsForTab(TripTabType tabType, String userId,
      {bool isInitial = false}) {
    final status = getStatusFromTab(tabType);
    getTrips(userId, status, perPageRecord: 10, isInitial: isInitial);
  }
}
