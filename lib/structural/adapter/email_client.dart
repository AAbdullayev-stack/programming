import '../../core/output_log.dart';

class EmailClient {
  void deliver({
    required String address,
    required String subject,
    required String body,
  }) {
    emit('[Email] manzil: $address | mavzu: $subject | matn: $body');
  }
}