import '../../core/output_log.dart';

class Payment {
  void charge(int amount) => emit('To\'lov olindi: $amount so\'m');

  void refund(int amount) => emit('To\'lov qaytarildi: $amount so\'m');
}