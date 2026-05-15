// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'maker_card.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MakerCard {

 String get id; String get name; String get owner; String get locality; double get distanceKm; double get rating; int get reviews;/// One-line speciality blurb shown under the maker name.
 String get speciality;/// Display-only lead-time hint. Real lead times live on each Item.
 int get leadTimeDays; String get bannerEmoji; String get bannerHex; bool get verified; String get hygieneGrade;/// Offer percentage on the maker's flagship items.
 int? get offerPct;/// Optional offer copy paired with [offerPct] — e.g. "on festival orders".
 String? get offerLabel; bool get promoted; List<String> get tags;
/// Create a copy of MakerCard
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MakerCardCopyWith<MakerCard> get copyWith => _$MakerCardCopyWithImpl<MakerCard>(this as MakerCard, _$identity);

  /// Serializes this MakerCard to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MakerCard&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.owner, owner) || other.owner == owner)&&(identical(other.locality, locality) || other.locality == locality)&&(identical(other.distanceKm, distanceKm) || other.distanceKm == distanceKm)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.reviews, reviews) || other.reviews == reviews)&&(identical(other.speciality, speciality) || other.speciality == speciality)&&(identical(other.leadTimeDays, leadTimeDays) || other.leadTimeDays == leadTimeDays)&&(identical(other.bannerEmoji, bannerEmoji) || other.bannerEmoji == bannerEmoji)&&(identical(other.bannerHex, bannerHex) || other.bannerHex == bannerHex)&&(identical(other.verified, verified) || other.verified == verified)&&(identical(other.hygieneGrade, hygieneGrade) || other.hygieneGrade == hygieneGrade)&&(identical(other.offerPct, offerPct) || other.offerPct == offerPct)&&(identical(other.offerLabel, offerLabel) || other.offerLabel == offerLabel)&&(identical(other.promoted, promoted) || other.promoted == promoted)&&const DeepCollectionEquality().equals(other.tags, tags));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,owner,locality,distanceKm,rating,reviews,speciality,leadTimeDays,bannerEmoji,bannerHex,verified,hygieneGrade,offerPct,offerLabel,promoted,const DeepCollectionEquality().hash(tags));

@override
String toString() {
  return 'MakerCard(id: $id, name: $name, owner: $owner, locality: $locality, distanceKm: $distanceKm, rating: $rating, reviews: $reviews, speciality: $speciality, leadTimeDays: $leadTimeDays, bannerEmoji: $bannerEmoji, bannerHex: $bannerHex, verified: $verified, hygieneGrade: $hygieneGrade, offerPct: $offerPct, offerLabel: $offerLabel, promoted: $promoted, tags: $tags)';
}


}

/// @nodoc
abstract mixin class $MakerCardCopyWith<$Res>  {
  factory $MakerCardCopyWith(MakerCard value, $Res Function(MakerCard) _then) = _$MakerCardCopyWithImpl;
@useResult
$Res call({
 String id, String name, String owner, String locality, double distanceKm, double rating, int reviews, String speciality, int leadTimeDays, String bannerEmoji, String bannerHex, bool verified, String hygieneGrade, int? offerPct, String? offerLabel, bool promoted, List<String> tags
});




}
/// @nodoc
class _$MakerCardCopyWithImpl<$Res>
    implements $MakerCardCopyWith<$Res> {
  _$MakerCardCopyWithImpl(this._self, this._then);

  final MakerCard _self;
  final $Res Function(MakerCard) _then;

/// Create a copy of MakerCard
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? owner = null,Object? locality = null,Object? distanceKm = null,Object? rating = null,Object? reviews = null,Object? speciality = null,Object? leadTimeDays = null,Object? bannerEmoji = null,Object? bannerHex = null,Object? verified = null,Object? hygieneGrade = null,Object? offerPct = freezed,Object? offerLabel = freezed,Object? promoted = null,Object? tags = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,owner: null == owner ? _self.owner : owner // ignore: cast_nullable_to_non_nullable
as String,locality: null == locality ? _self.locality : locality // ignore: cast_nullable_to_non_nullable
as String,distanceKm: null == distanceKm ? _self.distanceKm : distanceKm // ignore: cast_nullable_to_non_nullable
as double,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as double,reviews: null == reviews ? _self.reviews : reviews // ignore: cast_nullable_to_non_nullable
as int,speciality: null == speciality ? _self.speciality : speciality // ignore: cast_nullable_to_non_nullable
as String,leadTimeDays: null == leadTimeDays ? _self.leadTimeDays : leadTimeDays // ignore: cast_nullable_to_non_nullable
as int,bannerEmoji: null == bannerEmoji ? _self.bannerEmoji : bannerEmoji // ignore: cast_nullable_to_non_nullable
as String,bannerHex: null == bannerHex ? _self.bannerHex : bannerHex // ignore: cast_nullable_to_non_nullable
as String,verified: null == verified ? _self.verified : verified // ignore: cast_nullable_to_non_nullable
as bool,hygieneGrade: null == hygieneGrade ? _self.hygieneGrade : hygieneGrade // ignore: cast_nullable_to_non_nullable
as String,offerPct: freezed == offerPct ? _self.offerPct : offerPct // ignore: cast_nullable_to_non_nullable
as int?,offerLabel: freezed == offerLabel ? _self.offerLabel : offerLabel // ignore: cast_nullable_to_non_nullable
as String?,promoted: null == promoted ? _self.promoted : promoted // ignore: cast_nullable_to_non_nullable
as bool,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [MakerCard].
extension MakerCardPatterns on MakerCard {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MakerCard value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MakerCard() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MakerCard value)  $default,){
final _that = this;
switch (_that) {
case _MakerCard():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MakerCard value)?  $default,){
final _that = this;
switch (_that) {
case _MakerCard() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String owner,  String locality,  double distanceKm,  double rating,  int reviews,  String speciality,  int leadTimeDays,  String bannerEmoji,  String bannerHex,  bool verified,  String hygieneGrade,  int? offerPct,  String? offerLabel,  bool promoted,  List<String> tags)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MakerCard() when $default != null:
return $default(_that.id,_that.name,_that.owner,_that.locality,_that.distanceKm,_that.rating,_that.reviews,_that.speciality,_that.leadTimeDays,_that.bannerEmoji,_that.bannerHex,_that.verified,_that.hygieneGrade,_that.offerPct,_that.offerLabel,_that.promoted,_that.tags);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String owner,  String locality,  double distanceKm,  double rating,  int reviews,  String speciality,  int leadTimeDays,  String bannerEmoji,  String bannerHex,  bool verified,  String hygieneGrade,  int? offerPct,  String? offerLabel,  bool promoted,  List<String> tags)  $default,) {final _that = this;
switch (_that) {
case _MakerCard():
return $default(_that.id,_that.name,_that.owner,_that.locality,_that.distanceKm,_that.rating,_that.reviews,_that.speciality,_that.leadTimeDays,_that.bannerEmoji,_that.bannerHex,_that.verified,_that.hygieneGrade,_that.offerPct,_that.offerLabel,_that.promoted,_that.tags);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String owner,  String locality,  double distanceKm,  double rating,  int reviews,  String speciality,  int leadTimeDays,  String bannerEmoji,  String bannerHex,  bool verified,  String hygieneGrade,  int? offerPct,  String? offerLabel,  bool promoted,  List<String> tags)?  $default,) {final _that = this;
switch (_that) {
case _MakerCard() when $default != null:
return $default(_that.id,_that.name,_that.owner,_that.locality,_that.distanceKm,_that.rating,_that.reviews,_that.speciality,_that.leadTimeDays,_that.bannerEmoji,_that.bannerHex,_that.verified,_that.hygieneGrade,_that.offerPct,_that.offerLabel,_that.promoted,_that.tags);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MakerCard implements MakerCard {
  const _MakerCard({required this.id, required this.name, required this.owner, required this.locality, required this.distanceKm, required this.rating, required this.reviews, required this.speciality, required this.leadTimeDays, required this.bannerEmoji, required this.bannerHex, required this.verified, this.hygieneGrade = 'A+', this.offerPct, this.offerLabel, this.promoted = false, final  List<String> tags = const <String>[]}): _tags = tags;
  factory _MakerCard.fromJson(Map<String, dynamic> json) => _$MakerCardFromJson(json);

@override final  String id;
@override final  String name;
@override final  String owner;
@override final  String locality;
@override final  double distanceKm;
@override final  double rating;
@override final  int reviews;
/// One-line speciality blurb shown under the maker name.
@override final  String speciality;
/// Display-only lead-time hint. Real lead times live on each Item.
@override final  int leadTimeDays;
@override final  String bannerEmoji;
@override final  String bannerHex;
@override final  bool verified;
@override@JsonKey() final  String hygieneGrade;
/// Offer percentage on the maker's flagship items.
@override final  int? offerPct;
/// Optional offer copy paired with [offerPct] — e.g. "on festival orders".
@override final  String? offerLabel;
@override@JsonKey() final  bool promoted;
 final  List<String> _tags;
@override@JsonKey() List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}


/// Create a copy of MakerCard
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MakerCardCopyWith<_MakerCard> get copyWith => __$MakerCardCopyWithImpl<_MakerCard>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MakerCardToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MakerCard&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.owner, owner) || other.owner == owner)&&(identical(other.locality, locality) || other.locality == locality)&&(identical(other.distanceKm, distanceKm) || other.distanceKm == distanceKm)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.reviews, reviews) || other.reviews == reviews)&&(identical(other.speciality, speciality) || other.speciality == speciality)&&(identical(other.leadTimeDays, leadTimeDays) || other.leadTimeDays == leadTimeDays)&&(identical(other.bannerEmoji, bannerEmoji) || other.bannerEmoji == bannerEmoji)&&(identical(other.bannerHex, bannerHex) || other.bannerHex == bannerHex)&&(identical(other.verified, verified) || other.verified == verified)&&(identical(other.hygieneGrade, hygieneGrade) || other.hygieneGrade == hygieneGrade)&&(identical(other.offerPct, offerPct) || other.offerPct == offerPct)&&(identical(other.offerLabel, offerLabel) || other.offerLabel == offerLabel)&&(identical(other.promoted, promoted) || other.promoted == promoted)&&const DeepCollectionEquality().equals(other._tags, _tags));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,owner,locality,distanceKm,rating,reviews,speciality,leadTimeDays,bannerEmoji,bannerHex,verified,hygieneGrade,offerPct,offerLabel,promoted,const DeepCollectionEquality().hash(_tags));

@override
String toString() {
  return 'MakerCard(id: $id, name: $name, owner: $owner, locality: $locality, distanceKm: $distanceKm, rating: $rating, reviews: $reviews, speciality: $speciality, leadTimeDays: $leadTimeDays, bannerEmoji: $bannerEmoji, bannerHex: $bannerHex, verified: $verified, hygieneGrade: $hygieneGrade, offerPct: $offerPct, offerLabel: $offerLabel, promoted: $promoted, tags: $tags)';
}


}

/// @nodoc
abstract mixin class _$MakerCardCopyWith<$Res> implements $MakerCardCopyWith<$Res> {
  factory _$MakerCardCopyWith(_MakerCard value, $Res Function(_MakerCard) _then) = __$MakerCardCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String owner, String locality, double distanceKm, double rating, int reviews, String speciality, int leadTimeDays, String bannerEmoji, String bannerHex, bool verified, String hygieneGrade, int? offerPct, String? offerLabel, bool promoted, List<String> tags
});




}
/// @nodoc
class __$MakerCardCopyWithImpl<$Res>
    implements _$MakerCardCopyWith<$Res> {
  __$MakerCardCopyWithImpl(this._self, this._then);

  final _MakerCard _self;
  final $Res Function(_MakerCard) _then;

/// Create a copy of MakerCard
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? owner = null,Object? locality = null,Object? distanceKm = null,Object? rating = null,Object? reviews = null,Object? speciality = null,Object? leadTimeDays = null,Object? bannerEmoji = null,Object? bannerHex = null,Object? verified = null,Object? hygieneGrade = null,Object? offerPct = freezed,Object? offerLabel = freezed,Object? promoted = null,Object? tags = null,}) {
  return _then(_MakerCard(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,owner: null == owner ? _self.owner : owner // ignore: cast_nullable_to_non_nullable
as String,locality: null == locality ? _self.locality : locality // ignore: cast_nullable_to_non_nullable
as String,distanceKm: null == distanceKm ? _self.distanceKm : distanceKm // ignore: cast_nullable_to_non_nullable
as double,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as double,reviews: null == reviews ? _self.reviews : reviews // ignore: cast_nullable_to_non_nullable
as int,speciality: null == speciality ? _self.speciality : speciality // ignore: cast_nullable_to_non_nullable
as String,leadTimeDays: null == leadTimeDays ? _self.leadTimeDays : leadTimeDays // ignore: cast_nullable_to_non_nullable
as int,bannerEmoji: null == bannerEmoji ? _self.bannerEmoji : bannerEmoji // ignore: cast_nullable_to_non_nullable
as String,bannerHex: null == bannerHex ? _self.bannerHex : bannerHex // ignore: cast_nullable_to_non_nullable
as String,verified: null == verified ? _self.verified : verified // ignore: cast_nullable_to_non_nullable
as bool,hygieneGrade: null == hygieneGrade ? _self.hygieneGrade : hygieneGrade // ignore: cast_nullable_to_non_nullable
as String,offerPct: freezed == offerPct ? _self.offerPct : offerPct // ignore: cast_nullable_to_non_nullable
as int?,offerLabel: freezed == offerLabel ? _self.offerLabel : offerLabel // ignore: cast_nullable_to_non_nullable
as String?,promoted: null == promoted ? _self.promoted : promoted // ignore: cast_nullable_to_non_nullable
as bool,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
