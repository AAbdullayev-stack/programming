import '../../core/output_log.dart';
import 'support_handler.dart';
import 'ticket.dart';

class Manager extends SupportHandler {
  @override
  bool canHandle(Ticket t) => t.level == 3;

  @override
  void process(Ticket t) =>
      emit('[Menejer] Tiket #${t.id} hal qilindi: ${t.message}');
}