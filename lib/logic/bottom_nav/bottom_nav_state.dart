part of 'bottom_nav_cubit.dart';

@immutable
sealed class BottomNavState extends BaseState {}

final class BottomNavInitial extends BottomNavState {}

class UpdateIconState extends BottomNavState {}

class OfferCardState extends BottomNavState {}

class UserDetailsState extends BottomNavState {}
class UpdatePlanState extends BottomNavState {}
class UpdateScrollState extends BottomNavState {}
