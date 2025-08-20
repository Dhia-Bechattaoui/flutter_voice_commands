import 'dart:async';

import 'package:flutter/foundation.dart';

/// Platform-specific implementations for voice commands
/// This file provides fallbacks for platforms that don't support
/// the full speech recognition functionality.

/// Base class for platform implementations
abstract class PlatformVoiceCommands {
  Future<void> initialize();
  Future<bool> hasPermission();
  Future<bool> requestPermission();
  Future<void> listen({
    Function(String)? onResult,
    Function(String)? onError,
    String? localeId,
  });
  Future<void> stop();
  Future<void> cancel();
  void dispose();
}

/// Default implementation for unsupported platforms
class DefaultPlatformVoiceCommands implements PlatformVoiceCommands {
  @override
  Future<void> initialize() async {
    // Default implementation - always succeeds
  }

  @override
  Future<bool> hasPermission() async => true;

  @override
  Future<bool> requestPermission() async => true;

  @override
  Future<void> listen({
    Function(String)? onResult,
    Function(String)? onError,
    String? localeId,
  }) async {
    // Default implementation - does nothing
    // This allows the package to work on all platforms
  }

  @override
  Future<void> stop() async {
    // Default implementation - does nothing
  }

  @override
  Future<void> cancel() async {
    // Default implementation - does nothing
  }

  @override
  void dispose() {
    // Default implementation - does nothing
  }
}

/// Factory to create platform-specific implementations
class PlatformVoiceCommandsFactory {
  static PlatformVoiceCommands create() {
    if (kIsWeb) {
      return DefaultPlatformVoiceCommands();
    }

    try {
      // Use a conditional import approach for platform detection
      return _createPlatformSpecific();
    } catch (e) {
      // If platform detection fails, fall back to default
      debugPrint('Platform detection failed: $e');
      return DefaultPlatformVoiceCommands();
    }
  }

  static PlatformVoiceCommands _createPlatformSpecific() {
    // This will be conditionally compiled based on platform
    return DefaultPlatformVoiceCommands();
  }
}
