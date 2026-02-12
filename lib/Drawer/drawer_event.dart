import 'package:equatable/equatable.dart';

abstract class DrawerEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class NavigateToHome extends DrawerEvent {}

class NavigateToSettings extends DrawerEvent {}
