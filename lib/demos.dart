import 'core/output_log.dart';
import 'creational/abstract_factory/blue_unite_factory.dart';
import 'creational/abstract_factory/red_unite_factory.dart';
import 'creational/builder/builder_pattern/program.dart';
import 'creational/builder/computer/computer_program.dart';
import 'creational/factory/cafe/latte_in_cafe.dart';
import 'creational/factory/cafe/tea_in_cafe.dart';
import 'creational/prototype/character/run.dart';
import 'creational/prototype/document/run.dart';
import 'creational/singleton/database.dart';
import 'structural/adapter/email_adapter.dart';
import 'structural/adapter/email_client.dart';
import 'structural/adapter/notification_manager.dart';
import 'structural/adapter/sms_notification_service.dart';
import 'structural/adapter/telegram_adapter.dart';
import 'structural/adapter/telegram_client.dart';
import 'structural/bridge/cpp_developer.dart';
import 'structural/bridge/football_game.dart';
import 'structural/bridge/java_developer.dart';
import 'structural/bridge/racing_game.dart';
import 'structural/composite/file.dart';
import 'structural/composite/folder.dart';
import 'structural/decorator/basic_order.dart';
import 'structural/decorator/express_delivery_decorator.dart';
import 'structural/decorator/gift_wrap_decorator.dart';
import 'structural/decorator/order.dart';
import 'structural/facade/travel_facade.dart';
import 'structural/flyweight/block_factory.dart';
import 'structural/flyweight/world.dart';
import 'structural/proxy/bank_app.dart';
import 'behavioral/chain_of_responsibility/chat_bot.dart';
import 'behavioral/chain_of_responsibility/manager.dart';
import 'behavioral/chain_of_responsibility/operator.dart';
import 'behavioral/chain_of_responsibility/ticket.dart';

// ---------- creational ----------

void runAbstractFactoryDemo() {
  final blue = BlueUniteFactory();
  final red = RedUniteFactory();

  emit(blue.createKnight().fight());
  emit(blue.createMag().fire());
  emit(red.createKnight().fight());
  emit(red.createMag().fire());
}

void runBuilderDemo() {
  runWebsiteProgram();
  emit('---');
  runComputerProgram();
}

void runFactoryMethodDemo() {
  LatteInCafe().order();
  TeaInCafe().order();
}

void runPrototypeDemo() {
  runCharacterPrototype();
  emit('---');
  runDocumentPrototype();
}

void runSingletonDemo() {
  final first = Database();
  final second = Database();

  first.insert('{"avatar": {"name": "avatar", "photo": "url"}}');
  emit('Ikkalasi bitta obyektmi: ${identical(first, second)}');
}

// ---------- structural ----------

void runAdapterDemo() {
  NotificationManager(SmsNotificationService())
      .notify('+998901234567', 'Salom!');
  NotificationManager(EmailAdapter(EmailClient()))
      .notify('test@mail.com', 'Salom!');
  NotificationManager(TelegramAdapter(TelegramClient()))
      .notify('12345', 'Salom!');
}

void runBridgeDemo() {
  FootballGame(JavaDeveloper()).develop();
  RacingGame(CppDeveloper()).develop();
}

void runCompositeDemo() {
  final university = Folder('University')
    ..add(File('Java.java'))
    ..add(File('Python.py'));

  final documents = Folder('Documents')
    ..add(File('resume.pdf'))
    ..add(File('homework.docx'))
    ..add(university);

  final photos = Folder('Photos')
    ..add(File('photo1.jpg'))
    ..add(File('photo2.jpg'));

  Folder('Computer')
    ..add(documents)
    ..add(photos)
    ..add(File('music.mp3'))
    ..display(0);
}

void runDecoratorDemo() {
  Order order = BasicOrder();
  _printOrder(order);

  order = GiftWrapDecorator(order);
  _printOrder(order);

  order = ExpressDeliveryDecorator(order);
  _printOrder(order);
}

void _printOrder(Order order) =>
    emit('${order.description}: ${order.price} so\'m');

void runFacadeDemo() {
  final travel = TravelFacade();
  travel.bookTrip(city: 'Tashkent', hotel: 'Hilton', amount: 5000000);
  emit('---');
  travel.cancelTrip(city: 'Tashkent', hotel: 'Hilton', amount: 5000000);
}

void runFlyweightDemo() {
  BlockFactory.clear();

  final world = World()
    ..addBlock(0, 0, 0, 'Grass')
    ..addBlock(1, 0, 0, 'Grass')
    ..addBlock(2, 0, 0, 'Stone')
    ..addBlock(3, 0, 0, 'Grass')
    ..addBlock(4, 0, 0, 'Dirt');

  world.render();

  emit('---');
  emit('Jami bloklar: ${world.blockCount}');
  emit('Noyob BlockType obyektlari: ${BlockFactory.typeCount}');

  final blocks = world.blocks;
  emit('Grass(0) == Grass(1): ${blocks[0].type == blocks[1].type}');
  emit('Grass(0) == Grass(3): ${blocks[0].type == blocks[3].type}');
  emit('Grass(0) == Stone(2): ${blocks[0].type == blocks[2].type}');
}

void runProxyDemo() => BankApp().run();

// ---------- behavioral ----------

void runChainOfResponsibilityDemo() {
  final bot = ChatBot();
  bot.setNext(Operator()).setNext(Manager());

  final tickets = [
    Ticket(1, "Parolni qanday o'zgartiraman?", 1),
    Ticket(2, "To'lov o'tmadi", 2),
    Ticket(3, 'Pulni qaytarish', 3),
    Ticket(4, "Ma'lumotlar sizib chiqdi", 4),
  ];

  for (final ticket in tickets) {
    bot.handle(ticket);
  }
}