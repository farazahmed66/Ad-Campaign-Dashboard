// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'campaign_details_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CampaignDetailsState {

 Result<CampaignDetailsResponse> get detailsRes; Result<CampaignHistoryResponse> get historyRes; Result<ForecastResponse> get forecastRes;
/// Create a copy of CampaignDetailsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CampaignDetailsStateCopyWith<CampaignDetailsState> get copyWith => _$CampaignDetailsStateCopyWithImpl<CampaignDetailsState>(this as CampaignDetailsState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CampaignDetailsState&&(identical(other.detailsRes, detailsRes) || other.detailsRes == detailsRes)&&(identical(other.historyRes, historyRes) || other.historyRes == historyRes)&&(identical(other.forecastRes, forecastRes) || other.forecastRes == forecastRes));
}


@override
int get hashCode => Object.hash(runtimeType,detailsRes,historyRes,forecastRes);

@override
String toString() {
  return 'CampaignDetailsState(detailsRes: $detailsRes, historyRes: $historyRes, forecastRes: $forecastRes)';
}


}

/// @nodoc
abstract mixin class $CampaignDetailsStateCopyWith<$Res>  {
  factory $CampaignDetailsStateCopyWith(CampaignDetailsState value, $Res Function(CampaignDetailsState) _then) = _$CampaignDetailsStateCopyWithImpl;
@useResult
$Res call({
 Result<CampaignDetailsResponse> detailsRes, Result<CampaignHistoryResponse> historyRes, Result<ForecastResponse> forecastRes
});




}
/// @nodoc
class _$CampaignDetailsStateCopyWithImpl<$Res>
    implements $CampaignDetailsStateCopyWith<$Res> {
  _$CampaignDetailsStateCopyWithImpl(this._self, this._then);

  final CampaignDetailsState _self;
  final $Res Function(CampaignDetailsState) _then;

/// Create a copy of CampaignDetailsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? detailsRes = null,Object? historyRes = null,Object? forecastRes = null,}) {
  return _then(_self.copyWith(
detailsRes: null == detailsRes ? _self.detailsRes : detailsRes // ignore: cast_nullable_to_non_nullable
as Result<CampaignDetailsResponse>,historyRes: null == historyRes ? _self.historyRes : historyRes // ignore: cast_nullable_to_non_nullable
as Result<CampaignHistoryResponse>,forecastRes: null == forecastRes ? _self.forecastRes : forecastRes // ignore: cast_nullable_to_non_nullable
as Result<ForecastResponse>,
  ));
}

}


/// Adds pattern-matching-related methods to [CampaignDetailsState].
extension CampaignDetailsStatePatterns on CampaignDetailsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CampaignDetailsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CampaignDetailsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CampaignDetailsState value)  $default,){
final _that = this;
switch (_that) {
case _CampaignDetailsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CampaignDetailsState value)?  $default,){
final _that = this;
switch (_that) {
case _CampaignDetailsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Result<CampaignDetailsResponse> detailsRes,  Result<CampaignHistoryResponse> historyRes,  Result<ForecastResponse> forecastRes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CampaignDetailsState() when $default != null:
return $default(_that.detailsRes,_that.historyRes,_that.forecastRes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Result<CampaignDetailsResponse> detailsRes,  Result<CampaignHistoryResponse> historyRes,  Result<ForecastResponse> forecastRes)  $default,) {final _that = this;
switch (_that) {
case _CampaignDetailsState():
return $default(_that.detailsRes,_that.historyRes,_that.forecastRes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Result<CampaignDetailsResponse> detailsRes,  Result<CampaignHistoryResponse> historyRes,  Result<ForecastResponse> forecastRes)?  $default,) {final _that = this;
switch (_that) {
case _CampaignDetailsState() when $default != null:
return $default(_that.detailsRes,_that.historyRes,_that.forecastRes);case _:
  return null;

}
}

}

/// @nodoc


class _CampaignDetailsState implements CampaignDetailsState {
   _CampaignDetailsState({required this.detailsRes, required this.historyRes, required this.forecastRes});
  

@override final  Result<CampaignDetailsResponse> detailsRes;
@override final  Result<CampaignHistoryResponse> historyRes;
@override final  Result<ForecastResponse> forecastRes;

/// Create a copy of CampaignDetailsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CampaignDetailsStateCopyWith<_CampaignDetailsState> get copyWith => __$CampaignDetailsStateCopyWithImpl<_CampaignDetailsState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CampaignDetailsState&&(identical(other.detailsRes, detailsRes) || other.detailsRes == detailsRes)&&(identical(other.historyRes, historyRes) || other.historyRes == historyRes)&&(identical(other.forecastRes, forecastRes) || other.forecastRes == forecastRes));
}


@override
int get hashCode => Object.hash(runtimeType,detailsRes,historyRes,forecastRes);

@override
String toString() {
  return 'CampaignDetailsState(detailsRes: $detailsRes, historyRes: $historyRes, forecastRes: $forecastRes)';
}


}

/// @nodoc
abstract mixin class _$CampaignDetailsStateCopyWith<$Res> implements $CampaignDetailsStateCopyWith<$Res> {
  factory _$CampaignDetailsStateCopyWith(_CampaignDetailsState value, $Res Function(_CampaignDetailsState) _then) = __$CampaignDetailsStateCopyWithImpl;
@override @useResult
$Res call({
 Result<CampaignDetailsResponse> detailsRes, Result<CampaignHistoryResponse> historyRes, Result<ForecastResponse> forecastRes
});




}
/// @nodoc
class __$CampaignDetailsStateCopyWithImpl<$Res>
    implements _$CampaignDetailsStateCopyWith<$Res> {
  __$CampaignDetailsStateCopyWithImpl(this._self, this._then);

  final _CampaignDetailsState _self;
  final $Res Function(_CampaignDetailsState) _then;

/// Create a copy of CampaignDetailsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? detailsRes = null,Object? historyRes = null,Object? forecastRes = null,}) {
  return _then(_CampaignDetailsState(
detailsRes: null == detailsRes ? _self.detailsRes : detailsRes // ignore: cast_nullable_to_non_nullable
as Result<CampaignDetailsResponse>,historyRes: null == historyRes ? _self.historyRes : historyRes // ignore: cast_nullable_to_non_nullable
as Result<CampaignHistoryResponse>,forecastRes: null == forecastRes ? _self.forecastRes : forecastRes // ignore: cast_nullable_to_non_nullable
as Result<ForecastResponse>,
  ));
}


}

// dart format on
