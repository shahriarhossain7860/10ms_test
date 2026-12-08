abstract final class LocaleFormatters {
  static const _banglaDigits = [
    '০',
    '১',
    '২',
    '৩',
    '৪',
    '৫',
    '৬',
    '৭',
    '৮',
    '৯',
  ];

  static String localizeDigits(String value, String languageCode) {
    if (languageCode != 'bn') return value;
    final buffer = StringBuffer();
    for (final rune in value.runes) {
      if (rune >= 48 && rune <= 57) {
        buffer.write(_banglaDigits[rune - 48]);
      } else {
        buffer.writeCharCode(rune);
      }
    }
    return buffer.toString();
  }

  static String formatPublishedTime({
    required String rawTime,
    required String languageCode,
    required String amLabel,
    required String pmLabel,
  }) {
    final parts = rawTime.split(':');
    if (parts.length < 2) {
      return localizeDigits(rawTime, languageCode);
    }
    final hour24 = int.tryParse(parts[0]);
    final minute = int.tryParse(parts[1]);
    if (hour24 == null || minute == null) {
      return localizeDigits(rawTime, languageCode);
    }

    final isPm = hour24 >= 12;
    final hour12 = hour24 % 12 == 0 ? 12 : hour24 % 12;
    final paddedMinute = minute.toString().padLeft(2, '0');
    final period = isPm ? pmLabel : amLabel;
    final formatted = '$hour12:$paddedMinute $period';
    return localizeDigits(formatted, languageCode);
  }
}
