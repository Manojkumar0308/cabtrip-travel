part of 'driver_count_cubit.dart';

sealed class DriverContState extends BaseState {}

class DriverInitialState extends DriverContState {}

class DriverChangeState extends DriverContState {}

class InternetConnectedState extends DriverContState {}

class NoInternetState extends DriverContState {}
