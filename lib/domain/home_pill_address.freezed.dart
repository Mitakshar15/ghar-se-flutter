// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'home_pill_address.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HomePillAddress {

 String get shortLine; String get longLine;
/// Create a copy of HomePillAddress
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomePillAddressCopyWith<HomePillAddress> get copyWith => _$HomePillAddressCopyWithImpl<HomePillAddress>(this as HomePillAddress, _$identity);

  /// Serializes this HomePillAddress to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomePillAddress&&(identical(other.shortLine, shortLine) || other.shortLine == shortLine)&&(identical(other.longLine, longLine) || other.longLine == longLine));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,shortLine,longLine);

@override
String toString() {
  return 'HomePillAddress(shortLine: $shortLine, longLine: $longLine)';
}


}

/// @nodoc
abstract mixin class $HomePillAddressCopyWith<$Res>  {
  factory $HomePillAddressCopyWith(HomePillAddress value, $Res Function(HomePillAddress) _then) = _$HomePillAddressCopyWithImpl;
@useResult
$Res call({
 String shortLine, String longLine
});




}
/// @nodoc
class _$HomePillAddressCopyWithImpl<$Res>
    implements $HomePillAddressCopyWith<$Res> {
  _$HomePillAddressCopyWithImpl(this._self, this._then);

  final HomePillAddress _self;
  final $Res Function(HomePillAddress) _then;

/// Create a copy of HomePillAddress
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? shortLine = null,Object? longLine = null,}) {
  return _then(_self.copyWith(
shortLine: null == shortLine ? _self.shortLine : shortLine // ignore: cast_nullable_to_non_nullable
as String,longLine: null == longLine ? _self.longLine : longLine // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [HomePillAddress].
extension HomePillAddressPatterns on HomePillAddress {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomePillAddress value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomePillAddress() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomePillAddress value)  $default,){
final _that = this;
switch (_that) {
case _HomePillAddress():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomePillAddress value)?  $default,){
final _that = this;
switch (_that) {
case _HomePillAddress() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String shortLine,  String longLine)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomePillAddress() when $default != null:
return $default(_that.shortLine,_that.longLine);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String shortLine,  String longLine)  $default,) {final _that = this;
switch (_that) {
case _HomePillAddress():
return $default(_that.shortLine,_that.longLine);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String shortLine,  String longLine)?  $default,) {final _that = this;
switch (_that) {
case _HomePillAddress() when $default != null:
return $default(_that.shortLine,_that.longLine);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HomePillAddress implements HomePillAddress {
  const _HomePillAddress({required this.shortLine, required this.longLine});
  factory _HomePillAddress.fromJson(Map<String, dynamic> json) => _$HomePillAddressFromJson(json);

@override final  String shortLine;
@override final  String longLine;

/// Create a copy of HomePillAddress
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomePillAddressCopyWith<_HomePillAddress> get copyWith => __$HomePillAddressCopyWithImpl<_HomePillAddress>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HomePillAddressToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomePillAddress&&(identical(other.shortLine, shortLine) || other.shortLine == shortLine)&&(identical(other.longLine, longLine) || other.longLine == longLine));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,shortLine,longLine);

@override
String toString() {
  return 'HomePillAddress(shortLine: $shortLine, longLine: $longLine)';
}


}

/// @nodoc
abstract mixin class _$HomePillAddressCopyWith<$Res> implements $HomePillAddressCopyWith<$Res> {
  factory _$HomePillAddressCopyWith(_HomePillAddress value, $Res Function(_HomePillAddress) _then) = __$HomePillAddressCopyWithImpl;
@override @useResult
$Res call({
 String shortLine, String longLine
});




}
/// @nodoc
class __$HomePillAddressCopyWithImpl<$Res>
    implements _$HomePillAddressCopyWith<$Res> {
  __$HomePillAddressCopyWithImpl(this._self, this._then);

  final _HomePillAddress _self;
  final $Res Function(_HomePillAddress) _then;

/// Create a copy of HomePillAddress
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? shortLine = null,Object? longLine = null,}) {
  return _then(_HomePillAddress(
shortLine: null == shortLine ? _self.shortLine : shortLine // ignore: cast_nullable_to_non_nullable
as String,longLine: null == longLine ? _self.longLine : longLine // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
