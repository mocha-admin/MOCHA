import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Lightweight development entrypoint that avoids Firebase/Android-specific
// native plugins so you can run quickly on Windows/Chrome without full
// native dependency resolution. Use for local UI/dev testing only.

void main() {
  runApp(const ProviderScope(child: DevApp()));
}

class DevApp extends StatelessWidget {
  const DevApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'mocha (dev)',
      debugShowCheckedModeBanner: true,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.blue),
      home: const DevHomePage(),
      routes: {
        '/login': (_) => const DevPage(title: 'Login (dev)'),
        '/settings': (_) => const DevPage(title: 'Settings (dev)'),
        '/admin': (_) => const DevPage(title: 'Admin (dev)'),
      },
    );
  }
}

class DevHomePage extends StatelessWidget {
  const DevHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mocha (dev)')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('This is a lightweight dev entrypoint.'),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pushNamed('/login'),
              child: const Text('Go to Login (dev)'),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pushNamed('/admin'),
              child: const Text('Go to Admin (dev)'),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pushNamed('/settings'),
              child: const Text('Go to Settings (dev)'),
            ),
          ],
        ),
      ),
    );
  }
}

class DevPage extends StatelessWidget {
  final String title;
  const DevPage({required this.title, super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(child: Text(title)),
    );
  }
}
