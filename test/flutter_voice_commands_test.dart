import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_voice_commands/flutter_voice_commands.dart';

void main() {
  group('VoiceCommand', () {
    test('should create voice command with required parameters', () {
      final command = VoiceCommand(
        pattern: 'test (\\w+)',
        action: (matches) {},
      );

      expect(command.pattern, equals('test (\\w+)'));
      expect(command.action, isNotNull);
      expect(command.description, isNull);
      expect(command.priority, equals(0));
    });

    test('should create voice command with all parameters', () {
      final command = VoiceCommand(
        pattern: 'test (\\w+)',
        action: (matches) {},
        description: 'Test command',
        priority: 5,
      );

      expect(command.pattern, equals('test (\\w+)'));
      expect(command.description, equals('Test command'));
      expect(command.priority, equals(5));
    });

    test('should match text with pattern', () {
      final command = VoiceCommand(
        pattern: 'open (\\w+)',
        action: (matches) {},
      );

      expect(command.matches('open file'), isTrue);
      expect(command.matches('open document'), isTrue);
      expect(command.matches('close file'), isFalse);
      expect(command.matches('open'), isFalse);
    });

    test('should extract matches from text', () {
      final command = VoiceCommand(
        pattern: 'open (\\w+)',
        action: (matches) {},
      );

      final matches = command.extractMatches('open file');
      expect(matches, isNotNull);
      expect(matches!.length, equals(2));
      expect(matches[0], equals('open file'));
      expect(matches[1], equals('file'));
    });

    test('should handle invalid regex pattern gracefully', () {
      final command = VoiceCommand(
        pattern: 'open (\\w+', // Invalid regex
        action: (matches) {},
      );

      expect(command.matches('open file'), isFalse);
      expect(command.extractMatches('open file'), isNull);
    });

    test('should execute action with matches', () {
      String? capturedText;
      final command = VoiceCommand(
        pattern: 'say (\\w+)',
        action: (matches) {
          capturedText = matches[1];
        },
      );

      command.execute(['say hello', 'hello']);
      expect(capturedText, equals('hello'));
    });

    test('should have correct string representation', () {
      final command = VoiceCommand(
        pattern: 'test (\\w+)',
        action: (matches) {},
        description: 'Test command',
        priority: 3,
      );

      final string = command.toString();
      expect(string, contains('VoiceCommand'));
      expect(string, contains('test (\\w+)'));
      expect(string, contains('Test command'));
      expect(string, contains('3'));
    });

    test('should have correct equality and hashCode', () {
      final command1 = VoiceCommand(
        pattern: 'test (\\w+)',
        action: (matches) {},
        description: 'Test command',
        priority: 1,
      );

      final command2 = VoiceCommand(
        pattern: 'test (\\w+)',
        action: (matches) {},
        description: 'Test command',
        priority: 1,
      );

      final command3 = VoiceCommand(
        pattern: 'different (\\w+)',
        action: (matches) {},
        description: 'Test command',
        priority: 1,
      );

      expect(command1, equals(command2));
      expect(command1, isNot(equals(command3)));
      expect(command1.hashCode, equals(command2.hashCode));
      expect(command1.hashCode, isNot(equals(command3.hashCode)));
    });
  });

  group('FlutterVoiceCommands', () {
    late FlutterVoiceCommands voiceCommands;

    setUp(() {
      voiceCommands = FlutterVoiceCommands();
    });

    tearDown(() {
      voiceCommands.dispose();
    });

    test('should have correct initial state', () {
      expect(voiceCommands.isListening, isFalse);
      expect(voiceCommands.isInitialized, isFalse);
      expect(voiceCommands.commands, isEmpty);
    });

    test('should register and retrieve commands', () {
      final command1 = VoiceCommand(
        pattern: 'open (\\w+)',
        action: (matches) {},
        priority: 1,
      );

      final command2 = VoiceCommand(
        pattern: 'close (\\w+)',
        action: (matches) {},
        priority: 2,
      );

      voiceCommands.registerCommand(command1);
      voiceCommands.registerCommand(command2);

      expect(voiceCommands.commands.length, equals(2));
      // Should be sorted by priority (highest first)
      expect(voiceCommands.commands[0].priority, equals(2));
      expect(voiceCommands.commands[1].priority, equals(1));
    });

    test('should register multiple commands at once', () {
      final commands = [
        VoiceCommand(pattern: 'open (\\w+)', action: (matches) {}),
        VoiceCommand(pattern: 'close (\\w+)', action: (matches) {}),
      ];

      voiceCommands.registerCommands(commands);
      expect(voiceCommands.commands.length, equals(2));
    });

    test('should clear all commands', () {
      final command = VoiceCommand(
        pattern: 'test (\\w+)',
        action: (matches) {},
      );

      voiceCommands.registerCommand(command);
      expect(voiceCommands.commands.length, equals(1));

      voiceCommands.clearCommands();
      expect(voiceCommands.commands, isEmpty);
    });

    test('should dispose resources correctly', () async {
      final command = VoiceCommand(
        pattern: 'test (\\w+)',
        action: (matches) {},
      );

      voiceCommands.registerCommand(command);
      await voiceCommands.dispose();

      expect(voiceCommands.commands, isEmpty);
    });
  });

  group('Exceptions', () {
    test('VoiceRecognitionNotAvailableException', () {
      const exception = VoiceRecognitionNotAvailableException();
      expect(exception.message,
          equals('Voice recognition is not available on this device'));
      expect(exception.toString(),
          contains('VoiceRecognitionNotAvailableException'));
    });

    test('MicrophonePermissionDeniedException', () {
      const exception = MicrophonePermissionDeniedException();
      expect(exception.message, equals('Microphone permission denied'));
      expect(exception.toString(),
          contains('MicrophonePermissionDeniedException'));
    });

    test('VoiceRecognitionException', () {
      const exception = VoiceRecognitionException('Test error');
      expect(exception.message, equals('Test error'));
      expect(exception.originalError, isNull);
      expect(exception.toString(), contains('VoiceRecognitionException'));
    });

    test('InitializationException', () {
      const originalError = 'Original error';
      const exception = InitializationException('Init failed', originalError);
      expect(exception.message, equals('Init failed'));
      expect(exception.originalError, equals(originalError));
      expect(exception.toString(), contains('InitializationException'));
    });
  });
}
