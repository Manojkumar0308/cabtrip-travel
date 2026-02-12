import 'package:equatable/equatable.dart';

abstract class DrawerState extends Equatable {
  @override
  List<Object> get props => [];
}

class DrawerInitial extends DrawerState {}

class HomeNavigationState extends DrawerState {}

class SettingsNavigationState extends DrawerState {}
