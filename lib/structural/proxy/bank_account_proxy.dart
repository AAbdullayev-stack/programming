import '../../core/output_log.dart';
import 'bank_account.dart';

class BankAccountProxy implements BankAccount {
  BankAccountProxy(this._account);

  final BankAccount _account;
  bool _isLoggedIn = false;

  bool get isLoggedIn => _isLoggedIn;

  void login() {
    _isLoggedIn = true;
    emit('Foydalanuvchi tizimga kirdi');
  }

  void logout() {
    _isLoggedIn = false;
    emit('Foydalanuvchi tizimdan chiqdi');
  }

  @override
  void withdraw(double amount) {
    emit("Pul yechish urinishi: ${amount.toStringAsFixed(2)} so'm");

    if (!_isLoggedIn) {
      emit('Taqiqlandi: foydalanuvchi tizimga kirmagan');
      return;
    }

    emit('Ruxsat berildi: foydalanuvchi tizimga kirgan');
    _account.withdraw(amount);
  }
}