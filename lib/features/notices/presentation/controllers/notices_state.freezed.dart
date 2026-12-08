// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notices_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NoticeUiFeedback {

 int get eventId;
/// Create a copy of NoticeUiFeedback
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticeUiFeedbackCopyWith<NoticeUiFeedback> get copyWith => _$NoticeUiFeedbackCopyWithImpl<NoticeUiFeedback>(this as NoticeUiFeedback, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeUiFeedback&&(identical(other.eventId, eventId) || other.eventId == eventId));
}


@override
int get hashCode => Object.hash(runtimeType,eventId);

@override
String toString() {
  return 'NoticeUiFeedback(eventId: $eventId)';
}


}

/// @nodoc
abstract mixin class $NoticeUiFeedbackCopyWith<$Res>  {
  factory $NoticeUiFeedbackCopyWith(NoticeUiFeedback value, $Res Function(NoticeUiFeedback) _then) = _$NoticeUiFeedbackCopyWithImpl;
@useResult
$Res call({
 int eventId
});




}
/// @nodoc
class _$NoticeUiFeedbackCopyWithImpl<$Res>
    implements $NoticeUiFeedbackCopyWith<$Res> {
  _$NoticeUiFeedbackCopyWithImpl(this._self, this._then);

  final NoticeUiFeedback _self;
  final $Res Function(NoticeUiFeedback) _then;

/// Create a copy of NoticeUiFeedback
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? eventId = null,}) {
  return _then(_self.copyWith(
eventId: null == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [NoticeUiFeedback].
extension NoticeUiFeedbackPatterns on NoticeUiFeedback {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( MarkReadFailedFeedback value)?  markReadFailed,TResult Function( MarkUnreadFailedFeedback value)?  markUnreadFailed,TResult Function( MarkAllReadFailedFeedback value)?  markAllReadFailed,TResult Function( RefreshFailedFeedback value)?  refreshFailed,TResult Function( SwipeMarkedReadFeedback value)?  swipeMarkedRead,TResult Function( SwipeMarkedUnreadFeedback value)?  swipeMarkedUnread,TResult Function( MarkedAllReadFeedback value)?  markedAllRead,required TResult orElse(),}){
final _that = this;
switch (_that) {
case MarkReadFailedFeedback() when markReadFailed != null:
return markReadFailed(_that);case MarkUnreadFailedFeedback() when markUnreadFailed != null:
return markUnreadFailed(_that);case MarkAllReadFailedFeedback() when markAllReadFailed != null:
return markAllReadFailed(_that);case RefreshFailedFeedback() when refreshFailed != null:
return refreshFailed(_that);case SwipeMarkedReadFeedback() when swipeMarkedRead != null:
return swipeMarkedRead(_that);case SwipeMarkedUnreadFeedback() when swipeMarkedUnread != null:
return swipeMarkedUnread(_that);case MarkedAllReadFeedback() when markedAllRead != null:
return markedAllRead(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( MarkReadFailedFeedback value)  markReadFailed,required TResult Function( MarkUnreadFailedFeedback value)  markUnreadFailed,required TResult Function( MarkAllReadFailedFeedback value)  markAllReadFailed,required TResult Function( RefreshFailedFeedback value)  refreshFailed,required TResult Function( SwipeMarkedReadFeedback value)  swipeMarkedRead,required TResult Function( SwipeMarkedUnreadFeedback value)  swipeMarkedUnread,required TResult Function( MarkedAllReadFeedback value)  markedAllRead,}){
final _that = this;
switch (_that) {
case MarkReadFailedFeedback():
return markReadFailed(_that);case MarkUnreadFailedFeedback():
return markUnreadFailed(_that);case MarkAllReadFailedFeedback():
return markAllReadFailed(_that);case RefreshFailedFeedback():
return refreshFailed(_that);case SwipeMarkedReadFeedback():
return swipeMarkedRead(_that);case SwipeMarkedUnreadFeedback():
return swipeMarkedUnread(_that);case MarkedAllReadFeedback():
return markedAllRead(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( MarkReadFailedFeedback value)?  markReadFailed,TResult? Function( MarkUnreadFailedFeedback value)?  markUnreadFailed,TResult? Function( MarkAllReadFailedFeedback value)?  markAllReadFailed,TResult? Function( RefreshFailedFeedback value)?  refreshFailed,TResult? Function( SwipeMarkedReadFeedback value)?  swipeMarkedRead,TResult? Function( SwipeMarkedUnreadFeedback value)?  swipeMarkedUnread,TResult? Function( MarkedAllReadFeedback value)?  markedAllRead,}){
final _that = this;
switch (_that) {
case MarkReadFailedFeedback() when markReadFailed != null:
return markReadFailed(_that);case MarkUnreadFailedFeedback() when markUnreadFailed != null:
return markUnreadFailed(_that);case MarkAllReadFailedFeedback() when markAllReadFailed != null:
return markAllReadFailed(_that);case RefreshFailedFeedback() when refreshFailed != null:
return refreshFailed(_that);case SwipeMarkedReadFeedback() when swipeMarkedRead != null:
return swipeMarkedRead(_that);case SwipeMarkedUnreadFeedback() when swipeMarkedUnread != null:
return swipeMarkedUnread(_that);case MarkedAllReadFeedback() when markedAllRead != null:
return markedAllRead(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int eventId,  String noticeId)?  markReadFailed,TResult Function( int eventId,  String noticeId)?  markUnreadFailed,TResult Function( int eventId)?  markAllReadFailed,TResult Function( int eventId)?  refreshFailed,TResult Function( int eventId,  String noticeId)?  swipeMarkedRead,TResult Function( int eventId,  String noticeId)?  swipeMarkedUnread,TResult Function( int eventId)?  markedAllRead,required TResult orElse(),}) {final _that = this;
switch (_that) {
case MarkReadFailedFeedback() when markReadFailed != null:
return markReadFailed(_that.eventId,_that.noticeId);case MarkUnreadFailedFeedback() when markUnreadFailed != null:
return markUnreadFailed(_that.eventId,_that.noticeId);case MarkAllReadFailedFeedback() when markAllReadFailed != null:
return markAllReadFailed(_that.eventId);case RefreshFailedFeedback() when refreshFailed != null:
return refreshFailed(_that.eventId);case SwipeMarkedReadFeedback() when swipeMarkedRead != null:
return swipeMarkedRead(_that.eventId,_that.noticeId);case SwipeMarkedUnreadFeedback() when swipeMarkedUnread != null:
return swipeMarkedUnread(_that.eventId,_that.noticeId);case MarkedAllReadFeedback() when markedAllRead != null:
return markedAllRead(_that.eventId);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int eventId,  String noticeId)  markReadFailed,required TResult Function( int eventId,  String noticeId)  markUnreadFailed,required TResult Function( int eventId)  markAllReadFailed,required TResult Function( int eventId)  refreshFailed,required TResult Function( int eventId,  String noticeId)  swipeMarkedRead,required TResult Function( int eventId,  String noticeId)  swipeMarkedUnread,required TResult Function( int eventId)  markedAllRead,}) {final _that = this;
switch (_that) {
case MarkReadFailedFeedback():
return markReadFailed(_that.eventId,_that.noticeId);case MarkUnreadFailedFeedback():
return markUnreadFailed(_that.eventId,_that.noticeId);case MarkAllReadFailedFeedback():
return markAllReadFailed(_that.eventId);case RefreshFailedFeedback():
return refreshFailed(_that.eventId);case SwipeMarkedReadFeedback():
return swipeMarkedRead(_that.eventId,_that.noticeId);case SwipeMarkedUnreadFeedback():
return swipeMarkedUnread(_that.eventId,_that.noticeId);case MarkedAllReadFeedback():
return markedAllRead(_that.eventId);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int eventId,  String noticeId)?  markReadFailed,TResult? Function( int eventId,  String noticeId)?  markUnreadFailed,TResult? Function( int eventId)?  markAllReadFailed,TResult? Function( int eventId)?  refreshFailed,TResult? Function( int eventId,  String noticeId)?  swipeMarkedRead,TResult? Function( int eventId,  String noticeId)?  swipeMarkedUnread,TResult? Function( int eventId)?  markedAllRead,}) {final _that = this;
switch (_that) {
case MarkReadFailedFeedback() when markReadFailed != null:
return markReadFailed(_that.eventId,_that.noticeId);case MarkUnreadFailedFeedback() when markUnreadFailed != null:
return markUnreadFailed(_that.eventId,_that.noticeId);case MarkAllReadFailedFeedback() when markAllReadFailed != null:
return markAllReadFailed(_that.eventId);case RefreshFailedFeedback() when refreshFailed != null:
return refreshFailed(_that.eventId);case SwipeMarkedReadFeedback() when swipeMarkedRead != null:
return swipeMarkedRead(_that.eventId,_that.noticeId);case SwipeMarkedUnreadFeedback() when swipeMarkedUnread != null:
return swipeMarkedUnread(_that.eventId,_that.noticeId);case MarkedAllReadFeedback() when markedAllRead != null:
return markedAllRead(_that.eventId);case _:
  return null;

}
}

}

/// @nodoc


class MarkReadFailedFeedback implements NoticeUiFeedback {
  const MarkReadFailedFeedback({required this.eventId, required this.noticeId});
  

@override final  int eventId;
 final  String noticeId;

/// Create a copy of NoticeUiFeedback
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarkReadFailedFeedbackCopyWith<MarkReadFailedFeedback> get copyWith => _$MarkReadFailedFeedbackCopyWithImpl<MarkReadFailedFeedback>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarkReadFailedFeedback&&(identical(other.eventId, eventId) || other.eventId == eventId)&&(identical(other.noticeId, noticeId) || other.noticeId == noticeId));
}


@override
int get hashCode => Object.hash(runtimeType,eventId,noticeId);

@override
String toString() {
  return 'NoticeUiFeedback.markReadFailed(eventId: $eventId, noticeId: $noticeId)';
}


}

/// @nodoc
abstract mixin class $MarkReadFailedFeedbackCopyWith<$Res> implements $NoticeUiFeedbackCopyWith<$Res> {
  factory $MarkReadFailedFeedbackCopyWith(MarkReadFailedFeedback value, $Res Function(MarkReadFailedFeedback) _then) = _$MarkReadFailedFeedbackCopyWithImpl;
@override @useResult
$Res call({
 int eventId, String noticeId
});




}
/// @nodoc
class _$MarkReadFailedFeedbackCopyWithImpl<$Res>
    implements $MarkReadFailedFeedbackCopyWith<$Res> {
  _$MarkReadFailedFeedbackCopyWithImpl(this._self, this._then);

  final MarkReadFailedFeedback _self;
  final $Res Function(MarkReadFailedFeedback) _then;

/// Create a copy of NoticeUiFeedback
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? eventId = null,Object? noticeId = null,}) {
  return _then(MarkReadFailedFeedback(
eventId: null == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as int,noticeId: null == noticeId ? _self.noticeId : noticeId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarkUnreadFailedFeedback implements NoticeUiFeedback {
  const MarkUnreadFailedFeedback({required this.eventId, required this.noticeId});
  

@override final  int eventId;
 final  String noticeId;

/// Create a copy of NoticeUiFeedback
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarkUnreadFailedFeedbackCopyWith<MarkUnreadFailedFeedback> get copyWith => _$MarkUnreadFailedFeedbackCopyWithImpl<MarkUnreadFailedFeedback>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarkUnreadFailedFeedback&&(identical(other.eventId, eventId) || other.eventId == eventId)&&(identical(other.noticeId, noticeId) || other.noticeId == noticeId));
}


@override
int get hashCode => Object.hash(runtimeType,eventId,noticeId);

@override
String toString() {
  return 'NoticeUiFeedback.markUnreadFailed(eventId: $eventId, noticeId: $noticeId)';
}


}

/// @nodoc
abstract mixin class $MarkUnreadFailedFeedbackCopyWith<$Res> implements $NoticeUiFeedbackCopyWith<$Res> {
  factory $MarkUnreadFailedFeedbackCopyWith(MarkUnreadFailedFeedback value, $Res Function(MarkUnreadFailedFeedback) _then) = _$MarkUnreadFailedFeedbackCopyWithImpl;
@override @useResult
$Res call({
 int eventId, String noticeId
});




}
/// @nodoc
class _$MarkUnreadFailedFeedbackCopyWithImpl<$Res>
    implements $MarkUnreadFailedFeedbackCopyWith<$Res> {
  _$MarkUnreadFailedFeedbackCopyWithImpl(this._self, this._then);

  final MarkUnreadFailedFeedback _self;
  final $Res Function(MarkUnreadFailedFeedback) _then;

/// Create a copy of NoticeUiFeedback
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? eventId = null,Object? noticeId = null,}) {
  return _then(MarkUnreadFailedFeedback(
eventId: null == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as int,noticeId: null == noticeId ? _self.noticeId : noticeId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarkAllReadFailedFeedback implements NoticeUiFeedback {
  const MarkAllReadFailedFeedback({required this.eventId});
  

@override final  int eventId;

/// Create a copy of NoticeUiFeedback
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarkAllReadFailedFeedbackCopyWith<MarkAllReadFailedFeedback> get copyWith => _$MarkAllReadFailedFeedbackCopyWithImpl<MarkAllReadFailedFeedback>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarkAllReadFailedFeedback&&(identical(other.eventId, eventId) || other.eventId == eventId));
}


@override
int get hashCode => Object.hash(runtimeType,eventId);

@override
String toString() {
  return 'NoticeUiFeedback.markAllReadFailed(eventId: $eventId)';
}


}

/// @nodoc
abstract mixin class $MarkAllReadFailedFeedbackCopyWith<$Res> implements $NoticeUiFeedbackCopyWith<$Res> {
  factory $MarkAllReadFailedFeedbackCopyWith(MarkAllReadFailedFeedback value, $Res Function(MarkAllReadFailedFeedback) _then) = _$MarkAllReadFailedFeedbackCopyWithImpl;
@override @useResult
$Res call({
 int eventId
});




}
/// @nodoc
class _$MarkAllReadFailedFeedbackCopyWithImpl<$Res>
    implements $MarkAllReadFailedFeedbackCopyWith<$Res> {
  _$MarkAllReadFailedFeedbackCopyWithImpl(this._self, this._then);

  final MarkAllReadFailedFeedback _self;
  final $Res Function(MarkAllReadFailedFeedback) _then;

/// Create a copy of NoticeUiFeedback
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? eventId = null,}) {
  return _then(MarkAllReadFailedFeedback(
eventId: null == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class RefreshFailedFeedback implements NoticeUiFeedback {
  const RefreshFailedFeedback({required this.eventId});
  

@override final  int eventId;

/// Create a copy of NoticeUiFeedback
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RefreshFailedFeedbackCopyWith<RefreshFailedFeedback> get copyWith => _$RefreshFailedFeedbackCopyWithImpl<RefreshFailedFeedback>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RefreshFailedFeedback&&(identical(other.eventId, eventId) || other.eventId == eventId));
}


@override
int get hashCode => Object.hash(runtimeType,eventId);

@override
String toString() {
  return 'NoticeUiFeedback.refreshFailed(eventId: $eventId)';
}


}

/// @nodoc
abstract mixin class $RefreshFailedFeedbackCopyWith<$Res> implements $NoticeUiFeedbackCopyWith<$Res> {
  factory $RefreshFailedFeedbackCopyWith(RefreshFailedFeedback value, $Res Function(RefreshFailedFeedback) _then) = _$RefreshFailedFeedbackCopyWithImpl;
@override @useResult
$Res call({
 int eventId
});




}
/// @nodoc
class _$RefreshFailedFeedbackCopyWithImpl<$Res>
    implements $RefreshFailedFeedbackCopyWith<$Res> {
  _$RefreshFailedFeedbackCopyWithImpl(this._self, this._then);

  final RefreshFailedFeedback _self;
  final $Res Function(RefreshFailedFeedback) _then;

/// Create a copy of NoticeUiFeedback
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? eventId = null,}) {
  return _then(RefreshFailedFeedback(
eventId: null == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class SwipeMarkedReadFeedback implements NoticeUiFeedback {
  const SwipeMarkedReadFeedback({required this.eventId, required this.noticeId});
  

@override final  int eventId;
 final  String noticeId;

/// Create a copy of NoticeUiFeedback
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SwipeMarkedReadFeedbackCopyWith<SwipeMarkedReadFeedback> get copyWith => _$SwipeMarkedReadFeedbackCopyWithImpl<SwipeMarkedReadFeedback>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SwipeMarkedReadFeedback&&(identical(other.eventId, eventId) || other.eventId == eventId)&&(identical(other.noticeId, noticeId) || other.noticeId == noticeId));
}


@override
int get hashCode => Object.hash(runtimeType,eventId,noticeId);

@override
String toString() {
  return 'NoticeUiFeedback.swipeMarkedRead(eventId: $eventId, noticeId: $noticeId)';
}


}

/// @nodoc
abstract mixin class $SwipeMarkedReadFeedbackCopyWith<$Res> implements $NoticeUiFeedbackCopyWith<$Res> {
  factory $SwipeMarkedReadFeedbackCopyWith(SwipeMarkedReadFeedback value, $Res Function(SwipeMarkedReadFeedback) _then) = _$SwipeMarkedReadFeedbackCopyWithImpl;
@override @useResult
$Res call({
 int eventId, String noticeId
});




}
/// @nodoc
class _$SwipeMarkedReadFeedbackCopyWithImpl<$Res>
    implements $SwipeMarkedReadFeedbackCopyWith<$Res> {
  _$SwipeMarkedReadFeedbackCopyWithImpl(this._self, this._then);

  final SwipeMarkedReadFeedback _self;
  final $Res Function(SwipeMarkedReadFeedback) _then;

/// Create a copy of NoticeUiFeedback
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? eventId = null,Object? noticeId = null,}) {
  return _then(SwipeMarkedReadFeedback(
eventId: null == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as int,noticeId: null == noticeId ? _self.noticeId : noticeId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class SwipeMarkedUnreadFeedback implements NoticeUiFeedback {
  const SwipeMarkedUnreadFeedback({required this.eventId, required this.noticeId});
  

@override final  int eventId;
 final  String noticeId;

/// Create a copy of NoticeUiFeedback
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SwipeMarkedUnreadFeedbackCopyWith<SwipeMarkedUnreadFeedback> get copyWith => _$SwipeMarkedUnreadFeedbackCopyWithImpl<SwipeMarkedUnreadFeedback>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SwipeMarkedUnreadFeedback&&(identical(other.eventId, eventId) || other.eventId == eventId)&&(identical(other.noticeId, noticeId) || other.noticeId == noticeId));
}


@override
int get hashCode => Object.hash(runtimeType,eventId,noticeId);

@override
String toString() {
  return 'NoticeUiFeedback.swipeMarkedUnread(eventId: $eventId, noticeId: $noticeId)';
}


}

/// @nodoc
abstract mixin class $SwipeMarkedUnreadFeedbackCopyWith<$Res> implements $NoticeUiFeedbackCopyWith<$Res> {
  factory $SwipeMarkedUnreadFeedbackCopyWith(SwipeMarkedUnreadFeedback value, $Res Function(SwipeMarkedUnreadFeedback) _then) = _$SwipeMarkedUnreadFeedbackCopyWithImpl;
@override @useResult
$Res call({
 int eventId, String noticeId
});




}
/// @nodoc
class _$SwipeMarkedUnreadFeedbackCopyWithImpl<$Res>
    implements $SwipeMarkedUnreadFeedbackCopyWith<$Res> {
  _$SwipeMarkedUnreadFeedbackCopyWithImpl(this._self, this._then);

  final SwipeMarkedUnreadFeedback _self;
  final $Res Function(SwipeMarkedUnreadFeedback) _then;

/// Create a copy of NoticeUiFeedback
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? eventId = null,Object? noticeId = null,}) {
  return _then(SwipeMarkedUnreadFeedback(
eventId: null == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as int,noticeId: null == noticeId ? _self.noticeId : noticeId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarkedAllReadFeedback implements NoticeUiFeedback {
  const MarkedAllReadFeedback({required this.eventId});
  

@override final  int eventId;

/// Create a copy of NoticeUiFeedback
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarkedAllReadFeedbackCopyWith<MarkedAllReadFeedback> get copyWith => _$MarkedAllReadFeedbackCopyWithImpl<MarkedAllReadFeedback>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarkedAllReadFeedback&&(identical(other.eventId, eventId) || other.eventId == eventId));
}


@override
int get hashCode => Object.hash(runtimeType,eventId);

@override
String toString() {
  return 'NoticeUiFeedback.markedAllRead(eventId: $eventId)';
}


}

/// @nodoc
abstract mixin class $MarkedAllReadFeedbackCopyWith<$Res> implements $NoticeUiFeedbackCopyWith<$Res> {
  factory $MarkedAllReadFeedbackCopyWith(MarkedAllReadFeedback value, $Res Function(MarkedAllReadFeedback) _then) = _$MarkedAllReadFeedbackCopyWithImpl;
@override @useResult
$Res call({
 int eventId
});




}
/// @nodoc
class _$MarkedAllReadFeedbackCopyWithImpl<$Res>
    implements $MarkedAllReadFeedbackCopyWith<$Res> {
  _$MarkedAllReadFeedbackCopyWithImpl(this._self, this._then);

  final MarkedAllReadFeedback _self;
  final $Res Function(MarkedAllReadFeedback) _then;

/// Create a copy of NoticeUiFeedback
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? eventId = null,}) {
  return _then(MarkedAllReadFeedback(
eventId: null == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$NoticesState {

 List<Notice> get notices; bool get isInitialLoading; bool get isRefreshing; NoticeFailure? get loadFailure; NoticeStatusFilter get statusFilter; NoticeCategory? get selectedCategory; Set<String> get expandedIds; Set<String> get keptVisibleInUnreadIds; Set<String> get inFlightIds; bool get isMarkingAllRead; NoticeUiFeedback? get feedback;
/// Create a copy of NoticesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticesStateCopyWith<NoticesState> get copyWith => _$NoticesStateCopyWithImpl<NoticesState>(this as NoticesState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticesState&&const DeepCollectionEquality().equals(other.notices, notices)&&(identical(other.isInitialLoading, isInitialLoading) || other.isInitialLoading == isInitialLoading)&&(identical(other.isRefreshing, isRefreshing) || other.isRefreshing == isRefreshing)&&(identical(other.loadFailure, loadFailure) || other.loadFailure == loadFailure)&&(identical(other.statusFilter, statusFilter) || other.statusFilter == statusFilter)&&(identical(other.selectedCategory, selectedCategory) || other.selectedCategory == selectedCategory)&&const DeepCollectionEquality().equals(other.expandedIds, expandedIds)&&const DeepCollectionEquality().equals(other.keptVisibleInUnreadIds, keptVisibleInUnreadIds)&&const DeepCollectionEquality().equals(other.inFlightIds, inFlightIds)&&(identical(other.isMarkingAllRead, isMarkingAllRead) || other.isMarkingAllRead == isMarkingAllRead)&&(identical(other.feedback, feedback) || other.feedback == feedback));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(notices),isInitialLoading,isRefreshing,loadFailure,statusFilter,selectedCategory,const DeepCollectionEquality().hash(expandedIds),const DeepCollectionEquality().hash(keptVisibleInUnreadIds),const DeepCollectionEquality().hash(inFlightIds),isMarkingAllRead,feedback);

@override
String toString() {
  return 'NoticesState(notices: $notices, isInitialLoading: $isInitialLoading, isRefreshing: $isRefreshing, loadFailure: $loadFailure, statusFilter: $statusFilter, selectedCategory: $selectedCategory, expandedIds: $expandedIds, keptVisibleInUnreadIds: $keptVisibleInUnreadIds, inFlightIds: $inFlightIds, isMarkingAllRead: $isMarkingAllRead, feedback: $feedback)';
}


}

/// @nodoc
abstract mixin class $NoticesStateCopyWith<$Res>  {
  factory $NoticesStateCopyWith(NoticesState value, $Res Function(NoticesState) _then) = _$NoticesStateCopyWithImpl;
@useResult
$Res call({
 List<Notice> notices, bool isInitialLoading, bool isRefreshing, NoticeFailure? loadFailure, NoticeStatusFilter statusFilter, NoticeCategory? selectedCategory, Set<String> expandedIds, Set<String> keptVisibleInUnreadIds, Set<String> inFlightIds, bool isMarkingAllRead, NoticeUiFeedback? feedback
});


$NoticeFailureCopyWith<$Res>? get loadFailure;$NoticeUiFeedbackCopyWith<$Res>? get feedback;

}
/// @nodoc
class _$NoticesStateCopyWithImpl<$Res>
    implements $NoticesStateCopyWith<$Res> {
  _$NoticesStateCopyWithImpl(this._self, this._then);

  final NoticesState _self;
  final $Res Function(NoticesState) _then;

/// Create a copy of NoticesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? notices = null,Object? isInitialLoading = null,Object? isRefreshing = null,Object? loadFailure = freezed,Object? statusFilter = null,Object? selectedCategory = freezed,Object? expandedIds = null,Object? keptVisibleInUnreadIds = null,Object? inFlightIds = null,Object? isMarkingAllRead = null,Object? feedback = freezed,}) {
  return _then(_self.copyWith(
notices: null == notices ? _self.notices : notices // ignore: cast_nullable_to_non_nullable
as List<Notice>,isInitialLoading: null == isInitialLoading ? _self.isInitialLoading : isInitialLoading // ignore: cast_nullable_to_non_nullable
as bool,isRefreshing: null == isRefreshing ? _self.isRefreshing : isRefreshing // ignore: cast_nullable_to_non_nullable
as bool,loadFailure: freezed == loadFailure ? _self.loadFailure : loadFailure // ignore: cast_nullable_to_non_nullable
as NoticeFailure?,statusFilter: null == statusFilter ? _self.statusFilter : statusFilter // ignore: cast_nullable_to_non_nullable
as NoticeStatusFilter,selectedCategory: freezed == selectedCategory ? _self.selectedCategory : selectedCategory // ignore: cast_nullable_to_non_nullable
as NoticeCategory?,expandedIds: null == expandedIds ? _self.expandedIds : expandedIds // ignore: cast_nullable_to_non_nullable
as Set<String>,keptVisibleInUnreadIds: null == keptVisibleInUnreadIds ? _self.keptVisibleInUnreadIds : keptVisibleInUnreadIds // ignore: cast_nullable_to_non_nullable
as Set<String>,inFlightIds: null == inFlightIds ? _self.inFlightIds : inFlightIds // ignore: cast_nullable_to_non_nullable
as Set<String>,isMarkingAllRead: null == isMarkingAllRead ? _self.isMarkingAllRead : isMarkingAllRead // ignore: cast_nullable_to_non_nullable
as bool,feedback: freezed == feedback ? _self.feedback : feedback // ignore: cast_nullable_to_non_nullable
as NoticeUiFeedback?,
  ));
}
/// Create a copy of NoticesState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoticeFailureCopyWith<$Res>? get loadFailure {
    if (_self.loadFailure == null) {
    return null;
  }

  return $NoticeFailureCopyWith<$Res>(_self.loadFailure!, (value) {
    return _then(_self.copyWith(loadFailure: value));
  });
}/// Create a copy of NoticesState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoticeUiFeedbackCopyWith<$Res>? get feedback {
    if (_self.feedback == null) {
    return null;
  }

  return $NoticeUiFeedbackCopyWith<$Res>(_self.feedback!, (value) {
    return _then(_self.copyWith(feedback: value));
  });
}
}


/// Adds pattern-matching-related methods to [NoticesState].
extension NoticesStatePatterns on NoticesState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticesState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoticesState() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticesState value)  $default,){
final _that = this;
switch (_that) {
case _NoticesState():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticesState value)?  $default,){
final _that = this;
switch (_that) {
case _NoticesState() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Notice> notices,  bool isInitialLoading,  bool isRefreshing,  NoticeFailure? loadFailure,  NoticeStatusFilter statusFilter,  NoticeCategory? selectedCategory,  Set<String> expandedIds,  Set<String> keptVisibleInUnreadIds,  Set<String> inFlightIds,  bool isMarkingAllRead,  NoticeUiFeedback? feedback)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoticesState() when $default != null:
return $default(_that.notices,_that.isInitialLoading,_that.isRefreshing,_that.loadFailure,_that.statusFilter,_that.selectedCategory,_that.expandedIds,_that.keptVisibleInUnreadIds,_that.inFlightIds,_that.isMarkingAllRead,_that.feedback);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Notice> notices,  bool isInitialLoading,  bool isRefreshing,  NoticeFailure? loadFailure,  NoticeStatusFilter statusFilter,  NoticeCategory? selectedCategory,  Set<String> expandedIds,  Set<String> keptVisibleInUnreadIds,  Set<String> inFlightIds,  bool isMarkingAllRead,  NoticeUiFeedback? feedback)  $default,) {final _that = this;
switch (_that) {
case _NoticesState():
return $default(_that.notices,_that.isInitialLoading,_that.isRefreshing,_that.loadFailure,_that.statusFilter,_that.selectedCategory,_that.expandedIds,_that.keptVisibleInUnreadIds,_that.inFlightIds,_that.isMarkingAllRead,_that.feedback);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Notice> notices,  bool isInitialLoading,  bool isRefreshing,  NoticeFailure? loadFailure,  NoticeStatusFilter statusFilter,  NoticeCategory? selectedCategory,  Set<String> expandedIds,  Set<String> keptVisibleInUnreadIds,  Set<String> inFlightIds,  bool isMarkingAllRead,  NoticeUiFeedback? feedback)?  $default,) {final _that = this;
switch (_that) {
case _NoticesState() when $default != null:
return $default(_that.notices,_that.isInitialLoading,_that.isRefreshing,_that.loadFailure,_that.statusFilter,_that.selectedCategory,_that.expandedIds,_that.keptVisibleInUnreadIds,_that.inFlightIds,_that.isMarkingAllRead,_that.feedback);case _:
  return null;

}
}

}

/// @nodoc


class _NoticesState extends NoticesState {
  const _NoticesState({final  List<Notice> notices = const <Notice>[], this.isInitialLoading = true, this.isRefreshing = false, this.loadFailure, this.statusFilter = NoticeStatusFilter.all, this.selectedCategory, final  Set<String> expandedIds = const <String>{}, final  Set<String> keptVisibleInUnreadIds = const <String>{}, final  Set<String> inFlightIds = const <String>{}, this.isMarkingAllRead = false, this.feedback}): _notices = notices,_expandedIds = expandedIds,_keptVisibleInUnreadIds = keptVisibleInUnreadIds,_inFlightIds = inFlightIds,super._();
  

 final  List<Notice> _notices;
@override@JsonKey() List<Notice> get notices {
  if (_notices is EqualUnmodifiableListView) return _notices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_notices);
}

@override@JsonKey() final  bool isInitialLoading;
@override@JsonKey() final  bool isRefreshing;
@override final  NoticeFailure? loadFailure;
@override@JsonKey() final  NoticeStatusFilter statusFilter;
@override final  NoticeCategory? selectedCategory;
 final  Set<String> _expandedIds;
@override@JsonKey() Set<String> get expandedIds {
  if (_expandedIds is EqualUnmodifiableSetView) return _expandedIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_expandedIds);
}

 final  Set<String> _keptVisibleInUnreadIds;
@override@JsonKey() Set<String> get keptVisibleInUnreadIds {
  if (_keptVisibleInUnreadIds is EqualUnmodifiableSetView) return _keptVisibleInUnreadIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_keptVisibleInUnreadIds);
}

 final  Set<String> _inFlightIds;
@override@JsonKey() Set<String> get inFlightIds {
  if (_inFlightIds is EqualUnmodifiableSetView) return _inFlightIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_inFlightIds);
}

@override@JsonKey() final  bool isMarkingAllRead;
@override final  NoticeUiFeedback? feedback;

/// Create a copy of NoticesState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticesStateCopyWith<_NoticesState> get copyWith => __$NoticesStateCopyWithImpl<_NoticesState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticesState&&const DeepCollectionEquality().equals(other._notices, _notices)&&(identical(other.isInitialLoading, isInitialLoading) || other.isInitialLoading == isInitialLoading)&&(identical(other.isRefreshing, isRefreshing) || other.isRefreshing == isRefreshing)&&(identical(other.loadFailure, loadFailure) || other.loadFailure == loadFailure)&&(identical(other.statusFilter, statusFilter) || other.statusFilter == statusFilter)&&(identical(other.selectedCategory, selectedCategory) || other.selectedCategory == selectedCategory)&&const DeepCollectionEquality().equals(other._expandedIds, _expandedIds)&&const DeepCollectionEquality().equals(other._keptVisibleInUnreadIds, _keptVisibleInUnreadIds)&&const DeepCollectionEquality().equals(other._inFlightIds, _inFlightIds)&&(identical(other.isMarkingAllRead, isMarkingAllRead) || other.isMarkingAllRead == isMarkingAllRead)&&(identical(other.feedback, feedback) || other.feedback == feedback));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_notices),isInitialLoading,isRefreshing,loadFailure,statusFilter,selectedCategory,const DeepCollectionEquality().hash(_expandedIds),const DeepCollectionEquality().hash(_keptVisibleInUnreadIds),const DeepCollectionEquality().hash(_inFlightIds),isMarkingAllRead,feedback);

@override
String toString() {
  return 'NoticesState(notices: $notices, isInitialLoading: $isInitialLoading, isRefreshing: $isRefreshing, loadFailure: $loadFailure, statusFilter: $statusFilter, selectedCategory: $selectedCategory, expandedIds: $expandedIds, keptVisibleInUnreadIds: $keptVisibleInUnreadIds, inFlightIds: $inFlightIds, isMarkingAllRead: $isMarkingAllRead, feedback: $feedback)';
}


}

/// @nodoc
abstract mixin class _$NoticesStateCopyWith<$Res> implements $NoticesStateCopyWith<$Res> {
  factory _$NoticesStateCopyWith(_NoticesState value, $Res Function(_NoticesState) _then) = __$NoticesStateCopyWithImpl;
@override @useResult
$Res call({
 List<Notice> notices, bool isInitialLoading, bool isRefreshing, NoticeFailure? loadFailure, NoticeStatusFilter statusFilter, NoticeCategory? selectedCategory, Set<String> expandedIds, Set<String> keptVisibleInUnreadIds, Set<String> inFlightIds, bool isMarkingAllRead, NoticeUiFeedback? feedback
});


@override $NoticeFailureCopyWith<$Res>? get loadFailure;@override $NoticeUiFeedbackCopyWith<$Res>? get feedback;

}
/// @nodoc
class __$NoticesStateCopyWithImpl<$Res>
    implements _$NoticesStateCopyWith<$Res> {
  __$NoticesStateCopyWithImpl(this._self, this._then);

  final _NoticesState _self;
  final $Res Function(_NoticesState) _then;

/// Create a copy of NoticesState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? notices = null,Object? isInitialLoading = null,Object? isRefreshing = null,Object? loadFailure = freezed,Object? statusFilter = null,Object? selectedCategory = freezed,Object? expandedIds = null,Object? keptVisibleInUnreadIds = null,Object? inFlightIds = null,Object? isMarkingAllRead = null,Object? feedback = freezed,}) {
  return _then(_NoticesState(
notices: null == notices ? _self._notices : notices // ignore: cast_nullable_to_non_nullable
as List<Notice>,isInitialLoading: null == isInitialLoading ? _self.isInitialLoading : isInitialLoading // ignore: cast_nullable_to_non_nullable
as bool,isRefreshing: null == isRefreshing ? _self.isRefreshing : isRefreshing // ignore: cast_nullable_to_non_nullable
as bool,loadFailure: freezed == loadFailure ? _self.loadFailure : loadFailure // ignore: cast_nullable_to_non_nullable
as NoticeFailure?,statusFilter: null == statusFilter ? _self.statusFilter : statusFilter // ignore: cast_nullable_to_non_nullable
as NoticeStatusFilter,selectedCategory: freezed == selectedCategory ? _self.selectedCategory : selectedCategory // ignore: cast_nullable_to_non_nullable
as NoticeCategory?,expandedIds: null == expandedIds ? _self._expandedIds : expandedIds // ignore: cast_nullable_to_non_nullable
as Set<String>,keptVisibleInUnreadIds: null == keptVisibleInUnreadIds ? _self._keptVisibleInUnreadIds : keptVisibleInUnreadIds // ignore: cast_nullable_to_non_nullable
as Set<String>,inFlightIds: null == inFlightIds ? _self._inFlightIds : inFlightIds // ignore: cast_nullable_to_non_nullable
as Set<String>,isMarkingAllRead: null == isMarkingAllRead ? _self.isMarkingAllRead : isMarkingAllRead // ignore: cast_nullable_to_non_nullable
as bool,feedback: freezed == feedback ? _self.feedback : feedback // ignore: cast_nullable_to_non_nullable
as NoticeUiFeedback?,
  ));
}

/// Create a copy of NoticesState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoticeFailureCopyWith<$Res>? get loadFailure {
    if (_self.loadFailure == null) {
    return null;
  }

  return $NoticeFailureCopyWith<$Res>(_self.loadFailure!, (value) {
    return _then(_self.copyWith(loadFailure: value));
  });
}/// Create a copy of NoticesState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoticeUiFeedbackCopyWith<$Res>? get feedback {
    if (_self.feedback == null) {
    return null;
  }

  return $NoticeUiFeedbackCopyWith<$Res>(_self.feedback!, (value) {
    return _then(_self.copyWith(feedback: value));
  });
}
}

// dart format on
