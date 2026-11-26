import '../../core/output_log.dart';
import 'notification_service.dart';

class SmsNotificationService implements NotificationService {
  @override
  void send(String to, String text) {
    emit('[SMS] kimga: $to | matn: $text');
  }
}