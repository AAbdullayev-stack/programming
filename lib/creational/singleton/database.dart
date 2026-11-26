import '../../core/output_log.dart';

class Database {
  Database._internal();

  static final Database _instance = Database._internal();

  factory Database() => _instance;

  void insert(String json) => emit('Bazaga yozildi: $json');
}