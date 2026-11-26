import '../../core/output_log.dart';
import 'support_handler.dart';
import 'ticket.dart';

class ChatBot extends SupportHandler {
  @override
  bool canHandle(Ticket t) => t.level == 1;

  @override
  void process(Ticket t) => emit('[Bot] Tiket #${t.id} hal qilindi: ${t.message}');
}