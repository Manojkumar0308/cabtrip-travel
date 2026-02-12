part of 'notification_cubit.dart';

@immutable
sealed class NotificationState extends BaseState {}

final class NotificationInitial extends NotificationState {}
class NotificationLoadingState extends NotificationState{
  final NotificationModel? notificationModel;

  NotificationLoadingState(this.notificationModel);
}
class NotificationLoadedState extends NotificationState {
  final NotificationModel? notificationModel;

  NotificationLoadedState(this.notificationModel);
}
class NotificationReceived extends NotificationState {
  final String title;
  final String body;

  NotificationReceived(this.title, this.body);
}
class NotificationErrorState extends NotificationState{
  final String error;

  NotificationErrorState(this.error);
}


