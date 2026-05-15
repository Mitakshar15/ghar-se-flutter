// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Item {

 String get id; String get makerId; String get name;/// Display price in rupees. Discounts apply at cart, not here.
 int get priceInr;/// "per piece", "/ 250g", "/ kg", "per jar".
 String get unitLabel;/// Days the maker needs to prepare this after order.
 int get leadTimeDays;/// Emoji placeholder until real food photography lands.
 String get emoji;/// Background swatch for the emoji card. Hex without leading `#`.
 String get swatchHex; bool get veg; int get soldThisMonth; bool get paused; List<String> get tags;
/// Create a copy of Item
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ItemCopyWith<Item> get copyWith => _$ItemCopyWithImpl<Item>(this as Item, _$identity);

  /// Serializes this Item to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Item&&(identical(other.id, id) || other.id == id)&&(identical(other.makerId, makerId) || other.makerId == makerId)&&(identical(other.name, name) || other.name == name)&&(identical(other.priceInr, priceInr) || other.priceInr == priceInr)&&(identical(other.unitLabel, unitLabel) || other.unitLabel == unitLabel)&&(identical(other.leadTimeDays, leadTimeDays) || other.leadTimeDays == leadTimeDays)&&(identical(other.emoji, emoji) || other.emoji == emoji)&&(identical(other.swatchHex, swatchHex) || other.swatchHex == swatchHex)&&(identical(other.veg, veg) || other.veg == veg)&&(identical(other.soldThisMonth, soldThisMonth) || other.soldThisMonth == soldThisMonth)&&(identical(other.paused, paused) || other.paused == paused)&&const DeepCollectionEquality().equals(other.tags, tags));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,makerId,name,priceInr,unitLabel,leadTimeDays,emoji,swatchHex,veg,soldThisMonth,paused,const DeepCollectionEquality().hash(tags));

@override
String toString() {
  return 'Item(id: $id, makerId: $makerId, name: $name, priceInr: $priceInr, unitLabel: $unitLabel, leadTimeDays: $leadTimeDays, emoji: $emoji, swatchHex: $swatchHex, veg: $veg, soldThisMonth: $soldThisMonth, paused: $paused, tags: $tags)';
}


}

/// @nodoc
abstract mixin class $ItemCopyWith<$Res>  {
  factory $ItemCopyWith(Item value, $Res Function(Item) _then) = _$ItemCopyWithImpl;
@useResult
$Res call({
 String id, String makerId, String name, int priceInr, String unitLabel, int leadTimeDays, String emoji, String swatchHex, bool veg, int soldThisMonth, bool paused, List<String> tags
});




}
/// @nodoc
class _$ItemCopyWithImpl<$Res>
    implements $ItemCopyWith<$Res> {
  _$ItemCopyWithImpl(this._self, this._then);

  final Item _self;
  final $Res Function(Item) _then;

/// Create a copy of Item
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? makerId = null,Object? name = null,Object? priceInr = null,Object? unitLabel = null,Object? leadTimeDays = null,Object? emoji = null,Object? swatchHex = null,Object? veg = null,Object? soldThisMonth = null,Object? paused = null,Object? tags = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,makerId: null == makerId ? _self.makerId : makerId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,priceInr: null == priceInr ? _self.priceInr : priceInr // ignore: cast_nullable_to_non_nullable
as int,unitLabel: null == unitLabel ? _self.unitLabel : unitLabel // ignore: cast_nullable_to_non_nullable
as String,leadTimeDays: null == leadTimeDays ? _self.leadTimeDays : leadTimeDays // ignore: cast_nullable_to_non_nullable
as int,emoji: null == emoji ? _self.emoji : emoji // ignore: cast_nullable_to_non_nullable
as String,swatchHex: null == swatchHex ? _self.swatchHex : swatchHex // ignore: cast_nullable_to_non_nullable
as String,veg: null == veg ? _self.veg : veg // ignore: cast_nullable_to_non_nullable
as bool,soldThisMonth: null == soldThisMonth ? _self.soldThisMonth : soldThisMonth // ignore: cast_nullable_to_non_nullable
as int,paused: null == paused ? _self.paused : paused // ignore: cast_nullable_to_non_nullable
as bool,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [Item].
extension ItemPatterns on Item {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Item value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Item() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Item value)  $default,){
final _that = this;
switch (_that) {
case _Item():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Item value)?  $default,){
final _that = this;
switch (_that) {
case _Item() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String makerId,  String name,  int priceInr,  String unitLabel,  int leadTimeDays,  String emoji,  String swatchHex,  bool veg,  int soldThisMonth,  bool paused,  List<String> tags)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Item() when $default != null:
return $default(_that.id,_that.makerId,_that.name,_that.priceInr,_that.unitLabel,_that.leadTimeDays,_that.emoji,_that.swatchHex,_that.veg,_that.soldThisMonth,_that.paused,_that.tags);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String makerId,  String name,  int priceInr,  String unitLabel,  int leadTimeDays,  String emoji,  String swatchHex,  bool veg,  int soldThisMonth,  bool paused,  List<String> tags)  $default,) {final _that = this;
switch (_that) {
case _Item():
return $default(_that.id,_that.makerId,_that.name,_that.priceInr,_that.unitLabel,_that.leadTimeDays,_that.emoji,_that.swatchHex,_that.veg,_that.soldThisMonth,_that.paused,_that.tags);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String makerId,  String name,  int priceInr,  String unitLabel,  int leadTimeDays,  String emoji,  String swatchHex,  bool veg,  int soldThisMonth,  bool paused,  List<String> tags)?  $default,) {final _that = this;
switch (_that) {
case _Item() when $default != null:
return $default(_that.id,_that.makerId,_that.name,_that.priceInr,_that.unitLabel,_that.leadTimeDays,_that.emoji,_that.swatchHex,_that.veg,_that.soldThisMonth,_that.paused,_that.tags);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Item implements Item {
  const _Item({required this.id, required this.makerId, required this.name, required this.priceInr, required this.unitLabel, required this.leadTimeDays, required this.emoji, required this.swatchHex, required this.veg, this.soldThisMonth = 0, this.paused = false, final  List<String> tags = const <String>[]}): _tags = tags;
  factory _Item.fromJson(Map<String, dynamic> json) => _$ItemFromJson(json);

@override final  String id;
@override final  String makerId;
@override final  String name;
/// Display price in rupees. Discounts apply at cart, not here.
@override final  int priceInr;
/// "per piece", "/ 250g", "/ kg", "per jar".
@override final  String unitLabel;
/// Days the maker needs to prepare this after order.
@override final  int leadTimeDays;
/// Emoji placeholder until real food photography lands.
@override final  String emoji;
/// Background swatch for the emoji card. Hex without leading `#`.
@override final  String swatchHex;
@override final  bool veg;
@override@JsonKey() final  int soldThisMonth;
@override@JsonKey() final  bool paused;
 final  List<String> _tags;
@override@JsonKey() List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}


/// Create a copy of Item
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ItemCopyWith<_Item> get copyWith => __$ItemCopyWithImpl<_Item>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Item&&(identical(other.id, id) || other.id == id)&&(identical(other.makerId, makerId) || other.makerId == makerId)&&(identical(other.name, name) || other.name == name)&&(identical(other.priceInr, priceInr) || other.priceInr == priceInr)&&(identical(other.unitLabel, unitLabel) || other.unitLabel == unitLabel)&&(identical(other.leadTimeDays, leadTimeDays) || other.leadTimeDays == leadTimeDays)&&(identical(other.emoji, emoji) || other.emoji == emoji)&&(identical(other.swatchHex, swatchHex) || other.swatchHex == swatchHex)&&(identical(other.veg, veg) || other.veg == veg)&&(identical(other.soldThisMonth, soldThisMonth) || other.soldThisMonth == soldThisMonth)&&(identical(other.paused, paused) || other.paused == paused)&&const DeepCollectionEquality().equals(other._tags, _tags));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,makerId,name,priceInr,unitLabel,leadTimeDays,emoji,swatchHex,veg,soldThisMonth,paused,const DeepCollectionEquality().hash(_tags));

@override
String toString() {
  return 'Item(id: $id, makerId: $makerId, name: $name, priceInr: $priceInr, unitLabel: $unitLabel, leadTimeDays: $leadTimeDays, emoji: $emoji, swatchHex: $swatchHex, veg: $veg, soldThisMonth: $soldThisMonth, paused: $paused, tags: $tags)';
}


}

/// @nodoc
abstract mixin class _$ItemCopyWith<$Res> implements $ItemCopyWith<$Res> {
  factory _$ItemCopyWith(_Item value, $Res Function(_Item) _then) = __$ItemCopyWithImpl;
@override @useResult
$Res call({
 String id, String makerId, String name, int priceInr, String unitLabel, int leadTimeDays, String emoji, String swatchHex, bool veg, int soldThisMonth, bool paused, List<String> tags
});




}
/// @nodoc
class __$ItemCopyWithImpl<$Res>
    implements _$ItemCopyWith<$Res> {
  __$ItemCopyWithImpl(this._self, this._then);

  final _Item _self;
  final $Res Function(_Item) _then;

/// Create a copy of Item
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? makerId = null,Object? name = null,Object? priceInr = null,Object? unitLabel = null,Object? leadTimeDays = null,Object? emoji = null,Object? swatchHex = null,Object? veg = null,Object? soldThisMonth = null,Object? paused = null,Object? tags = null,}) {
  return _then(_Item(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,makerId: null == makerId ? _self.makerId : makerId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,priceInr: null == priceInr ? _self.priceInr : priceInr // ignore: cast_nullable_to_non_nullable
as int,unitLabel: null == unitLabel ? _self.unitLabel : unitLabel // ignore: cast_nullable_to_non_nullable
as String,leadTimeDays: null == leadTimeDays ? _self.leadTimeDays : leadTimeDays // ignore: cast_nullable_to_non_nullable
as int,emoji: null == emoji ? _self.emoji : emoji // ignore: cast_nullable_to_non_nullable
as String,swatchHex: null == swatchHex ? _self.swatchHex : swatchHex // ignore: cast_nullable_to_non_nullable
as String,veg: null == veg ? _self.veg : veg // ignore: cast_nullable_to_non_nullable
as bool,soldThisMonth: null == soldThisMonth ? _self.soldThisMonth : soldThisMonth // ignore: cast_nullable_to_non_nullable
as int,paused: null == paused ? _self.paused : paused // ignore: cast_nullable_to_non_nullable
as bool,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
