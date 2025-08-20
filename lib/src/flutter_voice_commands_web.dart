import 'dart:async';

import 'package:flutter/foundation.dart';

import 'exceptions.dart';
import 'voice_command.dart';

/// Web implementation of the main voice commands class
/// This class provides a web-specific implementation that can be
/// used when the package is running on web platforms.
class FlutterVoiceCommandsWebImpl {
  final List<VoiceCommand> _commands = [];
  bool _isInitialized = false;
  bool _isListening = false;
  StreamController<String>? _textStreamController;
  StreamController<VoiceCommand>? _commandStreamController;

  /// Whether the voice recognition system is currently listening.
  bool get isListening => _isListening;

  /// Whether the voice recognition system is available on this device.
  bool get isAvailable => _isWebSpeechRecognitionAvailable();

  /// Whether the system has been initialized.
  bool get isInitialized => _isInitialized;

  /// Stream of recognized text.
  Stream<String>? get textStream => _textStreamController?.stream;

  /// Stream of recognized commands.
  Stream<VoiceCommand>? get commandStream => _commandStreamController?.stream;

  /// Check if Web Speech API is available
  bool _isWebSpeechRecognitionAvailable() {
    // This would check for Web Speech API availability
    // For now, return true as a placeholder
    return true;
  }

  /// Initialize the voice recognition system.
  Future<void> initialize() async {
    if (!_isWebSpeechRecognitionAvailable()) {
      throw const VoiceRecognitionNotAvailableException(
          'Web Speech API is not available in this browser');
    }
    _isInitialized = true;
  }

  /// Check if microphone permission is granted (web doesn't require explicit permission).
  Future<bool> hasPermission() async => true;

  /// Request microphone permission (web doesn't require explicit permission).
  Future<bool> requestPermission() async => true;

  /// Start listening for voice input.
  Future<void> listen({
    Function(String)? onResult,
    Function(String)? onError,
    String? localeId,
  }) async {
    if (!_isInitialized) {
      throw const InitializationException('Voice recognition not initialized');
    }

    if (!isAvailable) {
      throw const VoiceRecognitionNotAvailableException();
    }

    if (_isListening) {
      await stop();
    }

    _textStreamController = StreamController<String>();

    try {
      // Web implementation would go here
      // For now, we'll just simulate success
      _isListening = true;
    } catch (e) {
      _handleError(e.toString());
      onError?.call(e.toString());
    }
  }

  /// Start listening with command processing.
  Future<void> listenWithCommands({
    Function(VoiceCommand, List<String>)? onCommand,
    Function(String)? onUnknown,
    String? localeId,
  }) async {
    if (_commands.isEmpty) {
      throw const VoiceRecognitionException('No commands registered');
    }

    await listen(
      onResult: (text) {
        _processCommands(text, onCommand, onUnknown);
      },
      localeId: localeId,
    );
  }

  /// Register voice commands.
  void registerCommands(List<VoiceCommand> commands) {
    _commands.addAll(commands);
    _commands.sort((a, b) => b.priority.compareTo(a.priority));
  }

  /// Register a single voice command.
  void registerCommand(VoiceCommand command) {
    _commands.add(command);
    _commands.sort((a, b) => b.priority.compareTo(a.priority));
  }

  /// Clear all registered commands.
  void clearCommands() => _commands.clear();

  /// Get all registered commands.
  List<VoiceCommand> get commands => List.unmodifiable(_commands);

  /// Stop listening.
  Future<void> stop() async {
    if (_isListening) {
      _isListening = false;
      _textStreamController?.close();
      _textStreamController = null;
    }
  }

  /// Cancel listening.
  Future<void> cancel() async {
    if (_isListening) {
      _isListening = false;
      _textStreamController?.close();
      _textStreamController = null;
    }
  }

  /// Process recognized text against registered commands.
  void _processCommands(
    String text,
    Function(VoiceCommand, List<String>)? onCommand,
    Function(String)? onUnknown,
  ) {
    bool commandFound = false;

    for (final command in _commands) {
      if (command.matches(text)) {
        final matches = command.extractMatches(text);
        if (matches != null) {
          commandFound = true;
          onCommand?.call(command, matches);
          _commandStreamController?.add(command);
          break;
        }
      }
    }

    if (!commandFound) {
      onUnknown?.call(text);
    }
  }

  /// Handle speech recognition errors.
  void _handleError(dynamic error) {
    debugPrint('Speech recognition error: $error');
    _textStreamController?.addError(error);
  }

  /// Dispose of resources.
  Future<void> dispose() async {
    await stop();
    _textStreamController?.close();
    _commandStreamController?.close();
    _commands.clear();
  }
}

/// Web registration class (only available on web)
/// This is a stub that provides the interface without importing web-specific code
class FlutterVoiceCommandsWeb {
  static void registerWith(dynamic registrar) {
    // This is a stub implementation
    // The actual web registration would happen in a web-specific file
  }
}
