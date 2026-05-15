// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'maker_order.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MakerOrder {

 String get id; MakerOrderStatus get status; String get buyerDisplayName; String get buyerInitials; List<CartLine> get lines; Address get address; int get subtotalInr;/// Subtotal minus 8% commission. Surfaces as "You'll earn".
 int get makerPayoutInr; DateTime get placedAt; DateTime get dueBy; String? get note;
/// Create a copy of MakerOrder
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MakerOrderCopyWith<MakerOrder> get copyWith => _$MakerOrderCopyWithImpl<MakerOrder>(this as MakerOrder, _$identity);

  /// Serializes this MakerOrder to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MakerOrder&&(identical(other.id, id) || other.id == id)&&(identical(other.status, status) || other.status == status)&&(identical(other.buyerDisplayName, buyerDisplayName) || other.buyerDisplayName == buyerDisplayName)&&(identical(other.buyerInitials, buyerInitials) || other.buyerInitials == buyerInitials)&&const DeepCollectionEquality().equals(other.lines, lines)&&(identical(other.address, address) || other.address == address)&&(identical(other.subtotalInr, subtotalInr) || other.subtotalInr == subtotalInr)&&(identical(other.makerPayoutInr, makerPayoutInr) || other.makerPayoutInr == makerPayoutInr)&&(identical(other.placedAt, placedAt) || other.placedAt == placedAt)&&(identical(other.dueBy, dueBy) || other.dueBy == dueBy)&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,status,buyerDisplayName,buyerInitials,const DeepCollectionEquality().hash(lines),address,subtotalInr,makerPayoutInr,placedAt,dueBy,note);

@override
String toString() {
  return 'MakerOrder(id: $id, status: $status, buyerDisplayName: $buyerDisplayName, buyerInitials: $buyerInitials, lines: $lines, address: $address, subtotalInr: $subtotalInr, makerPayoutInr: $makerPayoutInr, placedAt: $placedAt, dueBy: $dueBy, note: $note)';
}


}

/// @nodoc
abstract mixin class $MakerOrderCopyWith<$Res>  {
  factory $MakerOrderCopyWith(MakerOrder value, $Res Function(MakerOrder) _then) = _$MakerOrderCopyWithImpl;
@useResult
$Res call({
 String id, MakerOrderStatus status, String buyerDisplayName, String buyerInitials, List<CartLine> lines, Address address, int subtotalInr, int makerPayoutInr, DateTime placedAt, DateTime dueBy, String? note
});


$AddressCopyWith<$Res> get address;

}
/// @nodoc
class _$MakerOrderCopyWithImpl<$Res>
    implements $MakerOrderCopyWith<$Res> {
  _$MakerOrderCopyWithImpl(this._self, this._then);

  final MakerOrder _self;
  final $Res Function(MakerOrder) _then;

/// Create a copy of MakerOrder
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? status = null,Object? buyerDisplayName = null,Object? buyerInitials = null,Object? lines = null,Object? address = null,Object? subtotalInr = null,Object? makerPayoutInr = null,Object? placedAt = null,Object? dueBy = null,Object? note = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as MakerOrderStatus,buyerDisplayName: null == buyerDisplayName ? _self.buyerDisplayName : buyerDisplayName // ignore: cast_nullable_to_non_nullable
as String,buyerInitials: null == buyerInitials ? _self.buyerInitials : buyerInitials // ignore: cast_nullable_to_non_nullable
as String,lines: null == lines ? _self.lines : lines // ignore: cast_nullable_to_non_nullable
as List<CartLine>,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as Address,subtotalInr: null == subtotalInr ? _self.subtotalInr : subtotalInr // ignore: cast_nullable_to_non_nullable
as int,makerPayoutInr: null == makerPayoutInr ? _self.makerPayoutInr : makerPayoutInr // ignore: cast_nullable_to_non_nullable
as int,placedAt: null == placedAt ? _self.placedAt : placedAt // ignore: cast_nullable_to_non_nullable
as DateTime,dueBy: null == dueBy ? _self.dueBy : dueBy // ignore: cast_nullable_to_non_nullable
as DateTime,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of MakerOrder
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AddressCopyWith<$Res> get address {
  
  return $AddressCopyWith<$Res>(_self.address, (value) {
    return _then(_self.copyWith(address: value));
  });
}
}


/// Adds pattern-matching-related methods to [MakerOrder].
extension MakerOrderPatterns on MakerOrder {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MakerOrder value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MakerOrder() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MakerOrder value)  $default,){
final _that = this;
switch (_that) {
case _MakerOrder():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MakerOrder value)?  $default,){
final _that = this;
switch (_that) {
case _MakerOrder() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  MakerOrderStatus status,  String buyerDisplayName,  String buyerInitials,  List<CartLine> lines,  Address address,  int subtotalInr,  int makerPayoutInr,  DateTime placedAt,  DateTime dueBy,  String? note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MakerOrder() when $default != null:
return $default(_that.id,_that.status,_that.buyerDisplayName,_that.buyerInitials,_that.lines,_that.address,_that.subtotalInr,_that.makerPayoutInr,_that.placedAt,_that.dueBy,_that.note);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  MakerOrderStatus status,  String buyerDisplayName,  String buyerInitials,  List<CartLine> lines,  Address address,  int subtotalInr,  int makerPayoutInr,  DateTime placedAt,  DateTime dueBy,  String? note)  $default,) {final _that = this;
switch (_that) {
case _MakerOrder():
return $default(_that.id,_that.status,_that.buyerDisplayName,_that.buyerInitials,_that.lines,_that.address,_that.subtotalInr,_that.makerPayoutInr,_that.placedAt,_that.dueBy,_that.note);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  MakerOrderStatus status,  String buyerDisplayName,  String buyerInitials,  List<CartLine> lines,  Address address,  int subtotalInr,  int makerPayoutInr,  DateTime placedAt,  DateTime dueBy,  String? note)?  $default,) {final _that = this;
switch (_that) {
case _MakerOrder() when $default != null:
return $default(_that.id,_that.status,_that.buyerDisplayName,_that.buyerInitials,_that.lines,_that.address,_that.subtotalInr,_that.makerPayoutInr,_that.placedAt,_that.dueBy,_that.note);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MakerOrder extends MakerOrder {
  const _MakerOrder({required this.id, required this.status, required this.buyerDisplayName, required this.buyerInitials, required final  List<CartLine> lines, required this.address, required this.subtotalInr, required this.makerPayoutInr, required this.placedAt, required this.dueBy, this.note}): _lines = lines,super._();
  factory _MakerOrder.fromJson(Map<String, dynamic> json) => _$MakerOrderFromJson(json);

@override final  String id;
@override final  MakerOrderStatus status;
@override final  String buyerDisplayName;
@override final  String buyerInitials;
 final  List<CartLine> _lines;
@override List<CartLine> get lines {
  if (_lines is EqualUnmodifiableListView) return _lines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lines);
}

@override final  Address address;
@override final  int subtotalInr;
/// Subtotal minus 8% commission. Surfaces as "You'll earn".
@override final  int makerPayoutInr;
@override final  DateTime placedAt;
@override final  DateTime dueBy;
@override final  String? note;

/// Create a copy of MakerOrder
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MakerOrderCopyWith<_MakerOrder> get copyWith => __$MakerOrderCopyWithImpl<_MakerOrder>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MakerOrderToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MakerOrder&&(identical(other.id, id) || other.id == id)&&(identical(other.status, status) || other.status == status)&&(identical(other.buyerDisplayName, buyerDisplayName) || other.buyerDisplayName == buyerDisplayName)&&(identical(other.buyerInitials, buyerInitials) || other.buyerInitials == buyerInitials)&&const DeepCollectionEquality().equals(other._lines, _lines)&&(identical(other.address, address) || other.address == address)&&(identical(other.subtotalInr, subtotalInr) || other.subtotalInr == subtotalInr)&&(identical(other.makerPayoutInr, makerPayoutInr) || other.makerPayoutInr == makerPayoutInr)&&(identical(other.placedAt, placedAt) || other.placedAt == placedAt)&&(identical(other.dueBy, dueBy) || other.dueBy == dueBy)&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,status,buyerDisplayName,buyerInitials,const DeepCollectionEquality().hash(_lines),address,subtotalInr,makerPayoutInr,placedAt,dueBy,note);

@override
String toString() {
  return 'MakerOrder(id: $id, status: $status, buyerDisplayName: $buyerDisplayName, buyerInitials: $buyerInitials, lines: $lines, address: $address, subtotalInr: $subtotalInr, makerPayoutInr: $makerPayoutInr, placedAt: $placedAt, dueBy: $dueBy, note: $note)';
}


}

/// @nodoc
abstract mixin class _$MakerOrderCopyWith<$Res> implements $MakerOrderCopyWith<$Res> {
  factory _$MakerOrderCopyWith(_MakerOrder value, $Res Function(_MakerOrder) _then) = __$MakerOrderCopyWithImpl;
@override @useResult
$Res call({
 String id, MakerOrderStatus status, String buyerDisplayName, String buyerInitials, List<CartLine> lines, Address address, int subtotalInr, int makerPayoutInr, DateTime placedAt, DateTime dueBy, String? note
});


@override $AddressCopyWith<$Res> get address;

}
/// @nodoc
class __$MakerOrderCopyWithImpl<$Res>
    implements _$MakerOrderCopyWith<$Res> {
  __$MakerOrderCopyWithImpl(this._self, this._then);

  final _MakerOrder _self;
  final $Res Function(_MakerOrder) _then;

/// Create a copy of MakerOrder
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? status = null,Object? buyerDisplayName = null,Object? buyerInitials = null,Object? lines = null,Object? address = null,Object? subtotalInr = null,Object? makerPayoutInr = null,Object? placedAt = null,Object? dueBy = null,Object? note = freezed,}) {
  return _then(_MakerOrder(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as MakerOrderStatus,buyerDisplayName: null == buyerDisplayName ? _self.buyerDisplayName : buyerDisplayName // ignore: cast_nullable_to_non_nullable
as String,buyerInitials: null == buyerInitials ? _self.buyerInitials : buyerInitials // ignore: cast_nullable_to_non_nullable
as String,lines: null == lines ? _self._lines : lines // ignore: cast_nullable_to_non_nullable
as List<CartLine>,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as Address,subtotalInr: null == subtotalInr ? _self.subtotalInr : subtotalInr // ignore: cast_nullable_to_non_nullable
as int,makerPayoutInr: null == makerPayoutInr ? _self.makerPayoutInr : makerPayoutInr // ignore: cast_nullable_to_non_nullable
as int,placedAt: null == placedAt ? _self.placedAt : placedAt // ignore: cast_nullable_to_non_nullable
as DateTime,dueBy: null == dueBy ? _self.dueBy : dueBy // ignore: cast_nullable_to_non_nullable
as DateTime,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of MakerOrder
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AddressCopyWith<$Res> get address {
  
  return $AddressCopyWith<$Res>(_self.address, (value) {
    return _then(_self.copyWith(address: value));
  });
}
}

// dart format on
