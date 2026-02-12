import 'package:customer/logic/driverCounter/driver_count_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TripInfoCard extends StatelessWidget {
  final String fromCity;
  final String toCity;
  final VoidCallback onCancel;

  const TripInfoCard({
    super.key,
    required this.fromCity,
    required this.toCity,
    required this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 10,
            spreadRadius: 2,
            offset: const Offset(0, 4),
          ),
        ],
        borderRadius: BorderRadius.circular(15),
      ),
      padding: EdgeInsets.all(10),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Left side icons with dotted line
              Column(
                children: [
                  // Start icon
                  CircleAvatar(
                    radius: size.width * 0.04,
                    backgroundColor: Colors.blue.shade100,
                    child: Icon(
                      Icons.arrow_downward,
                      size: size.width * 0.05,
                      color: Colors.blue,
                    ),
                  ),
                  // Dotted line
                  Container(
                    height: size.height * 0.05,
                    width: 1,
                    decoration: const BoxDecoration(
                      border: Border(
                        left: BorderSide(
                          color: Colors.grey,
                          width: 1,
                          style: BorderStyle.solid,
                        ),
                      ),
                    ),
                  ),
                  // Destination icon
                  CircleAvatar(
                    radius: size.width * 0.04,
                    backgroundColor: Colors.black12,
                    child: Icon(
                      Icons.location_on,
                      size: size.width * 0.05,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
              SizedBox(width: size.width * 0.04),

              // Right side text
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text( context.watch<DriverContCubit>().tripType == "Airport"?"From Airport": "From city", style: textTheme.bodySmall),
                    Text(
                      fromCity,
                      style: textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: size.height * 0.04),
                    Text(
                      context.watch<DriverContCubit>().tripType == "Local"
                          ? "Package"
                          :context.watch<DriverContCubit>().tripType == "Airport"?"To Airport": "To City",
                      style: textTheme.bodySmall,
                        overflow: TextOverflow.ellipsis
                    ),
                    Text(
                      context.watch<DriverContCubit>().tripType == "Local"
                          ? context.watch<DriverContCubit>().package
                          : toCity,
                      style: textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        overflow: TextOverflow.ellipsis
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          SizedBox(height: size.height * 0.04),
          // Cancel Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: onCancel,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                padding: EdgeInsets.symmetric(vertical: size.height * 0.018),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                "Cancel Trip",
                style: textTheme.titleMedium?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
