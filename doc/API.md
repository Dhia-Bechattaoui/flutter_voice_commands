# Flutter Voice Commands API Documentation

## Overview

The `flutter_voice_commands` package provides a comprehensive solution for voice command recognition and processing in Flutter applications. It supports multiple platforms and offers a flexible, extensible architecture for handling voice interactions.

## Core Classes

### FlutterVoiceCommands

The main class that handles voice recognition and command processing.

#### Constructor

```dart
FlutterVoiceCommands()
```

Creates a new instance of the voice commands system.

#### Properties

- `bool isListening` - Whether the system is currently listening for voice input
- `bool isAvailable` - Whether voice recognition is available on the device
- `bool isInitialized` - Whether the system has been initialized
- `Stream<String>? textStream` - Stream of recognized text
- `Stream<VoiceCommand>? commandStream` - Stream of recognized commands
- `List<VoiceCommand> commands` - List of registered commands (read-only)

#### Methods

##### initialize()

Initializes the voice recognition system.

```dart
Future<void> initialize()
```

**Returns:** `Future<void>`

**Throws:** `InitializationException` if initialization fails

**Example:**
```dart
try {
  await voiceCommands.initialize();
  print('Voice recognition initialized successfully');
} catch (e) {
  print('Initialization failed: $e');
}
```

##### hasPermission()

Checks if microphone permission is granted.

```dart
Future<bool> hasPermission()
```

**Returns:** `Future<bool>` - `true` if permission is granted, `false` otherwise

**Example:**
```dart
if (await voiceCommands.hasPermission()) {
  print('Microphone permission granted');
} else {
  print('Microphone permission not granted');
}
```

##### requestPermission()

Requests microphone permission from the user.

```dart
Future<bool> requestPermission()
```

**Returns:** `Future<bool>` - `true` if permission was granted, `false` otherwise

**Example:**
```dart
final granted = await voiceCommands.requestPermission();
if (granted) {
  print('Permission granted');
} else {
  print('Permission denied');
}
```

##### listen()

Starts listening for voice input.

```dart
Future<void> listen({
  Function(String)? onResult,
  Function(String)? onError,
  String? localeId,
  bool partialResults = false,
  bool onDevice = false,
})
```

**Parameters:**
- `onResult` - Callback function called when text is recognized
- `onError` - Callback function called when an error occurs
- `localeId` - Language/locale identifier (e.g., 'en_US', 'fr_FR')
- `partialResults` - Whether to return partial recognition results
- `onDevice` - Whether to use on-device recognition (if available)

**Throws:** 
- `InitializationException` if not initialized
- `MicrophonePermissionDeniedException` if permission denied
- `VoiceRecognitionNotAvailableException` if not available

**Example:**
```dart
await voiceCommands.listen(
  onResult: (text) {
    print('Recognized: $text');
  },
  onError: (error) {
    print('Error: $error');
  },
  localeId: 'en_US',
);
```

##### listenWithCommands()

Starts listening with command processing enabled.

```dart
Future<void> listenWithCommands({
  Function(VoiceCommand, List<String>)? onCommand,
  Function(String)? onUnknown,
  String? localeId,
  bool partialResults = false,
  bool onDevice = false,
})
```

**Parameters:**
- `onCommand` - Callback function called when a command is recognized
- `onUnknown` - Callback function called for unrecognized text
- `localeId` - Language/locale identifier
- `partialResults` - Whether to return partial recognition results
- `onDevice` - Whether to use on-device recognition

**Throws:** `VoiceRecognitionException` if no commands are registered

**Example:**
```dart
await voiceCommands.listenWithCommands(
  onCommand: (command, matches) {
    print('Command executed: ${command.pattern}');
    command.execute(matches);
  },
  onUnknown: (text) {
    print('Unknown text: $text');
  },
);
```

##### stop()

Stops listening for voice input.

```dart
Future<void> stop()
```

**Example:**
```dart
await voiceCommands.stop();
```

##### cancel()

Cancels the current listening session.

```dart
Future<void> cancel()
```

**Example:**
```dart
await voiceCommands.cancel();
```

##### registerCommand()

Registers a single voice command.

```dart
void registerCommand(VoiceCommand command)
```

**Parameters:**
- `command` - The voice command to register

**Example:**
```dart
final command = VoiceCommand(
  pattern: 'open (\\w+)',
  action: (matches) => print('Opening: ${matches[1]}'),
);
voiceCommands.registerCommand(command);
```

##### registerCommands()

Registers multiple voice commands at once.

```dart
void registerCommands(List<VoiceCommand> commands)
```

**Parameters:**
- `commands` - List of voice commands to register

**Example:**
```dart
final commands = [
  VoiceCommand(pattern: 'open (\\w+)', action: (matches) {}),
  VoiceCommand(pattern: 'close (\\w+)', action: (matches) {}),
];
voiceCommands.registerCommands(commands);
```

##### clearCommands()

Removes all registered commands.

```dart
void clearCommands()
```

**Example:**
```dart
voiceCommands.clearCommands();
```

##### dispose()

Cleans up resources and stops any active listening sessions.

```dart
void dispose()
```

**Example:**
```dart
@override
void dispose() {
  voiceCommands.dispose();
  super.dispose();
}
```

### VoiceCommand

Represents a voice command with a pattern and associated action.

#### Constructor

```dart
const VoiceCommand({
  required String pattern,
  required Function(List<String>) action,
  String? description,
  int priority = 0,
})
```

**Parameters:**
- `pattern` - Regular expression pattern to match against recognized speech
- `action` - Function to execute when the command is recognized
- `description` - Optional description of what the command does
- `priority` - Priority level for command matching (higher numbers = higher priority)

**Example:**
```dart
final command = VoiceCommand(
  pattern: 'open (\\w+)',
  action: (matches) {
    final target = matches[1];
    print('Opening: $target');
  },
  description: 'Open an application or file',
  priority: 3,
);
```

#### Properties

- `String pattern` - The regex pattern for matching
- `Function(List<String>) action` - The action to execute
- `String? description` - Optional description
- `int priority` - Priority level

#### Methods

##### matches()

Checks if the given text matches this command's pattern.

```dart
bool matches(String text)
```

**Parameters:**
- `text` - The text to check against the pattern

**Returns:** `bool` - `true` if the text matches, `false` otherwise

**Example:**
```dart
if (command.matches('open file')) {
  print('Command matches!');
}
```

##### extractMatches()

Extracts matches from the given text using this command's pattern.

```dart
List<String>? extractMatches(String text)
```

**Parameters:**
- `text` - The text to extract matches from

**Returns:** `List<String>?` - List of matches or `null` if no match

**Example:**
```dart
final matches = command.extractMatches('open file');
if (matches != null) {
  print('Full match: ${matches[0]}');
  print('First group: ${matches[1]}');
}
```

##### execute()

Executes the command action with the given matches.

```dart
void execute(List<String> matches)
```

**Parameters:**
- `matches` - List of matches to pass to the action

**Example:**
```dart
command.execute(['open file', 'file']);
```

## Exceptions

### VoiceRecognitionNotAvailableException

Thrown when voice recognition is not available on the device.

```dart
const VoiceRecognitionNotAvailableException([String message])
```

### MicrophonePermissionDeniedException

Thrown when microphone permission is denied.

```dart
const MicrophonePermissionDeniedException([String message])
```

### VoiceRecognitionException

Thrown when voice recognition fails.

```dart
const VoiceRecognitionException(String message, [dynamic originalError])
```

### InitializationException

Thrown when initialization fails.

```dart
const InitializationException(String message, [dynamic originalError])
```

## Usage Examples

### Basic Voice Recognition

```dart
import 'package:flutter_voice_commands/flutter_voice_commands.dart';

class VoiceRecognitionExample extends StatefulWidget {
  @override
  _VoiceRecognitionExampleState createState() => _VoiceRecognitionExampleState();
}

class _VoiceRecognitionExampleState extends State<VoiceRecognitionExample> {
  final FlutterVoiceCommands _voiceCommands = FlutterVoiceCommands();
  bool _isListening = false;
  String _recognizedText = '';

  @override
  void initState() {
    super.initState();
    _initializeVoiceCommands();
  }

  Future<void> _initializeVoiceCommands() async {
    try {
      await _voiceCommands.initialize();
    } catch (e) {
      print('Initialization failed: $e');
    }
  }

  Future<void> _startListening() async {
    if (await _voiceCommands.hasPermission()) {
      setState(() => _isListening = true);
      
      await _voiceCommands.listen(
        onResult: (text) {
          setState(() => _recognizedText = text);
        },
        onError: (error) {
          print('Error: $error');
        },
      );
    } else {
      await _voiceCommands.requestPermission();
    }
  }

  Future<void> _stopListening() async {
    await _voiceCommands.stop();
    setState(() => _isListening = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Voice Recognition')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Recognized: $_recognizedText'),
            ElevatedButton(
              onPressed: _isListening ? _stopListening : _startListening,
              child: Text(_isListening ? 'Stop' : 'Start'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _voiceCommands.dispose();
    super.dispose();
  }
}
```

### Command Processing

```dart
void _setupCommands() {
  final commands = [
    VoiceCommand(
      pattern: 'open (\\w+)',
      action: (matches) => _openApplication(matches[1]),
      description: 'Open an application',
      priority: 3,
    ),
    VoiceCommand(
      pattern: 'close (\\w+)',
      action: (matches) => _closeApplication(matches[1]),
      description: 'Close an application',
      priority: 2,
    ),
    VoiceCommand(
      pattern: 'search for (\\w+)',
      action: (matches) => _search(matches[1]),
      description: 'Search for something',
      priority: 1,
    ),
  ];

  _voiceCommands.registerCommands(commands);
}

Future<void> _startCommandListening() async {
  await _voiceCommands.listenWithCommands(
    onCommand: (command, matches) {
      print('Executing command: ${command.description}');
      command.execute(matches);
    },
    onUnknown: (text) {
      print('Unknown command: $text');
    },
  );
}
```

## Platform Support

| Platform | Status | Notes |
|----------|--------|-------|
| Android | ✅ Supported | Requires microphone permission |
| iOS | ✅ Supported | Requires microphone permission |
| Web | ✅ Supported | Uses Web Speech API |
| Windows | ✅ Supported | Requires microphone access |
| macOS | ✅ Supported | Requires microphone permission |
| Linux | ✅ Supported | Requires pulseaudio |

## Best Practices

1. **Always check permissions** before starting voice recognition
2. **Handle errors gracefully** with try-catch blocks
3. **Dispose resources** when done with the voice commands
4. **Use meaningful command patterns** with proper regex
5. **Set appropriate priorities** for command matching
6. **Test on target platforms** to ensure compatibility
7. **Provide user feedback** during voice recognition
8. **Handle edge cases** like network issues or device limitations

## Troubleshooting

### Common Issues

1. **Permission Denied**: Ensure microphone permission is requested and granted
2. **Initialization Failed**: Check device compatibility and dependencies
3. **Commands Not Recognized**: Verify regex patterns and command registration
4. **Performance Issues**: Consider using on-device recognition when available

### Debug Tips

1. Enable debug logging to see recognition status
2. Test with simple commands first
3. Verify platform-specific requirements
4. Check device microphone functionality
