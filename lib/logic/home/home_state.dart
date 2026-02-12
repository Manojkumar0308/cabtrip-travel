part of 'home_cubit.dart';

@immutable
sealed class HomeState extends BaseState{}

final class BookingInitialState extends HomeState{}

class BookingFeatureState extends HomeState{}