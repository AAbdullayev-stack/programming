import 'document.dart';

class DocumentFactory {
  DocumentFactory(this.prototype);

  Document prototype;

  void setPrototype(Document document) => prototype = document;

  Document cloneDocument() => prototype.clone();
}