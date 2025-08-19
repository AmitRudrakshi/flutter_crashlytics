import 'package:flutter/material.dart';

import '../services/crashlytics_service.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final CrashlyticsService _crashlyticsService = CrashlyticsService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            ElevatedButton(
              onPressed: _crashlyticsService.testAsyncError,
              child: const Text('Async error'),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: _crashlyticsService.testError,
              child: const Text('Normal error'),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: _crashlyticsService.testFatalError,
              child: const Text('Fatal error'),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: _crashlyticsService.testRecordedError,
              child: const Text('Recorded error'),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: _crashlyticsService.testRecordedFatalError,
              child: const Text('Recorded fatal error'),
            ),
          ],
        ),
      ),
    );
  }
}
