import 'notification_service.dart';

class NotificationManager {
  NotificationManager(this.service);

  final NotificationService service;

  void notify(String to, String text) => service.send(to, text);
}