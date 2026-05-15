// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'earnings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EarningsPeriod {

 String get label; int get grossInr; int get commissionInr; int get payoutInr; int get orderCount;
/// Create a copy of EarningsPeriod
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EarningsPeriodCopyWith<EarningsPeriod> get copyWith => _$EarningsPeriodCopyWithImpl<EarningsPeriod>(this as EarningsPeriod, _$identity);

  /// Serializes this EarningsPeriod to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EarningsPeriod&&(identical(other.label, label) || other.label == label)&&(identical(other.grossInr, grossInr) || other.grossInr == grossInr)&&(identical(other.commissionInr, commissionInr) || other.commissionInr == commissionInr)&&(identical(other.payoutInr, payoutInr) || other.payoutInr == payoutInr)&&(identical(other.orderCount, orderCount) || other.orderCount == orderCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,label,grossInr,commissionInr,payoutInr,orderCount);

@override
String toString() {
  return 'EarningsPeriod(label: $label, grossInr: $grossInr, commissionInr: $commissionInr, payoutInr: $payoutInr, orderCount: $orderCount)';
}


}

/// @nodoc
abstract mixin class $EarningsPeriodCopyWith<$Res>  {
  factory $EarningsPeriodCopyWith(EarningsPeriod value, $Res Function(EarningsPeriod) _then) = _$EarningsPeriodCopyWithImpl;
@useResult
$Res call({
 String label, int grossInr, int commissionInr, int payoutInr, int orderCount
});




}
/// @nodoc
class _$EarningsPeriodCopyWithImpl<$Res>
    implements $EarningsPeriodCopyWith<$Res> {
  _$EarningsPeriodCopyWithImpl(this._self, this._then);

  final EarningsPeriod _self;
  final $Res Function(EarningsPeriod) _then;

/// Create a copy of EarningsPeriod
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? label = null,Object? grossInr = null,Object? commissionInr = null,Object? payoutInr = null,Object? orderCount = null,}) {
  return _then(_self.copyWith(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,grossInr: null == grossInr ? _self.grossInr : grossInr // ignore: cast_nullable_to_non_nullable
as int,commissionInr: null == commissionInr ? _self.commissionInr : commissionInr // ignore: cast_nullable_to_non_nullable
as int,payoutInr: null == payoutInr ? _self.payoutInr : payoutInr // ignore: cast_nullable_to_non_nullable
as int,orderCount: null == orderCount ? _self.orderCount : orderCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [EarningsPeriod].
extension EarningsPeriodPatterns on EarningsPeriod {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EarningsPeriod value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EarningsPeriod() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EarningsPeriod value)  $default,){
final _that = this;
switch (_that) {
case _EarningsPeriod():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EarningsPeriod value)?  $default,){
final _that = this;
switch (_that) {
case _EarningsPeriod() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String label,  int grossInr,  int commissionInr,  int payoutInr,  int orderCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EarningsPeriod() when $default != null:
return $default(_that.label,_that.grossInr,_that.commissionInr,_that.payoutInr,_that.orderCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String label,  int grossInr,  int commissionInr,  int payoutInr,  int orderCount)  $default,) {final _that = this;
switch (_that) {
case _EarningsPeriod():
return $default(_that.label,_that.grossInr,_that.commissionInr,_that.payoutInr,_that.orderCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String label,  int grossInr,  int commissionInr,  int payoutInr,  int orderCount)?  $default,) {final _that = this;
switch (_that) {
case _EarningsPeriod() when $default != null:
return $default(_that.label,_that.grossInr,_that.commissionInr,_that.payoutInr,_that.orderCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EarningsPeriod implements EarningsPeriod {
  const _EarningsPeriod({required this.label, required this.grossInr, required this.commissionInr, required this.payoutInr, required this.orderCount});
  factory _EarningsPeriod.fromJson(Map<String, dynamic> json) => _$EarningsPeriodFromJson(json);

@override final  String label;
@override final  int grossInr;
@override final  int commissionInr;
@override final  int payoutInr;
@override final  int orderCount;

/// Create a copy of EarningsPeriod
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EarningsPeriodCopyWith<_EarningsPeriod> get copyWith => __$EarningsPeriodCopyWithImpl<_EarningsPeriod>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EarningsPeriodToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EarningsPeriod&&(identical(other.label, label) || other.label == label)&&(identical(other.grossInr, grossInr) || other.grossInr == grossInr)&&(identical(other.commissionInr, commissionInr) || other.commissionInr == commissionInr)&&(identical(other.payoutInr, payoutInr) || other.payoutInr == payoutInr)&&(identical(other.orderCount, orderCount) || other.orderCount == orderCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,label,grossInr,commissionInr,payoutInr,orderCount);

@override
String toString() {
  return 'EarningsPeriod(label: $label, grossInr: $grossInr, commissionInr: $commissionInr, payoutInr: $payoutInr, orderCount: $orderCount)';
}


}

/// @nodoc
abstract mixin class _$EarningsPeriodCopyWith<$Res> implements $EarningsPeriodCopyWith<$Res> {
  factory _$EarningsPeriodCopyWith(_EarningsPeriod value, $Res Function(_EarningsPeriod) _then) = __$EarningsPeriodCopyWithImpl;
@override @useResult
$Res call({
 String label, int grossInr, int commissionInr, int payoutInr, int orderCount
});




}
/// @nodoc
class __$EarningsPeriodCopyWithImpl<$Res>
    implements _$EarningsPeriodCopyWith<$Res> {
  __$EarningsPeriodCopyWithImpl(this._self, this._then);

  final _EarningsPeriod _self;
  final $Res Function(_EarningsPeriod) _then;

/// Create a copy of EarningsPeriod
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? label = null,Object? grossInr = null,Object? commissionInr = null,Object? payoutInr = null,Object? orderCount = null,}) {
  return _then(_EarningsPeriod(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,grossInr: null == grossInr ? _self.grossInr : grossInr // ignore: cast_nullable_to_non_nullable
as int,commissionInr: null == commissionInr ? _self.commissionInr : commissionInr // ignore: cast_nullable_to_non_nullable
as int,payoutInr: null == payoutInr ? _self.payoutInr : payoutInr // ignore: cast_nullable_to_non_nullable
as int,orderCount: null == orderCount ? _self.orderCount : orderCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$PayoutEntry {

 String get id; int get amountInr; PayoutStatus get status; String get bankRef; DateTime get settledAt; int get orderCount;
/// Create a copy of PayoutEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PayoutEntryCopyWith<PayoutEntry> get copyWith => _$PayoutEntryCopyWithImpl<PayoutEntry>(this as PayoutEntry, _$identity);

  /// Serializes this PayoutEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PayoutEntry&&(identical(other.id, id) || other.id == id)&&(identical(other.amountInr, amountInr) || other.amountInr == amountInr)&&(identical(other.status, status) || other.status == status)&&(identical(other.bankRef, bankRef) || other.bankRef == bankRef)&&(identical(other.settledAt, settledAt) || other.settledAt == settledAt)&&(identical(other.orderCount, orderCount) || other.orderCount == orderCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,amountInr,status,bankRef,settledAt,orderCount);

@override
String toString() {
  return 'PayoutEntry(id: $id, amountInr: $amountInr, status: $status, bankRef: $bankRef, settledAt: $settledAt, orderCount: $orderCount)';
}


}

/// @nodoc
abstract mixin class $PayoutEntryCopyWith<$Res>  {
  factory $PayoutEntryCopyWith(PayoutEntry value, $Res Function(PayoutEntry) _then) = _$PayoutEntryCopyWithImpl;
@useResult
$Res call({
 String id, int amountInr, PayoutStatus status, String bankRef, DateTime settledAt, int orderCount
});




}
/// @nodoc
class _$PayoutEntryCopyWithImpl<$Res>
    implements $PayoutEntryCopyWith<$Res> {
  _$PayoutEntryCopyWithImpl(this._self, this._then);

  final PayoutEntry _self;
  final $Res Function(PayoutEntry) _then;

/// Create a copy of PayoutEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? amountInr = null,Object? status = null,Object? bankRef = null,Object? settledAt = null,Object? orderCount = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,amountInr: null == amountInr ? _self.amountInr : amountInr // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as PayoutStatus,bankRef: null == bankRef ? _self.bankRef : bankRef // ignore: cast_nullable_to_non_nullable
as String,settledAt: null == settledAt ? _self.settledAt : settledAt // ignore: cast_nullable_to_non_nullable
as DateTime,orderCount: null == orderCount ? _self.orderCount : orderCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PayoutEntry].
extension PayoutEntryPatterns on PayoutEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PayoutEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PayoutEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PayoutEntry value)  $default,){
final _that = this;
switch (_that) {
case _PayoutEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PayoutEntry value)?  $default,){
final _that = this;
switch (_that) {
case _PayoutEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  int amountInr,  PayoutStatus status,  String bankRef,  DateTime settledAt,  int orderCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PayoutEntry() when $default != null:
return $default(_that.id,_that.amountInr,_that.status,_that.bankRef,_that.settledAt,_that.orderCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  int amountInr,  PayoutStatus status,  String bankRef,  DateTime settledAt,  int orderCount)  $default,) {final _that = this;
switch (_that) {
case _PayoutEntry():
return $default(_that.id,_that.amountInr,_that.status,_that.bankRef,_that.settledAt,_that.orderCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  int amountInr,  PayoutStatus status,  String bankRef,  DateTime settledAt,  int orderCount)?  $default,) {final _that = this;
switch (_that) {
case _PayoutEntry() when $default != null:
return $default(_that.id,_that.amountInr,_that.status,_that.bankRef,_that.settledAt,_that.orderCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PayoutEntry implements PayoutEntry {
  const _PayoutEntry({required this.id, required this.amountInr, required this.status, required this.bankRef, required this.settledAt, required this.orderCount});
  factory _PayoutEntry.fromJson(Map<String, dynamic> json) => _$PayoutEntryFromJson(json);

@override final  String id;
@override final  int amountInr;
@override final  PayoutStatus status;
@override final  String bankRef;
@override final  DateTime settledAt;
@override final  int orderCount;

/// Create a copy of PayoutEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PayoutEntryCopyWith<_PayoutEntry> get copyWith => __$PayoutEntryCopyWithImpl<_PayoutEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PayoutEntryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PayoutEntry&&(identical(other.id, id) || other.id == id)&&(identical(other.amountInr, amountInr) || other.amountInr == amountInr)&&(identical(other.status, status) || other.status == status)&&(identical(other.bankRef, bankRef) || other.bankRef == bankRef)&&(identical(other.settledAt, settledAt) || other.settledAt == settledAt)&&(identical(other.orderCount, orderCount) || other.orderCount == orderCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,amountInr,status,bankRef,settledAt,orderCount);

@override
String toString() {
  return 'PayoutEntry(id: $id, amountInr: $amountInr, status: $status, bankRef: $bankRef, settledAt: $settledAt, orderCount: $orderCount)';
}


}

/// @nodoc
abstract mixin class _$PayoutEntryCopyWith<$Res> implements $PayoutEntryCopyWith<$Res> {
  factory _$PayoutEntryCopyWith(_PayoutEntry value, $Res Function(_PayoutEntry) _then) = __$PayoutEntryCopyWithImpl;
@override @useResult
$Res call({
 String id, int amountInr, PayoutStatus status, String bankRef, DateTime settledAt, int orderCount
});




}
/// @nodoc
class __$PayoutEntryCopyWithImpl<$Res>
    implements _$PayoutEntryCopyWith<$Res> {
  __$PayoutEntryCopyWithImpl(this._self, this._then);

  final _PayoutEntry _self;
  final $Res Function(_PayoutEntry) _then;

/// Create a copy of PayoutEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? amountInr = null,Object? status = null,Object? bankRef = null,Object? settledAt = null,Object? orderCount = null,}) {
  return _then(_PayoutEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,amountInr: null == amountInr ? _self.amountInr : amountInr // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as PayoutStatus,bankRef: null == bankRef ? _self.bankRef : bankRef // ignore: cast_nullable_to_non_nullable
as String,settledAt: null == settledAt ? _self.settledAt : settledAt // ignore: cast_nullable_to_non_nullable
as DateTime,orderCount: null == orderCount ? _self.orderCount : orderCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$EarningsOverview {

 EarningsPeriod get today; EarningsPeriod get week; EarningsPeriod get month; EarningsPeriod get year; List<PayoutEntry> get recentPayouts;/// What the platform still owes the maker (escrow held / pending).
 int get unsettledInr;
/// Create a copy of EarningsOverview
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EarningsOverviewCopyWith<EarningsOverview> get copyWith => _$EarningsOverviewCopyWithImpl<EarningsOverview>(this as EarningsOverview, _$identity);

  /// Serializes this EarningsOverview to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EarningsOverview&&(identical(other.today, today) || other.today == today)&&(identical(other.week, week) || other.week == week)&&(identical(other.month, month) || other.month == month)&&(identical(other.year, year) || other.year == year)&&const DeepCollectionEquality().equals(other.recentPayouts, recentPayouts)&&(identical(other.unsettledInr, unsettledInr) || other.unsettledInr == unsettledInr));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,today,week,month,year,const DeepCollectionEquality().hash(recentPayouts),unsettledInr);

@override
String toString() {
  return 'EarningsOverview(today: $today, week: $week, month: $month, year: $year, recentPayouts: $recentPayouts, unsettledInr: $unsettledInr)';
}


}

/// @nodoc
abstract mixin class $EarningsOverviewCopyWith<$Res>  {
  factory $EarningsOverviewCopyWith(EarningsOverview value, $Res Function(EarningsOverview) _then) = _$EarningsOverviewCopyWithImpl;
@useResult
$Res call({
 EarningsPeriod today, EarningsPeriod week, EarningsPeriod month, EarningsPeriod year, List<PayoutEntry> recentPayouts, int unsettledInr
});


$EarningsPeriodCopyWith<$Res> get today;$EarningsPeriodCopyWith<$Res> get week;$EarningsPeriodCopyWith<$Res> get month;$EarningsPeriodCopyWith<$Res> get year;

}
/// @nodoc
class _$EarningsOverviewCopyWithImpl<$Res>
    implements $EarningsOverviewCopyWith<$Res> {
  _$EarningsOverviewCopyWithImpl(this._self, this._then);

  final EarningsOverview _self;
  final $Res Function(EarningsOverview) _then;

/// Create a copy of EarningsOverview
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? today = null,Object? week = null,Object? month = null,Object? year = null,Object? recentPayouts = null,Object? unsettledInr = null,}) {
  return _then(_self.copyWith(
today: null == today ? _self.today : today // ignore: cast_nullable_to_non_nullable
as EarningsPeriod,week: null == week ? _self.week : week // ignore: cast_nullable_to_non_nullable
as EarningsPeriod,month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as EarningsPeriod,year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as EarningsPeriod,recentPayouts: null == recentPayouts ? _self.recentPayouts : recentPayouts // ignore: cast_nullable_to_non_nullable
as List<PayoutEntry>,unsettledInr: null == unsettledInr ? _self.unsettledInr : unsettledInr // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of EarningsOverview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EarningsPeriodCopyWith<$Res> get today {
  
  return $EarningsPeriodCopyWith<$Res>(_self.today, (value) {
    return _then(_self.copyWith(today: value));
  });
}/// Create a copy of EarningsOverview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EarningsPeriodCopyWith<$Res> get week {
  
  return $EarningsPeriodCopyWith<$Res>(_self.week, (value) {
    return _then(_self.copyWith(week: value));
  });
}/// Create a copy of EarningsOverview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EarningsPeriodCopyWith<$Res> get month {
  
  return $EarningsPeriodCopyWith<$Res>(_self.month, (value) {
    return _then(_self.copyWith(month: value));
  });
}/// Create a copy of EarningsOverview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EarningsPeriodCopyWith<$Res> get year {
  
  return $EarningsPeriodCopyWith<$Res>(_self.year, (value) {
    return _then(_self.copyWith(year: value));
  });
}
}


/// Adds pattern-matching-related methods to [EarningsOverview].
extension EarningsOverviewPatterns on EarningsOverview {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EarningsOverview value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EarningsOverview() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EarningsOverview value)  $default,){
final _that = this;
switch (_that) {
case _EarningsOverview():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EarningsOverview value)?  $default,){
final _that = this;
switch (_that) {
case _EarningsOverview() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( EarningsPeriod today,  EarningsPeriod week,  EarningsPeriod month,  EarningsPeriod year,  List<PayoutEntry> recentPayouts,  int unsettledInr)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EarningsOverview() when $default != null:
return $default(_that.today,_that.week,_that.month,_that.year,_that.recentPayouts,_that.unsettledInr);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( EarningsPeriod today,  EarningsPeriod week,  EarningsPeriod month,  EarningsPeriod year,  List<PayoutEntry> recentPayouts,  int unsettledInr)  $default,) {final _that = this;
switch (_that) {
case _EarningsOverview():
return $default(_that.today,_that.week,_that.month,_that.year,_that.recentPayouts,_that.unsettledInr);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( EarningsPeriod today,  EarningsPeriod week,  EarningsPeriod month,  EarningsPeriod year,  List<PayoutEntry> recentPayouts,  int unsettledInr)?  $default,) {final _that = this;
switch (_that) {
case _EarningsOverview() when $default != null:
return $default(_that.today,_that.week,_that.month,_that.year,_that.recentPayouts,_that.unsettledInr);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EarningsOverview implements EarningsOverview {
  const _EarningsOverview({required this.today, required this.week, required this.month, required this.year, required final  List<PayoutEntry> recentPayouts, required this.unsettledInr}): _recentPayouts = recentPayouts;
  factory _EarningsOverview.fromJson(Map<String, dynamic> json) => _$EarningsOverviewFromJson(json);

@override final  EarningsPeriod today;
@override final  EarningsPeriod week;
@override final  EarningsPeriod month;
@override final  EarningsPeriod year;
 final  List<PayoutEntry> _recentPayouts;
@override List<PayoutEntry> get recentPayouts {
  if (_recentPayouts is EqualUnmodifiableListView) return _recentPayouts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_recentPayouts);
}

/// What the platform still owes the maker (escrow held / pending).
@override final  int unsettledInr;

/// Create a copy of EarningsOverview
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EarningsOverviewCopyWith<_EarningsOverview> get copyWith => __$EarningsOverviewCopyWithImpl<_EarningsOverview>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EarningsOverviewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EarningsOverview&&(identical(other.today, today) || other.today == today)&&(identical(other.week, week) || other.week == week)&&(identical(other.month, month) || other.month == month)&&(identical(other.year, year) || other.year == year)&&const DeepCollectionEquality().equals(other._recentPayouts, _recentPayouts)&&(identical(other.unsettledInr, unsettledInr) || other.unsettledInr == unsettledInr));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,today,week,month,year,const DeepCollectionEquality().hash(_recentPayouts),unsettledInr);

@override
String toString() {
  return 'EarningsOverview(today: $today, week: $week, month: $month, year: $year, recentPayouts: $recentPayouts, unsettledInr: $unsettledInr)';
}


}

/// @nodoc
abstract mixin class _$EarningsOverviewCopyWith<$Res> implements $EarningsOverviewCopyWith<$Res> {
  factory _$EarningsOverviewCopyWith(_EarningsOverview value, $Res Function(_EarningsOverview) _then) = __$EarningsOverviewCopyWithImpl;
@override @useResult
$Res call({
 EarningsPeriod today, EarningsPeriod week, EarningsPeriod month, EarningsPeriod year, List<PayoutEntry> recentPayouts, int unsettledInr
});


@override $EarningsPeriodCopyWith<$Res> get today;@override $EarningsPeriodCopyWith<$Res> get week;@override $EarningsPeriodCopyWith<$Res> get month;@override $EarningsPeriodCopyWith<$Res> get year;

}
/// @nodoc
class __$EarningsOverviewCopyWithImpl<$Res>
    implements _$EarningsOverviewCopyWith<$Res> {
  __$EarningsOverviewCopyWithImpl(this._self, this._then);

  final _EarningsOverview _self;
  final $Res Function(_EarningsOverview) _then;

/// Create a copy of EarningsOverview
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? today = null,Object? week = null,Object? month = null,Object? year = null,Object? recentPayouts = null,Object? unsettledInr = null,}) {
  return _then(_EarningsOverview(
today: null == today ? _self.today : today // ignore: cast_nullable_to_non_nullable
as EarningsPeriod,week: null == week ? _self.week : week // ignore: cast_nullable_to_non_nullable
as EarningsPeriod,month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as EarningsPeriod,year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as EarningsPeriod,recentPayouts: null == recentPayouts ? _self._recentPayouts : recentPayouts // ignore: cast_nullable_to_non_nullable
as List<PayoutEntry>,unsettledInr: null == unsettledInr ? _self.unsettledInr : unsettledInr // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of EarningsOverview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EarningsPeriodCopyWith<$Res> get today {
  
  return $EarningsPeriodCopyWith<$Res>(_self.today, (value) {
    return _then(_self.copyWith(today: value));
  });
}/// Create a copy of EarningsOverview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EarningsPeriodCopyWith<$Res> get week {
  
  return $EarningsPeriodCopyWith<$Res>(_self.week, (value) {
    return _then(_self.copyWith(week: value));
  });
}/// Create a copy of EarningsOverview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EarningsPeriodCopyWith<$Res> get month {
  
  return $EarningsPeriodCopyWith<$Res>(_self.month, (value) {
    return _then(_self.copyWith(month: value));
  });
}/// Create a copy of EarningsOverview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EarningsPeriodCopyWith<$Res> get year {
  
  return $EarningsPeriodCopyWith<$Res>(_self.year, (value) {
    return _then(_self.copyWith(year: value));
  });
}
}

// dart format on
