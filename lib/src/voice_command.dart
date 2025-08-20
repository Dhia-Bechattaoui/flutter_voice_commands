/// Represents a voice command with a pattern and associated action.
class VoiceCommand {
  /// Creates a new voice command.
  const VoiceCommand({
    required this.pattern,
    required this.action,
    this.description,
    this.priority = 0,
  });

  /// The regex pattern to match against recognized speech.
  final String pattern;

  /// The action to execute when the command is recognized.
  final Function(List<String> matches) action;

  /// Optional description of what this command does.
  final String? description;

  /// Optional priority for command matching (higher numbers = higher priority).
  final int priority;

  /// Checks if the given text matches this command's pattern.
  bool matches(String text) {
    try {
      final regex = RegExp(pattern, caseSensitive: false);
      return regex.hasMatch(text);
    } catch (e) {
      // Invalid regex pattern
      return false;
    }
  }

  /// Extracts matches from the given text using this command's pattern.
  List<String>? extractMatches(String text) {
    try {
      final regex = RegExp(pattern, caseSensitive: false);
      final match = regex.firstMatch(text);
      if (match != null) {
        final groups = <String>[];
        for (int i = 0; i <= match.groupCount; i++) {
          final group = match.group(i);
          if (group != null) {
            groups.add(group);
          }
        }
        return groups;
      }
      return null;
    } catch (e) {
      // Invalid regex pattern
      return null;
    }
  }

  /// Executes the command action with the given matches.
  void execute(List<String> matches) => action(matches);

  @override
  String toString() {
    return 'VoiceCommand(pattern: $pattern, description: $description, priority: $priority)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is VoiceCommand &&
        other.pattern == pattern &&
        other.description == description &&
        other.priority == priority;
  }

  @override
  int get hashCode {
    return pattern.hashCode ^ description.hashCode ^ priority.hashCode;
  }
}
