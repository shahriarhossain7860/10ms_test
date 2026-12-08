import 'package:dio/dio.dart';
import 'package:notice_101/features/notices/data/datasources/notice_local_storage.dart';
import 'package:notice_101/features/notices/data/datasources/notice_remote_data_source.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/errors/notice_failure.dart';
import 'package:notice_101/features/notices/domain/repositories/notice_repository.dart';

/// Concrete [NoticeRepository] bridging [NoticeRemoteDataSource] (Dio Mock API)
/// with [NoticeLocalStorage] so read flags persist across restarts.
class NoticeRepositoryImpl implements NoticeRepository {
  NoticeRepositoryImpl({
    required NoticeRemoteDataSource remoteDataSource,
    required NoticeLocalStorage localStorage,
  }) : _remoteDataSource = remoteDataSource,
       _localStorage = localStorage;

  final NoticeRemoteDataSource _remoteDataSource;
  final NoticeLocalStorage _localStorage;

  @override
  Future<List<Notice>> getNotices({bool unreadOnly = false}) async {
    try {
      final response = await _remoteDataSource.fetchNotices(
        unreadOnly: unreadOnly,
      );
      return response.notices.map((dto) => dto.toDomain()).toList();
    } on DioException catch (error) {
      throw _mapDioError(error, isSave: false);
    } catch (_) {
      throw const NoticeFailure.loadFailed();
    }
  }

  @override
  Future<void> markAsRead(String id) async {
    try {
      await _remoteDataSource.markNoticeRead(id);
      await _localStorage.saveReadFlag(id, isRead: true);
    } on DioException catch (error) {
      throw _mapDioError(error, isSave: true);
    } catch (_) {
      throw const NoticeFailure.saveFailed();
    }
  }

  @override
  Future<void> markAsUnread(String id) async {
    try {
      await _remoteDataSource.markNoticeUnread(id);
      await _localStorage.saveReadFlag(id, isRead: false);
    } on DioException catch (error) {
      throw _mapDioError(error, isSave: true);
    } catch (_) {
      throw const NoticeFailure.saveFailed();
    }
  }

  @override
  Future<int> markAllAsRead() async {
    try {
      final updatedCount = await _remoteDataSource.markAllRead();
      await _localStorage.saveReadFlags(_remoteDataSource.currentReadFlags);
      return updatedCount;
    } on DioException catch (error) {
      throw _mapDioError(error, isSave: true);
    } catch (_) {
      throw const NoticeFailure.saveFailed();
    }
  }

  @override
  Future<void> resetLocalReadState() async {
    await _localStorage.clear();
    _remoteDataSource.resetInMemoryStore();
  }

  NoticeFailure _mapDioError(DioException error, {required bool isSave}) {
    if (error.type == DioExceptionType.connectionError ||
        error.type == DioExceptionType.connectionTimeout) {
      return isSave
          ? const NoticeFailure.saveFailed()
          : const NoticeFailure.offline();
    }
    return isSave
        ? const NoticeFailure.saveFailed()
        : const NoticeFailure.loadFailed();
  }
}
