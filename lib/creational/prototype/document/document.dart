import 'copyable.dart';
import 'tag.dart';

class Document implements Copyable {
  Document(this.id, this.title, this.content, this.author, this.tags);

  int id;
  String title;
  String content;
  String author;
  List<Tag> tags;

  @override
  Document clone() => Document(id, title, content, author, List.of(tags));

  @override
  String toString() =>
      '$id | $title | $content | $author | ${tags.map((t) => t.name).toList()}';
}