import '../../core/output_log.dart';
import 'bank_account_proxy.dart';
import 'real_bank_account.dart';

class BankApp {
  void run() {
    final account = BankAccountProxy(RealBankAccount(1000));

    emit('--- Tizimga kirmasdan ---');
    account.withdraw(100);

    emit('--- Tizimga kirgandan keyin ---');
    account.login();
    account.withdraw(300);
    account.withdraw(5000);

    emit('--- Tizimdan chiqqandan keyin ---');
    account.logout();
    account.withdraw(50);
  }
}