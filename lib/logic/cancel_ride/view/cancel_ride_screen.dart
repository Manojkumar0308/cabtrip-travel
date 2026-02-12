import 'package:customer/core/extensions/style_extension.dart';
import 'package:customer/core/routes/routes_constant.dart';
import 'package:customer/logic/cancel_ride/cancel_booking_cubit.dart';
import 'package:customer/logic/cancel_ride/cancel_booking_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/general_widgets/show_snackbar.dart';
import '../../../core/styles/colorsRes.dart';
import '../../../provider/view_model/create_booking_view_model.dart';
import '../../../utils/headings.dart';
import '../cancel_ride_cubit.dart';
import '../cancel_ride_states.dart';
import '../model/cancel_ride_model.dart';
import '../service/cancel_ride_service.dart';
import 'package:provider/provider.dart';
class CancelRideScreen extends StatefulWidget {
  const CancelRideScreen({super.key, required this.bookingId});
  final String bookingId;

  @override
  State<CancelRideScreen> createState() => _CancelRideScreenState();
}

class _CancelRideScreenState extends State<CancelRideScreen> {
  String? selectedReason;
  CancelRideReasonModel? cancelRideReasonData;

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<CreateBookingViewModel>(context);
    return BlocBuilder<CancelRideCubit, CancelRideState>(
      builder: (context, state) {
        if (state is CancelRideLoadedState) {
          cancelRideReasonData = state.cancelRideReasonModel;
        } else if (state is CancelRideReasonState) {
          cancelRideReasonData = state.cancelRideReasonModel;
          selectedReason = state.reason;
        } else if (state is CancelRideLoadingState) {
          return Center(
            child: CircularProgressIndicator(color: ColorsRes.buttonColor),
          );
        } else if (state is CancelRideErrorState) {
          return Center(child: Text(state.error));
        }

        if (cancelRideReasonData == null) {
          return const SizedBox.shrink();
        }

        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          insetPadding: const EdgeInsets.symmetric(horizontal: 16),
          child: Container(
            height: 450,
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: CustomText(
                        text: "Why do you want to cancel your ride?",
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: Colors.black,
                      ),
                    ),
                    InkWell(
                      onTap: () => Navigator.pop(context),
                      child: const Icon(Icons.close, color: Colors.black54),
                    ),
                  ],
                ),
                const SizedBox(height: 8),

                Expanded(
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: cancelRideReasonData?.data?.length ?? 0,
                    itemBuilder: (_, index) {
                      final cancelReason = cancelRideReasonData!.data![index];
                      final reasonText = cancelReason.reason ?? '';
                      return RadioListTile<String>(
                        value: reasonText,
                        groupValue: selectedReason,
                        activeColor: ColorsRes.buttonColor,
                        dense: true,
                        visualDensity: const VisualDensity(vertical: -3),
                        title: CustomText(
                          text: reasonText,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          overflow: TextOverflow.ellipsis,
                        ),
                        onChanged: (value) {
                          context.read<CancelRideCubit>().selectReason(value!);
                          print('selected value $value');
                          setState(() {
                            selectedReason = value.toString();
                            print('selectedReason value is $selectedReason');
                          });
                        },
                      );
                    },
                  ),
                ),

                const SizedBox(height: 10),

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: ColorsRes.buttonColor),
                  ),
                  child:
                      selectedReason == "Any other reason"
                          ? const TextField(
                            maxLines: 3,
                            decoration: InputDecoration(
                              hintText: "Please tell us your reason",
                              border: InputBorder.none,
                            ),
                          )
                          : Text(
                            selectedReason ?? "Please select a reason above",
                            style: TextStyle(
                              color:
                                  selectedReason == null
                                      ? Colors.grey
                                      : Colors.black,
                              fontSize: 14,
                            ),
                          ),
                ),
                const SizedBox(height: 16),

                BlocConsumer<CancelBookingCubit, CancelBookingState>(
                  listener: (context, state) {
                    if (state is CancelBookingErrorState) {
                      final error = state.error;
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            error,
                            textAlign: TextAlign.center,
                            style: TextStyle(fontSize: 16),
                          ),
                          backgroundColor: Colors.red,
                          behavior: SnackBarBehavior.floating,
                          margin: EdgeInsets.only(
                            bottom:
                                MediaQuery.of(context).size.height / 2 -
                                30, // center vertically
                            left: 30,
                            right: 30,
                          ),
                          duration: const Duration(seconds: 2),
                        ),
                      );
                    }
                    if (state is CancelBookingLoadedState) {
                      final data = state.cancelBooking;

                        showSnackBars(

                          duration: const Duration(seconds: 2), context: context, message:  data.status == true
                            ? 'Trip Cancelled Successfully'
                            : 'Failed to cancel ride',widget: Icon(Icons.check_circle,size: 18,color: Colors.green,)
                        );

                      Future.delayed(const Duration(milliseconds: 800), () {
                        Navigator.of(context, rootNavigator: true).pop();
                      }).then((value){
                        context.clearAndPush(routePath: RoutesConstant.BOTTOM_NAV, extra: {});
                      });
                    }
                  },
                  builder: (context, state) {
                    if (state is CancelBookingLoadingState) {
                      return SizedBox(
                        width: double.infinity,
                        height: 45,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),

                          onPressed: () {},
                          child: Center(
                            child: SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 3,
                              ),
                            ),
                          ),
                        ),
                      );
                    }
                    return SizedBox(
                      width: double.infinity,
                      height: 45,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        onPressed: () {
                          if (selectedReason == null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Please select a reason first'),
                                backgroundColor: Colors.red,
                              ),
                            );
                            return;
                          }

                          // Trigger the cancel ride API via cubit (not direct static call)
                          context.read<CancelBookingCubit>().cancelBooking(
                           widget.bookingId,
                            selectedReason!,
                          );
                        },
                        child: const Text(
                          "Cancel Request",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
