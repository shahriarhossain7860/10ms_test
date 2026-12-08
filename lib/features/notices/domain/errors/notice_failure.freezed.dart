// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notice_failure.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NoticeFailure {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NoticeFailure()';
}


}

/// @nodoc
class $NoticeFailureCopyWith<$Res>  {
$NoticeFailureCopyWith(NoticeFailure _, $Res Function(NoticeFailure) __);
}


/// Adds pattern-matching-related methods to [NoticeFailure].
extension NoticeFailurePatterns on NoticeFailure {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( NoticeOfflineFailure value)?  offline,TResult Function( NoticeLoadFailure value)?  loadFailed,TResult Function( NoticeSaveFailure value)?  saveFailed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case NoticeOfflineFailure() when offline != null:
return offline(_that);case NoticeLoadFailure() when loadFailed != null:
return loadFailed(_that);case NoticeSaveFailure() when saveFailed != null:
return saveFailed(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( NoticeOfflineFailure value)  offline,required TResult Function( NoticeLoadFailure value)  loadFailed,required TResult Function( NoticeSaveFailure value)  saveFailed,}){
final _that = this;
switch (_that) {
case NoticeOfflineFailure():
return offline(_that);case NoticeLoadFailure():
return loadFailed(_that);case NoticeSaveFailure():
return saveFailed(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( NoticeOfflineFailure value)?  offline,TResult? Function( NoticeLoadFailure value)?  loadFailed,TResult? Function( NoticeSaveFailure value)?  saveFailed,}){
final _that = this;
switch (_that) {
case NoticeOfflineFailure() when offline != null:
return offline(_that);case NoticeLoadFailure() when loadFailed != null:
return loadFailed(_that);case NoticeSaveFailure() when saveFailed != null:
return saveFailed(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  offline,TResult Function()?  loadFailed,TResult Function()?  saveFailed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case NoticeOfflineFailure() when offline != null:
return offline();case NoticeLoadFailure() when loadFailed != null:
return loadFailed();case NoticeSaveFailure() when saveFailed != null:
return saveFailed();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  offline,required TResult Function()  loadFailed,required TResult Function()  saveFailed,}) {final _that = this;
switch (_that) {
case NoticeOfflineFailure():
return offline();case NoticeLoadFailure():
return loadFailed();case NoticeSaveFailure():
return saveFailed();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  offline,TResult? Function()?  loadFailed,TResult? Function()?  saveFailed,}) {final _that = this;
switch (_that) {
case NoticeOfflineFailure() when offline != null:
return offline();case NoticeLoadFailure() when loadFailed != null:
return loadFailed();case NoticeSaveFailure() when saveFailed != null:
return saveFailed();case _:
  return null;

}
}

}

/// @nodoc


class NoticeOfflineFailure implements NoticeFailure {
  const NoticeOfflineFailure();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeOfflineFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NoticeFailure.offline()';
}


}




/// @nodoc


class NoticeLoadFailure implements NoticeFailure {
  const NoticeLoadFailure();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeLoadFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NoticeFailure.loadFailed()';
}


}




/// @nodoc


class NoticeSaveFailure implements NoticeFailure {
  const NoticeSaveFailure();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeSaveFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NoticeFailure.saveFailed()';
}


}




// dart format on
