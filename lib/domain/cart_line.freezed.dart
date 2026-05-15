// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cart_line.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CartLine {

 String get itemId; String get makerId; String get makerName; String get name; int get priceInr; String get unitLabel; String get emoji; String get swatchHex; int get leadTimeDays; int get quantity;
/// Create a copy of CartLine
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CartLineCopyWith<CartLine> get copyWith => _$CartLineCopyWithImpl<CartLine>(this as CartLine, _$identity);

  /// Serializes this CartLine to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CartLine&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.makerId, makerId) || other.makerId == makerId)&&(identical(other.makerName, makerName) || other.makerName == makerName)&&(identical(other.name, name) || other.name == name)&&(identical(other.priceInr, priceInr) || other.priceInr == priceInr)&&(identical(other.unitLabel, unitLabel) || other.unitLabel == unitLabel)&&(identical(other.emoji, emoji) || other.emoji == emoji)&&(identical(other.swatchHex, swatchHex) || other.swatchHex == swatchHex)&&(identical(other.leadTimeDays, leadTimeDays) || other.leadTimeDays == leadTimeDays)&&(identical(other.quantity, quantity) || other.quantity == quantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,itemId,makerId,makerName,name,priceInr,unitLabel,emoji,swatchHex,leadTimeDays,quantity);

@override
String toString() {
  return 'CartLine(itemId: $itemId, makerId: $makerId, makerName: $makerName, name: $name, priceInr: $priceInr, unitLabel: $unitLabel, emoji: $emoji, swatchHex: $swatchHex, leadTimeDays: $leadTimeDays, quantity: $quantity)';
}


}

/// @nodoc
abstract mixin class $CartLineCopyWith<$Res>  {
  factory $CartLineCopyWith(CartLine value, $Res Function(CartLine) _then) = _$CartLineCopyWithImpl;
@useResult
$Res call({
 String itemId, String makerId, String makerName, String name, int priceInr, String unitLabel, String emoji, String swatchHex, int leadTimeDays, int quantity
});




}
/// @nodoc
class _$CartLineCopyWithImpl<$Res>
    implements $CartLineCopyWith<$Res> {
  _$CartLineCopyWithImpl(this._self, this._then);

  final CartLine _self;
  final $Res Function(CartLine) _then;

/// Create a copy of CartLine
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? itemId = null,Object? makerId = null,Object? makerName = null,Object? name = null,Object? priceInr = null,Object? unitLabel = null,Object? emoji = null,Object? swatchHex = null,Object? leadTimeDays = null,Object? quantity = null,}) {
  return _then(_self.copyWith(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,makerId: null == makerId ? _self.makerId : makerId // ignore: cast_nullable_to_non_nullable
as String,makerName: null == makerName ? _self.makerName : makerName // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,priceInr: null == priceInr ? _self.priceInr : priceInr // ignore: cast_nullable_to_non_nullable
as int,unitLabel: null == unitLabel ? _self.unitLabel : unitLabel // ignore: cast_nullable_to_non_nullable
as String,emoji: null == emoji ? _self.emoji : emoji // ignore: cast_nullable_to_non_nullable
as String,swatchHex: null == swatchHex ? _self.swatchHex : swatchHex // ignore: cast_nullable_to_non_nullable
as String,leadTimeDays: null == leadTimeDays ? _self.leadTimeDays : leadTimeDays // ignore: cast_nullable_to_non_nullable
as int,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CartLine].
extension CartLinePatterns on CartLine {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CartLine value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CartLine() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CartLine value)  $default,){
final _that = this;
switch (_that) {
case _CartLine():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CartLine value)?  $default,){
final _that = this;
switch (_that) {
case _CartLine() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String itemId,  String makerId,  String makerName,  String name,  int priceInr,  String unitLabel,  String emoji,  String swatchHex,  int leadTimeDays,  int quantity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CartLine() when $default != null:
return $default(_that.itemId,_that.makerId,_that.makerName,_that.name,_that.priceInr,_that.unitLabel,_that.emoji,_that.swatchHex,_that.leadTimeDays,_that.quantity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String itemId,  String makerId,  String makerName,  String name,  int priceInr,  String unitLabel,  String emoji,  String swatchHex,  int leadTimeDays,  int quantity)  $default,) {final _that = this;
switch (_that) {
case _CartLine():
return $default(_that.itemId,_that.makerId,_that.makerName,_that.name,_that.priceInr,_that.unitLabel,_that.emoji,_that.swatchHex,_that.leadTimeDays,_that.quantity);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String itemId,  String makerId,  String makerName,  String name,  int priceInr,  String unitLabel,  String emoji,  String swatchHex,  int leadTimeDays,  int quantity)?  $default,) {final _that = this;
switch (_that) {
case _CartLine() when $default != null:
return $default(_that.itemId,_that.makerId,_that.makerName,_that.name,_that.priceInr,_that.unitLabel,_that.emoji,_that.swatchHex,_that.leadTimeDays,_that.quantity);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CartLine extends CartLine {
  const _CartLine({required this.itemId, required this.makerId, required this.makerName, required this.name, required this.priceInr, required this.unitLabel, required this.emoji, required this.swatchHex, required this.leadTimeDays, required this.quantity}): super._();
  factory _CartLine.fromJson(Map<String, dynamic> json) => _$CartLineFromJson(json);

@override final  String itemId;
@override final  String makerId;
@override final  String makerName;
@override final  String name;
@override final  int priceInr;
@override final  String unitLabel;
@override final  String emoji;
@override final  String swatchHex;
@override final  int leadTimeDays;
@override final  int quantity;

/// Create a copy of CartLine
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CartLineCopyWith<_CartLine> get copyWith => __$CartLineCopyWithImpl<_CartLine>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CartLineToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CartLine&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.makerId, makerId) || other.makerId == makerId)&&(identical(other.makerName, makerName) || other.makerName == makerName)&&(identical(other.name, name) || other.name == name)&&(identical(other.priceInr, priceInr) || other.priceInr == priceInr)&&(identical(other.unitLabel, unitLabel) || other.unitLabel == unitLabel)&&(identical(other.emoji, emoji) || other.emoji == emoji)&&(identical(other.swatchHex, swatchHex) || other.swatchHex == swatchHex)&&(identical(other.leadTimeDays, leadTimeDays) || other.leadTimeDays == leadTimeDays)&&(identical(other.quantity, quantity) || other.quantity == quantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,itemId,makerId,makerName,name,priceInr,unitLabel,emoji,swatchHex,leadTimeDays,quantity);

@override
String toString() {
  return 'CartLine(itemId: $itemId, makerId: $makerId, makerName: $makerName, name: $name, priceInr: $priceInr, unitLabel: $unitLabel, emoji: $emoji, swatchHex: $swatchHex, leadTimeDays: $leadTimeDays, quantity: $quantity)';
}


}

/// @nodoc
abstract mixin class _$CartLineCopyWith<$Res> implements $CartLineCopyWith<$Res> {
  factory _$CartLineCopyWith(_CartLine value, $Res Function(_CartLine) _then) = __$CartLineCopyWithImpl;
@override @useResult
$Res call({
 String itemId, String makerId, String makerName, String name, int priceInr, String unitLabel, String emoji, String swatchHex, int leadTimeDays, int quantity
});




}
/// @nodoc
class __$CartLineCopyWithImpl<$Res>
    implements _$CartLineCopyWith<$Res> {
  __$CartLineCopyWithImpl(this._self, this._then);

  final _CartLine _self;
  final $Res Function(_CartLine) _then;

/// Create a copy of CartLine
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? itemId = null,Object? makerId = null,Object? makerName = null,Object? name = null,Object? priceInr = null,Object? unitLabel = null,Object? emoji = null,Object? swatchHex = null,Object? leadTimeDays = null,Object? quantity = null,}) {
  return _then(_CartLine(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,makerId: null == makerId ? _self.makerId : makerId // ignore: cast_nullable_to_non_nullable
as String,makerName: null == makerName ? _self.makerName : makerName // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,priceInr: null == priceInr ? _self.priceInr : priceInr // ignore: cast_nullable_to_non_nullable
as int,unitLabel: null == unitLabel ? _self.unitLabel : unitLabel // ignore: cast_nullable_to_non_nullable
as String,emoji: null == emoji ? _self.emoji : emoji // ignore: cast_nullable_to_non_nullable
as String,swatchHex: null == swatchHex ? _self.swatchHex : swatchHex // ignore: cast_nullable_to_non_nullable
as String,leadTimeDays: null == leadTimeDays ? _self.leadTimeDays : leadTimeDays // ignore: cast_nullable_to_non_nullable
as int,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
