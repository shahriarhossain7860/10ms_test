/// Categories assigned to school notices.
enum NoticeCategory {
  exams('exams'),
  classes('classes'),
  general('general');

  const NoticeCategory(this.apiValue);

  final String apiValue;

  static NoticeCategory fromApiValue(String value) {
    return switch (value.toLowerCase()) {
      'exams' => NoticeCategory.exams,
      'classes' => NoticeCategory.classes,
      _ => NoticeCategory.general,
    };
  }
}
