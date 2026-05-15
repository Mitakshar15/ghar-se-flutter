// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'hamper.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Hamper {

 String get id; String get name; int get priceInr; int get itemCount; int get makerCount; String get emoji; String get swatchHex;/// Strike-through price for showing a discount; null when no offer.
 int? get oldPriceInr;/// Short marketing tag — "Bestseller", "Festival Special", etc.
 String? get tag;
/// Create a copy of Hamper
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HamperCopyWith<Hamper> get copyWith => _$HamperCopyWithImpl<Hamper>(this as Hamper, _$identity);

  /// Serializes this Hamper to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Hamper&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.priceInr, priceInr) || other.priceInr == priceInr)&&(identical(other.itemCount, itemCount) || other.itemCount == itemCount)&&(identical(other.makerCount, makerCount) || other.makerCount == makerCount)&&(identical(other.emoji, emoji) || other.emoji == emoji)&&(identical(other.swatchHex, swatchHex) || other.swatchHex == swatchHex)&&(identical(other.oldPriceInr, oldPriceInr) || other.oldPriceInr == oldPriceInr)&&(identical(other.tag, tag) || other.tag == tag));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,priceInr,itemCount,makerCount,emoji,swatchHex,oldPriceInr,tag);

@override
String toString() {
  return 'Hamper(id: $id, name: $name, priceInr: $priceInr, itemCount: $itemCount, makerCount: $makerCount, emoji: $emoji, swatchHex: $swatchHex, oldPriceInr: $oldPriceInr, tag: $tag)';
}


}

/// @nodoc
abstract mixin class $HamperCopyWith<$Res>  {
  factory $HamperCopyWith(Hamper value, $Res Function(Hamper) _then) = _$HamperCopyWithImpl;
@useResult
$Res call({
 String id, String name, int priceInr, int itemCount, int makerCount, String emoji, String swatchHex, int? oldPriceInr, String? tag
});




}
/// @nodoc
class _$HamperCopyWithImpl<$Res>
    implements $HamperCopyWith<$Res> {
  _$HamperCopyWithImpl(this._self, this._then);

  final Hamper _self;
  final $Res Function(Hamper) _then;

/// Create a copy of Hamper
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? priceInr = null,Object? itemCount = null,Object? makerCount = null,Object? emoji = null,Object? swatchHex = null,Object? oldPriceInr = freezed,Object? tag = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,priceInr: null == priceInr ? _self.priceInr : priceInr // ignore: cast_nullable_to_non_nullable
as int,itemCount: null == itemCount ? _self.itemCount : itemCount // ignore: cast_nullable_to_non_nullable
as int,makerCount: null == makerCount ? _self.makerCount : makerCount // ignore: cast_nullable_to_non_nullable
as int,emoji: null == emoji ? _self.emoji : emoji // ignore: cast_nullable_to_non_nullable
as String,swatchHex: null == swatchHex ? _self.swatchHex : swatchHex // ignore: cast_nullable_to_non_nullable
as String,oldPriceInr: freezed == oldPriceInr ? _self.oldPriceInr : oldPriceInr // ignore: cast_nullable_to_non_nullable
as int?,tag: freezed == tag ? _self.tag : tag // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Hamper].
extension HamperPatterns on Hamper {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Hamper value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Hamper() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Hamper value)  $default,){
final _that = this;
switch (_that) {
case _Hamper():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Hamper value)?  $default,){
final _that = this;
switch (_that) {
case _Hamper() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  int priceInr,  int itemCount,  int makerCount,  String emoji,  String swatchHex,  int? oldPriceInr,  String? tag)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Hamper() when $default != null:
return $default(_that.id,_that.name,_that.priceInr,_that.itemCount,_that.makerCount,_that.emoji,_that.swatchHex,_that.oldPriceInr,_that.tag);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  int priceInr,  int itemCount,  int makerCount,  String emoji,  String swatchHex,  int? oldPriceInr,  String? tag)  $default,) {final _that = this;
switch (_that) {
case _Hamper():
return $default(_that.id,_that.name,_that.priceInr,_that.itemCount,_that.makerCount,_that.emoji,_that.swatchHex,_that.oldPriceInr,_that.tag);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  int priceInr,  int itemCount,  int makerCount,  String emoji,  String swatchHex,  int? oldPriceInr,  String? tag)?  $default,) {final _that = this;
switch (_that) {
case _Hamper() when $default != null:
return $default(_that.id,_that.name,_that.priceInr,_that.itemCount,_that.makerCount,_that.emoji,_that.swatchHex,_that.oldPriceInr,_that.tag);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Hamper extends Hamper {
  const _Hamper({required this.id, required this.name, required this.priceInr, required this.itemCount, required this.makerCount, required this.emoji, required this.swatchHex, this.oldPriceInr, this.tag}): super._();
  factory _Hamper.fromJson(Map<String, dynamic> json) => _$HamperFromJson(json);

@override final  String id;
@override final  String name;
@override final  int priceInr;
@override final  int itemCount;
@override final  int makerCount;
@override final  String emoji;
@override final  String swatchHex;
/// Strike-through price for showing a discount; null when no offer.
@override final  int? oldPriceInr;
/// Short marketing tag — "Bestseller", "Festival Special", etc.
@override final  String? tag;

/// Create a copy of Hamper
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HamperCopyWith<_Hamper> get copyWith => __$HamperCopyWithImpl<_Hamper>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HamperToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Hamper&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.priceInr, priceInr) || other.priceInr == priceInr)&&(identical(other.itemCount, itemCount) || other.itemCount == itemCount)&&(identical(other.makerCount, makerCount) || other.makerCount == makerCount)&&(identical(other.emoji, emoji) || other.emoji == emoji)&&(identical(other.swatchHex, swatchHex) || other.swatchHex == swatchHex)&&(identical(other.oldPriceInr, oldPriceInr) || other.oldPriceInr == oldPriceInr)&&(identical(other.tag, tag) || other.tag == tag));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,priceInr,itemCount,makerCount,emoji,swatchHex,oldPriceInr,tag);

@override
String toString() {
  return 'Hamper(id: $id, name: $name, priceInr: $priceInr, itemCount: $itemCount, makerCount: $makerCount, emoji: $emoji, swatchHex: $swatchHex, oldPriceInr: $oldPriceInr, tag: $tag)';
}


}

/// @nodoc
abstract mixin class _$HamperCopyWith<$Res> implements $HamperCopyWith<$Res> {
  factory _$HamperCopyWith(_Hamper value, $Res Function(_Hamper) _then) = __$HamperCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, int priceInr, int itemCount, int makerCount, String emoji, String swatchHex, int? oldPriceInr, String? tag
});




}
/// @nodoc
class __$HamperCopyWithImpl<$Res>
    implements _$HamperCopyWith<$Res> {
  __$HamperCopyWithImpl(this._self, this._then);

  final _Hamper _self;
  final $Res Function(_Hamper) _then;

/// Create a copy of Hamper
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? priceInr = null,Object? itemCount = null,Object? makerCount = null,Object? emoji = null,Object? swatchHex = null,Object? oldPriceInr = freezed,Object? tag = freezed,}) {
  return _then(_Hamper(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,priceInr: null == priceInr ? _self.priceInr : priceInr // ignore: cast_nullable_to_non_nullable
as int,itemCount: null == itemCount ? _self.itemCount : itemCount // ignore: cast_nullable_to_non_nullable
as int,makerCount: null == makerCount ? _self.makerCount : makerCount // ignore: cast_nullable_to_non_nullable
as int,emoji: null == emoji ? _self.emoji : emoji // ignore: cast_nullable_to_non_nullable
as String,swatchHex: null == swatchHex ? _self.swatchHex : swatchHex // ignore: cast_nullable_to_non_nullable
as String,oldPriceInr: freezed == oldPriceInr ? _self.oldPriceInr : oldPriceInr // ignore: cast_nullable_to_non_nullable
as int?,tag: freezed == tag ? _self.tag : tag // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
