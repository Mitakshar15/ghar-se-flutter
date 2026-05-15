// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'festival.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Festival {

 String get id; String get name; DateTime get date; String get emoji;/// Items currently bookable for this festival, across all Sirsi makers.
 int get itemCount;/// Optional swatch override for the festival card. Falls back to saffron.
 String? get kickerHex;
/// Create a copy of Festival
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FestivalCopyWith<Festival> get copyWith => _$FestivalCopyWithImpl<Festival>(this as Festival, _$identity);

  /// Serializes this Festival to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Festival&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.date, date) || other.date == date)&&(identical(other.emoji, emoji) || other.emoji == emoji)&&(identical(other.itemCount, itemCount) || other.itemCount == itemCount)&&(identical(other.kickerHex, kickerHex) || other.kickerHex == kickerHex));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,date,emoji,itemCount,kickerHex);

@override
String toString() {
  return 'Festival(id: $id, name: $name, date: $date, emoji: $emoji, itemCount: $itemCount, kickerHex: $kickerHex)';
}


}

/// @nodoc
abstract mixin class $FestivalCopyWith<$Res>  {
  factory $FestivalCopyWith(Festival value, $Res Function(Festival) _then) = _$FestivalCopyWithImpl;
@useResult
$Res call({
 String id, String name, DateTime date, String emoji, int itemCount, String? kickerHex
});




}
/// @nodoc
class _$FestivalCopyWithImpl<$Res>
    implements $FestivalCopyWith<$Res> {
  _$FestivalCopyWithImpl(this._self, this._then);

  final Festival _self;
  final $Res Function(Festival) _then;

/// Create a copy of Festival
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? date = null,Object? emoji = null,Object? itemCount = null,Object? kickerHex = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,emoji: null == emoji ? _self.emoji : emoji // ignore: cast_nullable_to_non_nullable
as String,itemCount: null == itemCount ? _self.itemCount : itemCount // ignore: cast_nullable_to_non_nullable
as int,kickerHex: freezed == kickerHex ? _self.kickerHex : kickerHex // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Festival].
extension FestivalPatterns on Festival {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Festival value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Festival() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Festival value)  $default,){
final _that = this;
switch (_that) {
case _Festival():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Festival value)?  $default,){
final _that = this;
switch (_that) {
case _Festival() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  DateTime date,  String emoji,  int itemCount,  String? kickerHex)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Festival() when $default != null:
return $default(_that.id,_that.name,_that.date,_that.emoji,_that.itemCount,_that.kickerHex);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  DateTime date,  String emoji,  int itemCount,  String? kickerHex)  $default,) {final _that = this;
switch (_that) {
case _Festival():
return $default(_that.id,_that.name,_that.date,_that.emoji,_that.itemCount,_that.kickerHex);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  DateTime date,  String emoji,  int itemCount,  String? kickerHex)?  $default,) {final _that = this;
switch (_that) {
case _Festival() when $default != null:
return $default(_that.id,_that.name,_that.date,_that.emoji,_that.itemCount,_that.kickerHex);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Festival extends Festival {
  const _Festival({required this.id, required this.name, required this.date, required this.emoji, required this.itemCount, this.kickerHex}): super._();
  factory _Festival.fromJson(Map<String, dynamic> json) => _$FestivalFromJson(json);

@override final  String id;
@override final  String name;
@override final  DateTime date;
@override final  String emoji;
/// Items currently bookable for this festival, across all Sirsi makers.
@override final  int itemCount;
/// Optional swatch override for the festival card. Falls back to saffron.
@override final  String? kickerHex;

/// Create a copy of Festival
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FestivalCopyWith<_Festival> get copyWith => __$FestivalCopyWithImpl<_Festival>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FestivalToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Festival&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.date, date) || other.date == date)&&(identical(other.emoji, emoji) || other.emoji == emoji)&&(identical(other.itemCount, itemCount) || other.itemCount == itemCount)&&(identical(other.kickerHex, kickerHex) || other.kickerHex == kickerHex));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,date,emoji,itemCount,kickerHex);

@override
String toString() {
  return 'Festival(id: $id, name: $name, date: $date, emoji: $emoji, itemCount: $itemCount, kickerHex: $kickerHex)';
}


}

/// @nodoc
abstract mixin class _$FestivalCopyWith<$Res> implements $FestivalCopyWith<$Res> {
  factory _$FestivalCopyWith(_Festival value, $Res Function(_Festival) _then) = __$FestivalCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, DateTime date, String emoji, int itemCount, String? kickerHex
});




}
/// @nodoc
class __$FestivalCopyWithImpl<$Res>
    implements _$FestivalCopyWith<$Res> {
  __$FestivalCopyWithImpl(this._self, this._then);

  final _Festival _self;
  final $Res Function(_Festival) _then;

/// Create a copy of Festival
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? date = null,Object? emoji = null,Object? itemCount = null,Object? kickerHex = freezed,}) {
  return _then(_Festival(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,emoji: null == emoji ? _self.emoji : emoji // ignore: cast_nullable_to_non_nullable
as String,itemCount: null == itemCount ? _self.itemCount : itemCount // ignore: cast_nullable_to_non_nullable
as int,kickerHex: freezed == kickerHex ? _self.kickerHex : kickerHex // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
