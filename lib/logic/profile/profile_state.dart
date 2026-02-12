part of 'profile_cubit.dart';

@immutable
sealed class ProfileState extends BaseState {}

final class ProfileInitial extends ProfileState {}

class UpdateUserType extends ProfileState {}

class ProfileFormState extends ProfileState {}

class DateOfBirthState extends ProfileState {}

class SwitchButtonState extends ProfileState{}
