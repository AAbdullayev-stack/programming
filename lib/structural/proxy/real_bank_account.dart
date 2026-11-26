import '../../core/output_log.dart';
import 'bank_account.dart';

class RealBankAccount implements BankAccount {
  RealBankAccount(this._balance);

  double _balance;

  double get balance => _balance;

  @override
  void withdraw(double amount) {
    if (amount <= 0) {
      emit("Xato: summa 0 dan katta bo'lishi kerak");
      return;
    }
    if (amount > _balance) {
      emit("Mablag' yetarli emas. Balans: ${_balance.toStringAsFixed(2)} so'm");
      return;
    }
    _balance -= amount;
    emit("Yechildi: ${amount.toStringAsFixed(2)} so'm. "
        "Qolgan balans: ${_balance.toStringAsFixed(2)} so'm");
  }
}