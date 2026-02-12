import 'package:flutter_bloc/flutter_bloc.dart';
import 'drawer_event.dart';
import 'drawer_state.dart';

class DrawerBloc extends Bloc<DrawerEvent, DrawerState> {
  DrawerBloc() : super(DrawerInitial());

  Stream<DrawerState> mapEventToState(DrawerEvent event) async* {
    if (event is NavigateToHome) {
      yield HomeNavigationState();
    } else if (event is NavigateToSettings) {
      yield SettingsNavigationState();
    }
  }
}
