import 'email_client.dart';
import 'notification_service.dart';

class EmailAdapter implements NotificationService {
  EmailAdapter(this._client, {this.subject = 'Yangi xabar'});

  final EmailClient _client;
  final String subject;

  @override
  void send(String to, String text) {
    _client.deliver(address: to, subject: subject, body: text);
  }
}