import '../../../core/output_log.dart';
import 'director.dart';
import 'enterprise_website_builder.dart';
import 'simple_website_builder.dart';

void runWebsiteProgram() {
  final director = Director();

  director.setBuilder(SimpleWebsiteBuilder());
  emit(director.buildWebsite().toString());

  director.setBuilder(EnterpriseWebsiteBuilder());
  emit(director.buildWebsite().toString());
}