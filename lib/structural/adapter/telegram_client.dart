import '../../core/output_log.dart';

class TelegramClient {
  void postMessage(String chatId, String text) {
    emit('[Telegram] chat: $chatId | matn: $text');
  }
}