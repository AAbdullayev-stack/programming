import '../../core/output_log.dart';
import 'support_handler.dart';
import 'ticket.dart';

class Operator extends SupportHandler {
  @override
  bool canHandle(Ticket t) => t.level == 2;

  @override
  void process(Ticket t) =>
      emit('[Operator] Tiket #${t.id} hal qilindi: ${t.message}');
}