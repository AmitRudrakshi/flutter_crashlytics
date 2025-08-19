import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';

class CrashlyticsService {
  final FirebaseCrashlytics _crashlytics = FirebaseCrashlytics.instance;

  /// Throws an error in a Future.
  Future<void> testAsyncError() async {
    Future<void>.delayed(const Duration(seconds: 2), () {
      final List<int> list = <int>[];
      // This will throw a RangeError, which will be caught by PlatformDispatcher.
      debugPrint(list[100].toString());
    });
  }

  /// Throws a synchronous error.
  void testError() {
    // Throws a RangeError. This will be caught by FlutterError.onError
    // if it's a build error or PlatformDispatcher.onError if it's in a callback.
    final List<int> list = <int>[];
    debugPrint(list[100].toString());
  }

  /// Records a fatal error, which will crash the app.
  void testFatalError() {
    _crashlytics.recordError(
      'This is a test fatal error',
      null,
      fatal: true,
    );
  }

  /// Records a non-fatal error.
  void testRecordedError() {
    _crashlytics.recordError(
      'This is a test recorded error',
      null,
      reason: 'a non-fatal error',
    );
  }

  /// Records a non-fatal Flutter error.
  void testRecordedFatalError() {
    _crashlytics.recordFlutterError(
      const FlutterErrorDetails(
        exception: 'This is a test recorded fatal error',
        library: 'testing',
      ),
      fatal: true,
    );
  }
}
