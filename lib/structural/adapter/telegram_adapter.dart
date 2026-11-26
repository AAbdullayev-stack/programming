import 'notification_service.dart';
import 'telegram_client.dart';

class TelegramAdapter implements NotificationService {
  TelegramAdapter(this._client);

  final TelegramClient _client;

  @override
  void send(String to, String text) => _client.postMessage(to, text);
}