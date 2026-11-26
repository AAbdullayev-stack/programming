import 'package:flutter/material.dart';

import 'core/output_log.dart';
import 'demos.dart';

void main() => runApp(const PatternsApp());

class PatternsApp extends StatelessWidget {
  const PatternsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Design Patterns',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static final List<(String, VoidCallback)> _creational = [
    ('Abstract Factory', runAbstractFactoryDemo),
    ('Builder', runBuilderDemo),
    ('Factory Method', runFactoryMethodDemo),
    ('Prototype', runPrototypeDemo),
    ('Singleton', runSingletonDemo),
  ];

  static final List<(String, VoidCallback)> _structural = [
    ('Adapter', runAdapterDemo),
    ('Bridge', runBridgeDemo),
    ('Composite', runCompositeDemo),
    ('Decorator', runDecoratorDemo),
    ('Facade', runFacadeDemo),
    ('Flyweight', runFlyweightDemo),
    ('Proxy', runProxyDemo),
  ];

  static final List<(String, VoidCallback)> _behavioral = [
    ('Chain of Responsibility', runChainOfResponsibilityDemo),
  ];

  void _run(VoidCallback demo) {
    clearLog();
    demo();
  }

  Widget _section(String title, List<(String, VoidCallback)> demos) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 6),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final (name, demo) in demos)
              FilledButton(onPressed: () => _run(demo), child: Text(name)),
          ],
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Design Patterns')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _section('Creational', _creational),
                const SizedBox(height: 12),
                _section('Structural', _structural),
              ],
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: ValueListenableBuilder<List<String>>(
              valueListenable: outputLog,
              builder: (context, lines, _) {
                if (lines.isEmpty) {
                  return const Center(child: Text('Pattern tanlang'));
                }
                return ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: lines.length,
                  itemBuilder: (_, i) => Text(
                    lines[i],
                    style: const TextStyle(fontFamily: 'monospace'),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}