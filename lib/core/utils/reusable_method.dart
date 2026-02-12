import 'package:customer/view/home/widgets/passenger_count_dialog.dart';
import 'package:flutter/material.dart';

class ReUsableMethod {
  static Map<String, dynamic> createTripData({
    required String customer_id,
    required String pickup_city_id,
    required String drop_city_id,
    required String pickup_date,
    required String pickup_time,
    required String drop_date,
    required String drop_time,
    required String trip_type,
    required String trip_mode,
    required String vehicle_id,
    required String route_cities,
    required String no_of_person,
    required String package_id,
  }) {
    return {
      "customer_id": customer_id,
      "pickup_city_id": pickup_city_id,
      "drop_city_id": drop_city_id,
      "pickup_date": pickup_date,
      "pickup_time": pickup_time,
      "drop_date": drop_date,
      "drop_time": drop_time,
      "trip_type": trip_type,
      "trip_mode": trip_mode,
      "vehicle_id": vehicle_id,
      "route_cities":route_cities,
      "no_of_person": no_of_person,
      "package_id": package_id,
    };
  }
 static void showPassengerCountSnackbar(BuildContext context) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar(); // in case one is already showing

    final snackBar = SnackBar(
      duration: const Duration(days: 1), // ⛔ Won’t auto-dismiss
      backgroundColor: Colors.transparent,
      elevation: 0,
      behavior: SnackBarBehavior.floating,
      content: PassengerCountDialog(
        initialCount: 1,
        onDone: (count) {
          print("Selected passengers: $count");
          // Your logic here, like:
          // bloc.updatePassengerCount(count.toString());
        },
      ),
    );

    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }

}
