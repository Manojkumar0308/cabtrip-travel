// rating_cubit.dart
import 'dart:convert';

import 'package:customer/view/rating/bloc/rating_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import '../../../core/toast_helper.dart';
import '../../../data/network/api_endpoints.dart';
import 'package:http/http.dart' as http;

class RatingCubit extends Cubit<RatingState> {
  RatingCubit() : super(RatingState(ratedBookings: {}));

  Future<void> submitRating({
    required String customerId,
    required String bookingId,
    required String rating,
    required BuildContext context,
  }) async {



    try {
      final url = Uri.parse(ApiEndpoints.ratingApi);
      final headers = {ApiEndpoints.bearerBase: ApiEndpoints.bearer};
      final body = jsonEncode({
        "customer_id": customerId,
        "booking_id": bookingId,
        "rating": rating,
      });

      final response = await http.post(url, headers: headers, body: body);
      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);
        if (decoded['status'] == true) {
          showSuccessToast(context, decoded['message']);
          final updated = {...state.ratedBookings, bookingId};
          emit(state.copyWith(ratedBookings: updated));
        } else {
          // showErrorToast(context, decoded['message']);

        }
      } else {
        showErrorToast(context,
            'Error occurred with status code: ${response.statusCode}');

      }
    } catch (e) {
      showErrorToast(context, e.toString());

    }
  }

  void markAsRated() {

  }
}
