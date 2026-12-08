import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:notice_101/features/notices/domain/entities/notice_category.dart';

part 'notice.freezed.dart';

/// Domain entity representing a single student notice.
@freezed
abstract class Notice with _$Notice {
  const Notice._();

  const factory Notice({
    required String id,
    required NoticeCategory category,
    required String titleEn,
    required String titleBn,
    required String bodyEn,
    required String bodyBn,
    required String publishedAt,
    required bool isRead,
    String? attachmentUrl,
    String? attachmentLabelEn,
    String? attachmentLabelBn,
  }) = _Notice;

  String localizedTitle(String languageCode) =>
      languageCode == 'bn' ? titleBn : titleEn;

  String localizedBody(String languageCode) =>
      languageCode == 'bn' ? bodyBn : bodyEn;

  String? localizedAttachmentLabel(String languageCode) {
    if (languageCode == 'bn') {
      return attachmentLabelBn ?? attachmentLabelEn;
    }
    return attachmentLabelEn ?? attachmentLabelBn;
  }

  bool get hasAttachment => attachmentUrl != null && attachmentUrl!.isNotEmpty;
}
