// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'maker_profile.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MakerProfile {

 String get id; String get name; String get owner; String get bio; String get locality; double get distanceKm; double get rating; int get reviews; int get yearsActive; String get fssaiNumber; String get hygieneGrade; String get bannerEmoji; String get bannerHex; bool get verified; int get monthlyCapacity; int get leadTimeDays; bool get acceptsCustomOrders; List<String> get specialities; List<String> get galleryEmojis;
/// Create a copy of MakerProfile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MakerProfileCopyWith<MakerProfile> get copyWith => _$MakerProfileCopyWithImpl<MakerProfile>(this as MakerProfile, _$identity);

  /// Serializes this MakerProfile to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MakerProfile&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.owner, owner) || other.owner == owner)&&(identical(other.bio, bio) || other.bio == bio)&&(identical(other.locality, locality) || other.locality == locality)&&(identical(other.distanceKm, distanceKm) || other.distanceKm == distanceKm)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.reviews, reviews) || other.reviews == reviews)&&(identical(other.yearsActive, yearsActive) || other.yearsActive == yearsActive)&&(identical(other.fssaiNumber, fssaiNumber) || other.fssaiNumber == fssaiNumber)&&(identical(other.hygieneGrade, hygieneGrade) || other.hygieneGrade == hygieneGrade)&&(identical(other.bannerEmoji, bannerEmoji) || other.bannerEmoji == bannerEmoji)&&(identical(other.bannerHex, bannerHex) || other.bannerHex == bannerHex)&&(identical(other.verified, verified) || other.verified == verified)&&(identical(other.monthlyCapacity, monthlyCapacity) || other.monthlyCapacity == monthlyCapacity)&&(identical(other.leadTimeDays, leadTimeDays) || other.leadTimeDays == leadTimeDays)&&(identical(other.acceptsCustomOrders, acceptsCustomOrders) || other.acceptsCustomOrders == acceptsCustomOrders)&&const DeepCollectionEquality().equals(other.specialities, specialities)&&const DeepCollectionEquality().equals(other.galleryEmojis, galleryEmojis));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,name,owner,bio,locality,distanceKm,rating,reviews,yearsActive,fssaiNumber,hygieneGrade,bannerEmoji,bannerHex,verified,monthlyCapacity,leadTimeDays,acceptsCustomOrders,const DeepCollectionEquality().hash(specialities),const DeepCollectionEquality().hash(galleryEmojis)]);

@override
String toString() {
  return 'MakerProfile(id: $id, name: $name, owner: $owner, bio: $bio, locality: $locality, distanceKm: $distanceKm, rating: $rating, reviews: $reviews, yearsActive: $yearsActive, fssaiNumber: $fssaiNumber, hygieneGrade: $hygieneGrade, bannerEmoji: $bannerEmoji, bannerHex: $bannerHex, verified: $verified, monthlyCapacity: $monthlyCapacity, leadTimeDays: $leadTimeDays, acceptsCustomOrders: $acceptsCustomOrders, specialities: $specialities, galleryEmojis: $galleryEmojis)';
}


}

/// @nodoc
abstract mixin class $MakerProfileCopyWith<$Res>  {
  factory $MakerProfileCopyWith(MakerProfile value, $Res Function(MakerProfile) _then) = _$MakerProfileCopyWithImpl;
@useResult
$Res call({
 String id, String name, String owner, String bio, String locality, double distanceKm, double rating, int reviews, int yearsActive, String fssaiNumber, String hygieneGrade, String bannerEmoji, String bannerHex, bool verified, int monthlyCapacity, int leadTimeDays, bool acceptsCustomOrders, List<String> specialities, List<String> galleryEmojis
});




}
/// @nodoc
class _$MakerProfileCopyWithImpl<$Res>
    implements $MakerProfileCopyWith<$Res> {
  _$MakerProfileCopyWithImpl(this._self, this._then);

  final MakerProfile _self;
  final $Res Function(MakerProfile) _then;

/// Create a copy of MakerProfile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? owner = null,Object? bio = null,Object? locality = null,Object? distanceKm = null,Object? rating = null,Object? reviews = null,Object? yearsActive = null,Object? fssaiNumber = null,Object? hygieneGrade = null,Object? bannerEmoji = null,Object? bannerHex = null,Object? verified = null,Object? monthlyCapacity = null,Object? leadTimeDays = null,Object? acceptsCustomOrders = null,Object? specialities = null,Object? galleryEmojis = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,owner: null == owner ? _self.owner : owner // ignore: cast_nullable_to_non_nullable
as String,bio: null == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String,locality: null == locality ? _self.locality : locality // ignore: cast_nullable_to_non_nullable
as String,distanceKm: null == distanceKm ? _self.distanceKm : distanceKm // ignore: cast_nullable_to_non_nullable
as double,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as double,reviews: null == reviews ? _self.reviews : reviews // ignore: cast_nullable_to_non_nullable
as int,yearsActive: null == yearsActive ? _self.yearsActive : yearsActive // ignore: cast_nullable_to_non_nullable
as int,fssaiNumber: null == fssaiNumber ? _self.fssaiNumber : fssaiNumber // ignore: cast_nullable_to_non_nullable
as String,hygieneGrade: null == hygieneGrade ? _self.hygieneGrade : hygieneGrade // ignore: cast_nullable_to_non_nullable
as String,bannerEmoji: null == bannerEmoji ? _self.bannerEmoji : bannerEmoji // ignore: cast_nullable_to_non_nullable
as String,bannerHex: null == bannerHex ? _self.bannerHex : bannerHex // ignore: cast_nullable_to_non_nullable
as String,verified: null == verified ? _self.verified : verified // ignore: cast_nullable_to_non_nullable
as bool,monthlyCapacity: null == monthlyCapacity ? _self.monthlyCapacity : monthlyCapacity // ignore: cast_nullable_to_non_nullable
as int,leadTimeDays: null == leadTimeDays ? _self.leadTimeDays : leadTimeDays // ignore: cast_nullable_to_non_nullable
as int,acceptsCustomOrders: null == acceptsCustomOrders ? _self.acceptsCustomOrders : acceptsCustomOrders // ignore: cast_nullable_to_non_nullable
as bool,specialities: null == specialities ? _self.specialities : specialities // ignore: cast_nullable_to_non_nullable
as List<String>,galleryEmojis: null == galleryEmojis ? _self.galleryEmojis : galleryEmojis // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [MakerProfile].
extension MakerProfilePatterns on MakerProfile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MakerProfile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MakerProfile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MakerProfile value)  $default,){
final _that = this;
switch (_that) {
case _MakerProfile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MakerProfile value)?  $default,){
final _that = this;
switch (_that) {
case _MakerProfile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String owner,  String bio,  String locality,  double distanceKm,  double rating,  int reviews,  int yearsActive,  String fssaiNumber,  String hygieneGrade,  String bannerEmoji,  String bannerHex,  bool verified,  int monthlyCapacity,  int leadTimeDays,  bool acceptsCustomOrders,  List<String> specialities,  List<String> galleryEmojis)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MakerProfile() when $default != null:
return $default(_that.id,_that.name,_that.owner,_that.bio,_that.locality,_that.distanceKm,_that.rating,_that.reviews,_that.yearsActive,_that.fssaiNumber,_that.hygieneGrade,_that.bannerEmoji,_that.bannerHex,_that.verified,_that.monthlyCapacity,_that.leadTimeDays,_that.acceptsCustomOrders,_that.specialities,_that.galleryEmojis);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String owner,  String bio,  String locality,  double distanceKm,  double rating,  int reviews,  int yearsActive,  String fssaiNumber,  String hygieneGrade,  String bannerEmoji,  String bannerHex,  bool verified,  int monthlyCapacity,  int leadTimeDays,  bool acceptsCustomOrders,  List<String> specialities,  List<String> galleryEmojis)  $default,) {final _that = this;
switch (_that) {
case _MakerProfile():
return $default(_that.id,_that.name,_that.owner,_that.bio,_that.locality,_that.distanceKm,_that.rating,_that.reviews,_that.yearsActive,_that.fssaiNumber,_that.hygieneGrade,_that.bannerEmoji,_that.bannerHex,_that.verified,_that.monthlyCapacity,_that.leadTimeDays,_that.acceptsCustomOrders,_that.specialities,_that.galleryEmojis);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String owner,  String bio,  String locality,  double distanceKm,  double rating,  int reviews,  int yearsActive,  String fssaiNumber,  String hygieneGrade,  String bannerEmoji,  String bannerHex,  bool verified,  int monthlyCapacity,  int leadTimeDays,  bool acceptsCustomOrders,  List<String> specialities,  List<String> galleryEmojis)?  $default,) {final _that = this;
switch (_that) {
case _MakerProfile() when $default != null:
return $default(_that.id,_that.name,_that.owner,_that.bio,_that.locality,_that.distanceKm,_that.rating,_that.reviews,_that.yearsActive,_that.fssaiNumber,_that.hygieneGrade,_that.bannerEmoji,_that.bannerHex,_that.verified,_that.monthlyCapacity,_that.leadTimeDays,_that.acceptsCustomOrders,_that.specialities,_that.galleryEmojis);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MakerProfile implements MakerProfile {
  const _MakerProfile({required this.id, required this.name, required this.owner, required this.bio, required this.locality, required this.distanceKm, required this.rating, required this.reviews, required this.yearsActive, required this.fssaiNumber, required this.hygieneGrade, required this.bannerEmoji, required this.bannerHex, required this.verified, required this.monthlyCapacity, required this.leadTimeDays, this.acceptsCustomOrders = false, final  List<String> specialities = const <String>[], final  List<String> galleryEmojis = const <String>[]}): _specialities = specialities,_galleryEmojis = galleryEmojis;
  factory _MakerProfile.fromJson(Map<String, dynamic> json) => _$MakerProfileFromJson(json);

@override final  String id;
@override final  String name;
@override final  String owner;
@override final  String bio;
@override final  String locality;
@override final  double distanceKm;
@override final  double rating;
@override final  int reviews;
@override final  int yearsActive;
@override final  String fssaiNumber;
@override final  String hygieneGrade;
@override final  String bannerEmoji;
@override final  String bannerHex;
@override final  bool verified;
@override final  int monthlyCapacity;
@override final  int leadTimeDays;
@override@JsonKey() final  bool acceptsCustomOrders;
 final  List<String> _specialities;
@override@JsonKey() List<String> get specialities {
  if (_specialities is EqualUnmodifiableListView) return _specialities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_specialities);
}

 final  List<String> _galleryEmojis;
@override@JsonKey() List<String> get galleryEmojis {
  if (_galleryEmojis is EqualUnmodifiableListView) return _galleryEmojis;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_galleryEmojis);
}


/// Create a copy of MakerProfile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MakerProfileCopyWith<_MakerProfile> get copyWith => __$MakerProfileCopyWithImpl<_MakerProfile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MakerProfileToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MakerProfile&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.owner, owner) || other.owner == owner)&&(identical(other.bio, bio) || other.bio == bio)&&(identical(other.locality, locality) || other.locality == locality)&&(identical(other.distanceKm, distanceKm) || other.distanceKm == distanceKm)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.reviews, reviews) || other.reviews == reviews)&&(identical(other.yearsActive, yearsActive) || other.yearsActive == yearsActive)&&(identical(other.fssaiNumber, fssaiNumber) || other.fssaiNumber == fssaiNumber)&&(identical(other.hygieneGrade, hygieneGrade) || other.hygieneGrade == hygieneGrade)&&(identical(other.bannerEmoji, bannerEmoji) || other.bannerEmoji == bannerEmoji)&&(identical(other.bannerHex, bannerHex) || other.bannerHex == bannerHex)&&(identical(other.verified, verified) || other.verified == verified)&&(identical(other.monthlyCapacity, monthlyCapacity) || other.monthlyCapacity == monthlyCapacity)&&(identical(other.leadTimeDays, leadTimeDays) || other.leadTimeDays == leadTimeDays)&&(identical(other.acceptsCustomOrders, acceptsCustomOrders) || other.acceptsCustomOrders == acceptsCustomOrders)&&const DeepCollectionEquality().equals(other._specialities, _specialities)&&const DeepCollectionEquality().equals(other._galleryEmojis, _galleryEmojis));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,name,owner,bio,locality,distanceKm,rating,reviews,yearsActive,fssaiNumber,hygieneGrade,bannerEmoji,bannerHex,verified,monthlyCapacity,leadTimeDays,acceptsCustomOrders,const DeepCollectionEquality().hash(_specialities),const DeepCollectionEquality().hash(_galleryEmojis)]);

@override
String toString() {
  return 'MakerProfile(id: $id, name: $name, owner: $owner, bio: $bio, locality: $locality, distanceKm: $distanceKm, rating: $rating, reviews: $reviews, yearsActive: $yearsActive, fssaiNumber: $fssaiNumber, hygieneGrade: $hygieneGrade, bannerEmoji: $bannerEmoji, bannerHex: $bannerHex, verified: $verified, monthlyCapacity: $monthlyCapacity, leadTimeDays: $leadTimeDays, acceptsCustomOrders: $acceptsCustomOrders, specialities: $specialities, galleryEmojis: $galleryEmojis)';
}


}

/// @nodoc
abstract mixin class _$MakerProfileCopyWith<$Res> implements $MakerProfileCopyWith<$Res> {
  factory _$MakerProfileCopyWith(_MakerProfile value, $Res Function(_MakerProfile) _then) = __$MakerProfileCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String owner, String bio, String locality, double distanceKm, double rating, int reviews, int yearsActive, String fssaiNumber, String hygieneGrade, String bannerEmoji, String bannerHex, bool verified, int monthlyCapacity, int leadTimeDays, bool acceptsCustomOrders, List<String> specialities, List<String> galleryEmojis
});




}
/// @nodoc
class __$MakerProfileCopyWithImpl<$Res>
    implements _$MakerProfileCopyWith<$Res> {
  __$MakerProfileCopyWithImpl(this._self, this._then);

  final _MakerProfile _self;
  final $Res Function(_MakerProfile) _then;

/// Create a copy of MakerProfile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? owner = null,Object? bio = null,Object? locality = null,Object? distanceKm = null,Object? rating = null,Object? reviews = null,Object? yearsActive = null,Object? fssaiNumber = null,Object? hygieneGrade = null,Object? bannerEmoji = null,Object? bannerHex = null,Object? verified = null,Object? monthlyCapacity = null,Object? leadTimeDays = null,Object? acceptsCustomOrders = null,Object? specialities = null,Object? galleryEmojis = null,}) {
  return _then(_MakerProfile(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,owner: null == owner ? _self.owner : owner // ignore: cast_nullable_to_non_nullable
as String,bio: null == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String,locality: null == locality ? _self.locality : locality // ignore: cast_nullable_to_non_nullable
as String,distanceKm: null == distanceKm ? _self.distanceKm : distanceKm // ignore: cast_nullable_to_non_nullable
as double,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as double,reviews: null == reviews ? _self.reviews : reviews // ignore: cast_nullable_to_non_nullable
as int,yearsActive: null == yearsActive ? _self.yearsActive : yearsActive // ignore: cast_nullable_to_non_nullable
as int,fssaiNumber: null == fssaiNumber ? _self.fssaiNumber : fssaiNumber // ignore: cast_nullable_to_non_nullable
as String,hygieneGrade: null == hygieneGrade ? _self.hygieneGrade : hygieneGrade // ignore: cast_nullable_to_non_nullable
as String,bannerEmoji: null == bannerEmoji ? _self.bannerEmoji : bannerEmoji // ignore: cast_nullable_to_non_nullable
as String,bannerHex: null == bannerHex ? _self.bannerHex : bannerHex // ignore: cast_nullable_to_non_nullable
as String,verified: null == verified ? _self.verified : verified // ignore: cast_nullable_to_non_nullable
as bool,monthlyCapacity: null == monthlyCapacity ? _self.monthlyCapacity : monthlyCapacity // ignore: cast_nullable_to_non_nullable
as int,leadTimeDays: null == leadTimeDays ? _self.leadTimeDays : leadTimeDays // ignore: cast_nullable_to_non_nullable
as int,acceptsCustomOrders: null == acceptsCustomOrders ? _self.acceptsCustomOrders : acceptsCustomOrders // ignore: cast_nullable_to_non_nullable
as bool,specialities: null == specialities ? _self._specialities : specialities // ignore: cast_nullable_to_non_nullable
as List<String>,galleryEmojis: null == galleryEmojis ? _self._galleryEmojis : galleryEmojis // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
