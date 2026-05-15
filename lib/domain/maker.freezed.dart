// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'maker.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Maker {

 String get id; String get name; String get owner; String get initials; String get phone; String get email; String get location; double get rating; int get reviews; int get yearsActive; bool get verified;
/// Create a copy of Maker
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MakerCopyWith<Maker> get copyWith => _$MakerCopyWithImpl<Maker>(this as Maker, _$identity);

  /// Serializes this Maker to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Maker&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.owner, owner) || other.owner == owner)&&(identical(other.initials, initials) || other.initials == initials)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.email, email) || other.email == email)&&(identical(other.location, location) || other.location == location)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.reviews, reviews) || other.reviews == reviews)&&(identical(other.yearsActive, yearsActive) || other.yearsActive == yearsActive)&&(identical(other.verified, verified) || other.verified == verified));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,owner,initials,phone,email,location,rating,reviews,yearsActive,verified);

@override
String toString() {
  return 'Maker(id: $id, name: $name, owner: $owner, initials: $initials, phone: $phone, email: $email, location: $location, rating: $rating, reviews: $reviews, yearsActive: $yearsActive, verified: $verified)';
}


}

/// @nodoc
abstract mixin class $MakerCopyWith<$Res>  {
  factory $MakerCopyWith(Maker value, $Res Function(Maker) _then) = _$MakerCopyWithImpl;
@useResult
$Res call({
 String id, String name, String owner, String initials, String phone, String email, String location, double rating, int reviews, int yearsActive, bool verified
});




}
/// @nodoc
class _$MakerCopyWithImpl<$Res>
    implements $MakerCopyWith<$Res> {
  _$MakerCopyWithImpl(this._self, this._then);

  final Maker _self;
  final $Res Function(Maker) _then;

/// Create a copy of Maker
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? owner = null,Object? initials = null,Object? phone = null,Object? email = null,Object? location = null,Object? rating = null,Object? reviews = null,Object? yearsActive = null,Object? verified = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,owner: null == owner ? _self.owner : owner // ignore: cast_nullable_to_non_nullable
as String,initials: null == initials ? _self.initials : initials // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as double,reviews: null == reviews ? _self.reviews : reviews // ignore: cast_nullable_to_non_nullable
as int,yearsActive: null == yearsActive ? _self.yearsActive : yearsActive // ignore: cast_nullable_to_non_nullable
as int,verified: null == verified ? _self.verified : verified // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [Maker].
extension MakerPatterns on Maker {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Maker value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Maker() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Maker value)  $default,){
final _that = this;
switch (_that) {
case _Maker():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Maker value)?  $default,){
final _that = this;
switch (_that) {
case _Maker() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String owner,  String initials,  String phone,  String email,  String location,  double rating,  int reviews,  int yearsActive,  bool verified)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Maker() when $default != null:
return $default(_that.id,_that.name,_that.owner,_that.initials,_that.phone,_that.email,_that.location,_that.rating,_that.reviews,_that.yearsActive,_that.verified);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String owner,  String initials,  String phone,  String email,  String location,  double rating,  int reviews,  int yearsActive,  bool verified)  $default,) {final _that = this;
switch (_that) {
case _Maker():
return $default(_that.id,_that.name,_that.owner,_that.initials,_that.phone,_that.email,_that.location,_that.rating,_that.reviews,_that.yearsActive,_that.verified);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String owner,  String initials,  String phone,  String email,  String location,  double rating,  int reviews,  int yearsActive,  bool verified)?  $default,) {final _that = this;
switch (_that) {
case _Maker() when $default != null:
return $default(_that.id,_that.name,_that.owner,_that.initials,_that.phone,_that.email,_that.location,_that.rating,_that.reviews,_that.yearsActive,_that.verified);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Maker implements Maker {
  const _Maker({required this.id, required this.name, required this.owner, required this.initials, required this.phone, required this.email, required this.location, required this.rating, required this.reviews, required this.yearsActive, required this.verified});
  factory _Maker.fromJson(Map<String, dynamic> json) => _$MakerFromJson(json);

@override final  String id;
@override final  String name;
@override final  String owner;
@override final  String initials;
@override final  String phone;
@override final  String email;
@override final  String location;
@override final  double rating;
@override final  int reviews;
@override final  int yearsActive;
@override final  bool verified;

/// Create a copy of Maker
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MakerCopyWith<_Maker> get copyWith => __$MakerCopyWithImpl<_Maker>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MakerToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Maker&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.owner, owner) || other.owner == owner)&&(identical(other.initials, initials) || other.initials == initials)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.email, email) || other.email == email)&&(identical(other.location, location) || other.location == location)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.reviews, reviews) || other.reviews == reviews)&&(identical(other.yearsActive, yearsActive) || other.yearsActive == yearsActive)&&(identical(other.verified, verified) || other.verified == verified));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,owner,initials,phone,email,location,rating,reviews,yearsActive,verified);

@override
String toString() {
  return 'Maker(id: $id, name: $name, owner: $owner, initials: $initials, phone: $phone, email: $email, location: $location, rating: $rating, reviews: $reviews, yearsActive: $yearsActive, verified: $verified)';
}


}

/// @nodoc
abstract mixin class _$MakerCopyWith<$Res> implements $MakerCopyWith<$Res> {
  factory _$MakerCopyWith(_Maker value, $Res Function(_Maker) _then) = __$MakerCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String owner, String initials, String phone, String email, String location, double rating, int reviews, int yearsActive, bool verified
});




}
/// @nodoc
class __$MakerCopyWithImpl<$Res>
    implements _$MakerCopyWith<$Res> {
  __$MakerCopyWithImpl(this._self, this._then);

  final _Maker _self;
  final $Res Function(_Maker) _then;

/// Create a copy of Maker
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? owner = null,Object? initials = null,Object? phone = null,Object? email = null,Object? location = null,Object? rating = null,Object? reviews = null,Object? yearsActive = null,Object? verified = null,}) {
  return _then(_Maker(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,owner: null == owner ? _self.owner : owner // ignore: cast_nullable_to_non_nullable
as String,initials: null == initials ? _self.initials : initials // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as double,reviews: null == reviews ? _self.reviews : reviews // ignore: cast_nullable_to_non_nullable
as int,yearsActive: null == yearsActive ? _self.yearsActive : yearsActive // ignore: cast_nullable_to_non_nullable
as int,verified: null == verified ? _self.verified : verified // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
