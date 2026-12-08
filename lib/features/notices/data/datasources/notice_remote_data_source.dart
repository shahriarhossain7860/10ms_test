import 'package:dio/dio.dart';
import 'package:notice_101/features/notices/data/datasources/mock_notice_adapter.dart';
import 'package:notice_101/features/notices/data/dtos/notices_response_dto.dart';

/// Dio-backed remote data source wired to [MockNoticeAdapter].
class NoticeRemoteDataSource {
  NoticeRemoteDataSource({required MockNoticeAdapter adapter})
    : _adapter = adapter,
      _dio = Dio(
        BaseOptions(
          baseUrl: 'https://mock.notice101.local',
          responseType: ResponseType.json,
        ),
      )..httpClientAdapter = adapter;

  final Dio _dio;
  final MockNoticeAdapter _adapter;

  Future<NoticesResponseDto> fetchNotices({bool unreadOnly = false}) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/notices',
      queryParameters: unreadOnly ? {'filter': 'unread'} : null,
    );
    final data = response.data;
    if (data == null) {
      throw DioException(
        requestOptions: response.requestOptions,
        message: 'Empty response payload',
      );
    }
    return NoticesResponseDto.fromJson(data);
  }

  Future<void> markNoticeRead(String id) async {
    await _dio.post<Map<String, dynamic>>('/notices/$id/read');
  }

  Future<void> markNoticeUnread(String id) async {
    await _dio.post<Map<String, dynamic>>('/notices/$id/unread');
  }

  Future<int> markAllRead() async {
    final response = await _dio.post<Map<String, dynamic>>('/notices/read-all');
    final updated = response.data?['updated'];
    return updated is int ? updated : 0;
  }

  Map<String, bool> get currentReadFlags => _adapter.currentReadFlags;

  void resetInMemoryStore() => _adapter.resetInMemoryStore();
}
