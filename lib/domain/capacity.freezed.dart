// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'capacity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CapacityDay {

 DateTime get date;/// Maker-set ceiling for new orders on this date.
 int get maxOrders;/// How many orders are already counted toward today's cap.
 int get bookedOrders;/// Optional festival association — drives festival markers on the cell.
 String? get festivalId; String get festivalEmoji; String get note;/// Hard-closed: not accepting orders at all (overrides maxOrders).
 bool get closed;
/// Create a copy of CapacityDay
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CapacityDayCopyWith<CapacityDay> get copyWith => _$CapacityDayCopyWithImpl<CapacityDay>(this as CapacityDay, _$identity);

  /// Serializes this CapacityDay to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CapacityDay&&(identical(other.date, date) || other.date == date)&&(identical(other.maxOrders, maxOrders) || other.maxOrders == maxOrders)&&(identical(other.bookedOrders, bookedOrders) || other.bookedOrders == bookedOrders)&&(identical(other.festivalId, festivalId) || other.festivalId == festivalId)&&(identical(other.festivalEmoji, festivalEmoji) || other.festivalEmoji == festivalEmoji)&&(identical(other.note, note) || other.note == note)&&(identical(other.closed, closed) || other.closed == closed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,date,maxOrders,bookedOrders,festivalId,festivalEmoji,note,closed);

@override
String toString() {
  return 'CapacityDay(date: $date, maxOrders: $maxOrders, bookedOrders: $bookedOrders, festivalId: $festivalId, festivalEmoji: $festivalEmoji, note: $note, closed: $closed)';
}


}

/// @nodoc
abstract mixin class $CapacityDayCopyWith<$Res>  {
  factory $CapacityDayCopyWith(CapacityDay value, $Res Function(CapacityDay) _then) = _$CapacityDayCopyWithImpl;
@useResult
$Res call({
 DateTime date, int maxOrders, int bookedOrders, String? festivalId, String festivalEmoji, String note, bool closed
});




}
/// @nodoc
class _$CapacityDayCopyWithImpl<$Res>
    implements $CapacityDayCopyWith<$Res> {
  _$CapacityDayCopyWithImpl(this._self, this._then);

  final CapacityDay _self;
  final $Res Function(CapacityDay) _then;

/// Create a copy of CapacityDay
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? maxOrders = null,Object? bookedOrders = null,Object? festivalId = freezed,Object? festivalEmoji = null,Object? note = null,Object? closed = null,}) {
  return _then(_self.copyWith(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,maxOrders: null == maxOrders ? _self.maxOrders : maxOrders // ignore: cast_nullable_to_non_nullable
as int,bookedOrders: null == bookedOrders ? _self.bookedOrders : bookedOrders // ignore: cast_nullable_to_non_nullable
as int,festivalId: freezed == festivalId ? _self.festivalId : festivalId // ignore: cast_nullable_to_non_nullable
as String?,festivalEmoji: null == festivalEmoji ? _self.festivalEmoji : festivalEmoji // ignore: cast_nullable_to_non_nullable
as String,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,closed: null == closed ? _self.closed : closed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [CapacityDay].
extension CapacityDayPatterns on CapacityDay {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CapacityDay value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CapacityDay() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CapacityDay value)  $default,){
final _that = this;
switch (_that) {
case _CapacityDay():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CapacityDay value)?  $default,){
final _that = this;
switch (_that) {
case _CapacityDay() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime date,  int maxOrders,  int bookedOrders,  String? festivalId,  String festivalEmoji,  String note,  bool closed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CapacityDay() when $default != null:
return $default(_that.date,_that.maxOrders,_that.bookedOrders,_that.festivalId,_that.festivalEmoji,_that.note,_that.closed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime date,  int maxOrders,  int bookedOrders,  String? festivalId,  String festivalEmoji,  String note,  bool closed)  $default,) {final _that = this;
switch (_that) {
case _CapacityDay():
return $default(_that.date,_that.maxOrders,_that.bookedOrders,_that.festivalId,_that.festivalEmoji,_that.note,_that.closed);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime date,  int maxOrders,  int bookedOrders,  String? festivalId,  String festivalEmoji,  String note,  bool closed)?  $default,) {final _that = this;
switch (_that) {
case _CapacityDay() when $default != null:
return $default(_that.date,_that.maxOrders,_that.bookedOrders,_that.festivalId,_that.festivalEmoji,_that.note,_that.closed);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CapacityDay extends CapacityDay {
  const _CapacityDay({required this.date, required this.maxOrders, required this.bookedOrders, this.festivalId, this.festivalEmoji = '', this.note = '', this.closed = false}): super._();
  factory _CapacityDay.fromJson(Map<String, dynamic> json) => _$CapacityDayFromJson(json);

@override final  DateTime date;
/// Maker-set ceiling for new orders on this date.
@override final  int maxOrders;
/// How many orders are already counted toward today's cap.
@override final  int bookedOrders;
/// Optional festival association — drives festival markers on the cell.
@override final  String? festivalId;
@override@JsonKey() final  String festivalEmoji;
@override@JsonKey() final  String note;
/// Hard-closed: not accepting orders at all (overrides maxOrders).
@override@JsonKey() final  bool closed;

/// Create a copy of CapacityDay
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CapacityDayCopyWith<_CapacityDay> get copyWith => __$CapacityDayCopyWithImpl<_CapacityDay>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CapacityDayToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CapacityDay&&(identical(other.date, date) || other.date == date)&&(identical(other.maxOrders, maxOrders) || other.maxOrders == maxOrders)&&(identical(other.bookedOrders, bookedOrders) || other.bookedOrders == bookedOrders)&&(identical(other.festivalId, festivalId) || other.festivalId == festivalId)&&(identical(other.festivalEmoji, festivalEmoji) || other.festivalEmoji == festivalEmoji)&&(identical(other.note, note) || other.note == note)&&(identical(other.closed, closed) || other.closed == closed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,date,maxOrders,bookedOrders,festivalId,festivalEmoji,note,closed);

@override
String toString() {
  return 'CapacityDay(date: $date, maxOrders: $maxOrders, bookedOrders: $bookedOrders, festivalId: $festivalId, festivalEmoji: $festivalEmoji, note: $note, closed: $closed)';
}


}

/// @nodoc
abstract mixin class _$CapacityDayCopyWith<$Res> implements $CapacityDayCopyWith<$Res> {
  factory _$CapacityDayCopyWith(_CapacityDay value, $Res Function(_CapacityDay) _then) = __$CapacityDayCopyWithImpl;
@override @useResult
$Res call({
 DateTime date, int maxOrders, int bookedOrders, String? festivalId, String festivalEmoji, String note, bool closed
});




}
/// @nodoc
class __$CapacityDayCopyWithImpl<$Res>
    implements _$CapacityDayCopyWith<$Res> {
  __$CapacityDayCopyWithImpl(this._self, this._then);

  final _CapacityDay _self;
  final $Res Function(_CapacityDay) _then;

/// Create a copy of CapacityDay
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? maxOrders = null,Object? bookedOrders = null,Object? festivalId = freezed,Object? festivalEmoji = null,Object? note = null,Object? closed = null,}) {
  return _then(_CapacityDay(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,maxOrders: null == maxOrders ? _self.maxOrders : maxOrders // ignore: cast_nullable_to_non_nullable
as int,bookedOrders: null == bookedOrders ? _self.bookedOrders : bookedOrders // ignore: cast_nullable_to_non_nullable
as int,festivalId: freezed == festivalId ? _self.festivalId : festivalId // ignore: cast_nullable_to_non_nullable
as String?,festivalEmoji: null == festivalEmoji ? _self.festivalEmoji : festivalEmoji // ignore: cast_nullable_to_non_nullable
as String,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,closed: null == closed ? _self.closed : closed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
