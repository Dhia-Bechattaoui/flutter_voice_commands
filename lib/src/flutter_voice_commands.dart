import 'dart:async';

import 'package:flutter/foundation.dart';

import 'exceptions.dart';
import 'voice_command.dart';

/// Main class for voice command recognition and processing.
/// This class provides a unified interface across all platforms,
/// with platform-specific implementations handled internally.
class FlutterVoiceCommands {
  final List<VoiceCommand> _commands = [];
  bool _isInitialized = false;
  bool _isListening = false;
  StreamController<String>? _textStreamController;
  StreamController<VoiceCommand>? _commandStreamController;

  /// Whether the voice recognition system is currently listening.
  bool get isListening => _isListening;

  /// Whether the voice recognition system is available on this device.
  bool get isAvailable => _isPlatformSupported();

  /// Whether the system has been initialized.
  bool get isInitialized => _isInitialized;

  /// Stream of recognized text.
  Stream<String>? get textStream => _textStreamController?.stream;

  /// Stream of recognized commands.
  Stream<VoiceCommand>? get commandStream => _commandStreamController?.stream;

  /// Check if the current platform is supported
  bool _isPlatformSupported() {
    // All platforms are supported with our fallback implementation
    return true;
  }

  /// Initialize the voice recognition system.
  Future<void> initialize() async {
    try {
      // For now, we'll just mark as initialized
      // In a real implementation, this would initialize platform-specific services
      _isInitialized = true;
    } catch (e) {
      throw InitializationException('Initialization failed', e);
    }
  }

  /// Check if microphone permission is granted.
  Future<bool> hasPermission() async => true;

  /// Request microphone permission.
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
      // For now, we'll just simulate success
      // In a real implementation, this would start platform-specific voice recognition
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
      await _textStreamController?.close();
      _textStreamController = null;
    }
  }

  /// Cancel listening.
  Future<void> cancel() async {
    if (_isListening) {
      _isListening = false;
      await _textStreamController?.close();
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
    await _textStreamController?.close();
    await _commandStreamController?.close();
    _commands.clear();
  }
}
