// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Order {

 String get id; OrderStatus get status; EscrowState get escrow;/// Single-maker order. Multi-maker carts split server-side.
 String get makerId; String get makerName; List<CartLine> get lines; Address get address; int get subtotalInr; int get platformFeeInr; int get totalInr; DateTime get placedAt; DateTime get etaDate; DateTime? get deliveredAt; bool get rated;
/// Create a copy of Order
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderCopyWith<Order> get copyWith => _$OrderCopyWithImpl<Order>(this as Order, _$identity);

  /// Serializes this Order to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Order&&(identical(other.id, id) || other.id == id)&&(identical(other.status, status) || other.status == status)&&(identical(other.escrow, escrow) || other.escrow == escrow)&&(identical(other.makerId, makerId) || other.makerId == makerId)&&(identical(other.makerName, makerName) || other.makerName == makerName)&&const DeepCollectionEquality().equals(other.lines, lines)&&(identical(other.address, address) || other.address == address)&&(identical(other.subtotalInr, subtotalInr) || other.subtotalInr == subtotalInr)&&(identical(other.platformFeeInr, platformFeeInr) || other.platformFeeInr == platformFeeInr)&&(identical(other.totalInr, totalInr) || other.totalInr == totalInr)&&(identical(other.placedAt, placedAt) || other.placedAt == placedAt)&&(identical(other.etaDate, etaDate) || other.etaDate == etaDate)&&(identical(other.deliveredAt, deliveredAt) || other.deliveredAt == deliveredAt)&&(identical(other.rated, rated) || other.rated == rated));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,status,escrow,makerId,makerName,const DeepCollectionEquality().hash(lines),address,subtotalInr,platformFeeInr,totalInr,placedAt,etaDate,deliveredAt,rated);

@override
String toString() {
  return 'Order(id: $id, status: $status, escrow: $escrow, makerId: $makerId, makerName: $makerName, lines: $lines, address: $address, subtotalInr: $subtotalInr, platformFeeInr: $platformFeeInr, totalInr: $totalInr, placedAt: $placedAt, etaDate: $etaDate, deliveredAt: $deliveredAt, rated: $rated)';
}


}

/// @nodoc
abstract mixin class $OrderCopyWith<$Res>  {
  factory $OrderCopyWith(Order value, $Res Function(Order) _then) = _$OrderCopyWithImpl;
@useResult
$Res call({
 String id, OrderStatus status, EscrowState escrow, String makerId, String makerName, List<CartLine> lines, Address address, int subtotalInr, int platformFeeInr, int totalInr, DateTime placedAt, DateTime etaDate, DateTime? deliveredAt, bool rated
});


$AddressCopyWith<$Res> get address;

}
/// @nodoc
class _$OrderCopyWithImpl<$Res>
    implements $OrderCopyWith<$Res> {
  _$OrderCopyWithImpl(this._self, this._then);

  final Order _self;
  final $Res Function(Order) _then;

/// Create a copy of Order
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? status = null,Object? escrow = null,Object? makerId = null,Object? makerName = null,Object? lines = null,Object? address = null,Object? subtotalInr = null,Object? platformFeeInr = null,Object? totalInr = null,Object? placedAt = null,Object? etaDate = null,Object? deliveredAt = freezed,Object? rated = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as OrderStatus,escrow: null == escrow ? _self.escrow : escrow // ignore: cast_nullable_to_non_nullable
as EscrowState,makerId: null == makerId ? _self.makerId : makerId // ignore: cast_nullable_to_non_nullable
as String,makerName: null == makerName ? _self.makerName : makerName // ignore: cast_nullable_to_non_nullable
as String,lines: null == lines ? _self.lines : lines // ignore: cast_nullable_to_non_nullable
as List<CartLine>,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as Address,subtotalInr: null == subtotalInr ? _self.subtotalInr : subtotalInr // ignore: cast_nullable_to_non_nullable
as int,platformFeeInr: null == platformFeeInr ? _self.platformFeeInr : platformFeeInr // ignore: cast_nullable_to_non_nullable
as int,totalInr: null == totalInr ? _self.totalInr : totalInr // ignore: cast_nullable_to_non_nullable
as int,placedAt: null == placedAt ? _self.placedAt : placedAt // ignore: cast_nullable_to_non_nullable
as DateTime,etaDate: null == etaDate ? _self.etaDate : etaDate // ignore: cast_nullable_to_non_nullable
as DateTime,deliveredAt: freezed == deliveredAt ? _self.deliveredAt : deliveredAt // ignore: cast_nullable_to_non_nullable
as DateTime?,rated: null == rated ? _self.rated : rated // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of Order
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AddressCopyWith<$Res> get address {
  
  return $AddressCopyWith<$Res>(_self.address, (value) {
    return _then(_self.copyWith(address: value));
  });
}
}


/// Adds pattern-matching-related methods to [Order].
extension OrderPatterns on Order {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Order value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Order() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Order value)  $default,){
final _that = this;
switch (_that) {
case _Order():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Order value)?  $default,){
final _that = this;
switch (_that) {
case _Order() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  OrderStatus status,  EscrowState escrow,  String makerId,  String makerName,  List<CartLine> lines,  Address address,  int subtotalInr,  int platformFeeInr,  int totalInr,  DateTime placedAt,  DateTime etaDate,  DateTime? deliveredAt,  bool rated)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Order() when $default != null:
return $default(_that.id,_that.status,_that.escrow,_that.makerId,_that.makerName,_that.lines,_that.address,_that.subtotalInr,_that.platformFeeInr,_that.totalInr,_that.placedAt,_that.etaDate,_that.deliveredAt,_that.rated);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  OrderStatus status,  EscrowState escrow,  String makerId,  String makerName,  List<CartLine> lines,  Address address,  int subtotalInr,  int platformFeeInr,  int totalInr,  DateTime placedAt,  DateTime etaDate,  DateTime? deliveredAt,  bool rated)  $default,) {final _that = this;
switch (_that) {
case _Order():
return $default(_that.id,_that.status,_that.escrow,_that.makerId,_that.makerName,_that.lines,_that.address,_that.subtotalInr,_that.platformFeeInr,_that.totalInr,_that.placedAt,_that.etaDate,_that.deliveredAt,_that.rated);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  OrderStatus status,  EscrowState escrow,  String makerId,  String makerName,  List<CartLine> lines,  Address address,  int subtotalInr,  int platformFeeInr,  int totalInr,  DateTime placedAt,  DateTime etaDate,  DateTime? deliveredAt,  bool rated)?  $default,) {final _that = this;
switch (_that) {
case _Order() when $default != null:
return $default(_that.id,_that.status,_that.escrow,_that.makerId,_that.makerName,_that.lines,_that.address,_that.subtotalInr,_that.platformFeeInr,_that.totalInr,_that.placedAt,_that.etaDate,_that.deliveredAt,_that.rated);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Order extends Order {
  const _Order({required this.id, required this.status, required this.escrow, required this.makerId, required this.makerName, required final  List<CartLine> lines, required this.address, required this.subtotalInr, required this.platformFeeInr, required this.totalInr, required this.placedAt, required this.etaDate, this.deliveredAt, this.rated = false}): _lines = lines,super._();
  factory _Order.fromJson(Map<String, dynamic> json) => _$OrderFromJson(json);

@override final  String id;
@override final  OrderStatus status;
@override final  EscrowState escrow;
/// Single-maker order. Multi-maker carts split server-side.
@override final  String makerId;
@override final  String makerName;
 final  List<CartLine> _lines;
@override List<CartLine> get lines {
  if (_lines is EqualUnmodifiableListView) return _lines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lines);
}

@override final  Address address;
@override final  int subtotalInr;
@override final  int platformFeeInr;
@override final  int totalInr;
@override final  DateTime placedAt;
@override final  DateTime etaDate;
@override final  DateTime? deliveredAt;
@override@JsonKey() final  bool rated;

/// Create a copy of Order
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderCopyWith<_Order> get copyWith => __$OrderCopyWithImpl<_Order>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrderToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Order&&(identical(other.id, id) || other.id == id)&&(identical(other.status, status) || other.status == status)&&(identical(other.escrow, escrow) || other.escrow == escrow)&&(identical(other.makerId, makerId) || other.makerId == makerId)&&(identical(other.makerName, makerName) || other.makerName == makerName)&&const DeepCollectionEquality().equals(other._lines, _lines)&&(identical(other.address, address) || other.address == address)&&(identical(other.subtotalInr, subtotalInr) || other.subtotalInr == subtotalInr)&&(identical(other.platformFeeInr, platformFeeInr) || other.platformFeeInr == platformFeeInr)&&(identical(other.totalInr, totalInr) || other.totalInr == totalInr)&&(identical(other.placedAt, placedAt) || other.placedAt == placedAt)&&(identical(other.etaDate, etaDate) || other.etaDate == etaDate)&&(identical(other.deliveredAt, deliveredAt) || other.deliveredAt == deliveredAt)&&(identical(other.rated, rated) || other.rated == rated));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,status,escrow,makerId,makerName,const DeepCollectionEquality().hash(_lines),address,subtotalInr,platformFeeInr,totalInr,placedAt,etaDate,deliveredAt,rated);

@override
String toString() {
  return 'Order(id: $id, status: $status, escrow: $escrow, makerId: $makerId, makerName: $makerName, lines: $lines, address: $address, subtotalInr: $subtotalInr, platformFeeInr: $platformFeeInr, totalInr: $totalInr, placedAt: $placedAt, etaDate: $etaDate, deliveredAt: $deliveredAt, rated: $rated)';
}


}

/// @nodoc
abstract mixin class _$OrderCopyWith<$Res> implements $OrderCopyWith<$Res> {
  factory _$OrderCopyWith(_Order value, $Res Function(_Order) _then) = __$OrderCopyWithImpl;
@override @useResult
$Res call({
 String id, OrderStatus status, EscrowState escrow, String makerId, String makerName, List<CartLine> lines, Address address, int subtotalInr, int platformFeeInr, int totalInr, DateTime placedAt, DateTime etaDate, DateTime? deliveredAt, bool rated
});


@override $AddressCopyWith<$Res> get address;

}
/// @nodoc
class __$OrderCopyWithImpl<$Res>
    implements _$OrderCopyWith<$Res> {
  __$OrderCopyWithImpl(this._self, this._then);

  final _Order _self;
  final $Res Function(_Order) _then;

/// Create a copy of Order
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? status = null,Object? escrow = null,Object? makerId = null,Object? makerName = null,Object? lines = null,Object? address = null,Object? subtotalInr = null,Object? platformFeeInr = null,Object? totalInr = null,Object? placedAt = null,Object? etaDate = null,Object? deliveredAt = freezed,Object? rated = null,}) {
  return _then(_Order(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as OrderStatus,escrow: null == escrow ? _self.escrow : escrow // ignore: cast_nullable_to_non_nullable
as EscrowState,makerId: null == makerId ? _self.makerId : makerId // ignore: cast_nullable_to_non_nullable
as String,makerName: null == makerName ? _self.makerName : makerName // ignore: cast_nullable_to_non_nullable
as String,lines: null == lines ? _self._lines : lines // ignore: cast_nullable_to_non_nullable
as List<CartLine>,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as Address,subtotalInr: null == subtotalInr ? _self.subtotalInr : subtotalInr // ignore: cast_nullable_to_non_nullable
as int,platformFeeInr: null == platformFeeInr ? _self.platformFeeInr : platformFeeInr // ignore: cast_nullable_to_non_nullable
as int,totalInr: null == totalInr ? _self.totalInr : totalInr // ignore: cast_nullable_to_non_nullable
as int,placedAt: null == placedAt ? _self.placedAt : placedAt // ignore: cast_nullable_to_non_nullable
as DateTime,etaDate: null == etaDate ? _self.etaDate : etaDate // ignore: cast_nullable_to_non_nullable
as DateTime,deliveredAt: freezed == deliveredAt ? _self.deliveredAt : deliveredAt // ignore: cast_nullable_to_non_nullable
as DateTime?,rated: null == rated ? _self.rated : rated // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of Order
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
