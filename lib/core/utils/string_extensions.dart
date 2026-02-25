extension StringFormatExtension on String {
  /// Converts snake_case to Title Case.
  /// Example: 'program_normal_azami_sure' -> 'Program Normal Azami Sure'
  String toTitleCase() {
    if (isEmpty) return this;
    return split('_').map((word) {
      if (word.isEmpty) return word;
      return word[0].toUpperCase() + word.substring(1).toLowerCase();
    }).join(' ');
  }
}
