import 'website.dart';
import 'website_builder.dart';

class Director {
  WebsiteBuilder? _builder;

  void setBuilder(WebsiteBuilder builder) => _builder = builder;

  Website buildWebsite() {
    final builder = _builder!;
    builder.createWebsite().buildName().buildCms().buildPrice();
    return builder.getWebsite();
  }
}