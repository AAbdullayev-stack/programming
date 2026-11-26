import '../../core/output_log.dart';
import 'ticket.dart';

abstract class SupportHandler {
  SupportHandler? _next;

  SupportHandler setNext(SupportHandler next) {
    _next = next;
    return next;
  }

  void handle(Ticket t) {
    if (canHandle(t)) {
      process(t);
      return;
    }

    final next = _next;
    if (next != null) {
      next.handle(t);
    } else {
      emit('Tiket #${t.id} hal qilinmadi!');
    }
  }

  bool canHandle(Ticket t);

  void process(Ticket t);
}