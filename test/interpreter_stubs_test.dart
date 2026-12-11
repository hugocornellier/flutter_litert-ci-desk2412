import 'package:flutter_litert/src/unsupported/interpreter.dart' as unsupported;
import 'package:flutter_litert/src/unsupported/interpreter_options.dart'
    as unsupported_options;
import 'package:flutter_litert/src/web/interpreter_options.dart' as web;
import 'package:flutter_test/flutter_test.dart';

/// The web and unsupported-platform stubs must expose the same members as the
/// native Interpreter API. Both files are pure Dart, so this runs on the VM.
void main() {
  group('web InterpreterOptions', () {
    test('records cancellable, which TFLite.js ignores', () {
      final options = web.InterpreterOptions();
      expect(options.cancellable, isFalse);
      options.cancellable = true;
      expect(options.cancellable, isTrue);
      options.cancellable = false;
      expect(options.cancellable, isFalse);
    });

    test('copyWithoutDelegates keeps cancellable and threads', () {
      final options = web.InterpreterOptions()
        ..threads = 2
        ..cancellable = true;
      final copy = options.copyWithoutDelegates();
      expect(copy.cancellable, isTrue);
      expect(copy.threads, 2);
    });
  });

  group('unsupported platform', () {
    test('Interpreter.schemaVersion throws UnsupportedError', () {
      expect(
        () => unsupported.Interpreter.schemaVersion,
        throwsUnsupportedError,
      );
    });

    test('InterpreterOptions cannot be created', () {
      expect(
        unsupported_options.InterpreterOptions.new,
        throwsUnsupportedError,
      );
    });
  });
}
