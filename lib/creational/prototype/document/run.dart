import '../../../core/output_log.dart';
import 'document.dart';
import 'document_factory.dart';
import 'tag.dart';

void runDocumentPrototype() {
  final original = Document(10, 'Sarlavha 1', 'matn 1', 'Muallif 1', [Tag.study]);
  final factory = DocumentFactory(original);

  final first = factory.cloneDocument()
    ..title = 'Sarlavha 2'
    ..content = 'matn 2'
    ..author = 'Muallif 2';
  first.tags.add(Tag.work);

  final second = factory.cloneDocument()
    ..title = 'Sarlavha 3'
    ..content = 'matn 3'
    ..author = 'Muallif 3'
    ..tags = [Tag.work];

  emit(original.toString());
  emit(first.toString());
  emit(second.toString());
  emit('Asl == birinchi nusxa: ${identical(original, first)}');
  emit('Birinchi == ikkinchi nusxa: ${identical(first, second)}');
}