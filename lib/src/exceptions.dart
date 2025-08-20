/// Exception thrown when voice recognition is not available on the device.
class VoiceRecognitionNotAvailableException implements Exception {
  const VoiceRecognitionNotAvailableException([
    this.message = 'Voice recognition is not available on this device',
  ]);

  final String message;

  @override
  String toString() => 'VoiceRecognitionNotAvailableException: $message';
}

/// Exception thrown when microphone permission is denied.
class MicrophonePermissionDeniedException implements Exception {
  const MicrophonePermissionDeniedException([
    this.message = 'Microphone permission denied',
  ]);

  final String message;

  @override
  String toString() => 'MicrophonePermissionDeniedException: $message';
}

/// Exception thrown when voice recognition fails.
class VoiceRecognitionException implements Exception {
  const VoiceRecognitionException(this.message, [this.originalError]);

  final String message;
  final dynamic originalError;

  @override
  String toString() => 'VoiceRecognitionException: $message'
      '${originalError != null ? ' (Original: $originalError)' : ''}';
}

/// Exception thrown when initialization fails.
class InitializationException implements Exception {
  const InitializationException(this.message, [this.originalError]);

  final String message;
  final dynamic originalError;

  @override
  String toString() => 'InitializationException: $message'
      '${originalError != null ? ' (Original: $originalError)' : ''}';
}
