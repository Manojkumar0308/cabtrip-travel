import 'push_notification_model.dart';

class PushMessageModel extends PushMessage {
  const PushMessageModel({String? title, String? body, Map<String, dynamic>? data})
      : super(title: title, body: body, data: data);


  factory PushMessageModel.fromRemote(Map<String, dynamic> remote) {
    final notification = remote['notification'] as Map<String, dynamic>?;
    final data = remote['data'] as Map<String, dynamic>?;


    return PushMessageModel(
      title: notification?['title'] as String?,
      body: notification?['body'] as String?,
      data: data ?? remote,
    );
  }
}