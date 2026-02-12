part of 'settings_cubit.dart';

@immutable
sealed class SettingsState extends BaseState {}

final class SettingsInitial extends SettingsState {}
class PreferenceToggledState extends SettingsState {}
class PreferenceItemCheckedState extends SettingsState {}
class TripTypeListState extends SettingsState {}
class VehicleCategoryState extends SettingsState {}
class VehicleModelState extends SettingsState {}
class UpdateVehicleCatIdState extends SettingsState {}
class UpdateLanguageState extends SettingsState {}
class UpdateCityState extends SettingsState {}
class UpdateLocationState extends SettingsState {}
class UpdateProfileDetails extends SettingsState {}
class UpdateCityIdsDetails extends SettingsState {}
class UpdateTabState extends SettingsState {}

class ReferralErrorState extends SettingsState {
  final String error;
  ReferralErrorState({required this.error});
}