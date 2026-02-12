import 'package:flutter/cupertino.dart';

import '../base_state.dart';

@immutable
sealed class AuthState extends BaseState {}

final class AuthInitial extends AuthState {}

class ButtonState extends AuthState {}
class UserTypeChangeState extends AuthState {}
class UpdateServiceCategoryList extends AuthState {}
class UpdateStateList extends AuthState {}
class UpdateCityList extends AuthState {}
class UpdateStateId extends AuthState {}
class UpdateCityId extends AuthState {}
class TimerState extends AuthState {}
class UpdateCityEmptyState extends AuthState {}
