part of 'splash_cubit.dart';

sealed class SplashState extends BaseState {}

class SplashInitialState extends SplashState {}

class SplashChangeState extends SplashState {}

class InternetConnectedState extends SplashState {}

class NoInternetState extends SplashState {}
