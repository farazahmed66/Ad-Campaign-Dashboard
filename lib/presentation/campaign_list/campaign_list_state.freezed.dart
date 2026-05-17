// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'campaign_list_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CampaignListState {

 Result<CampaignListResponse> get campaignListRes; String get selectedFilter;
/// Create a copy of CampaignListState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CampaignListStateCopyWith<CampaignListState> get copyWith => _$CampaignListStateCopyWithImpl<CampaignListState>(this as CampaignListState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CampaignListState&&(identical(other.campaignListRes, campaignListRes) || other.campaignListRes == campaignListRes)&&(identical(other.selectedFilter, selectedFilter) || other.selectedFilter == selectedFilter));
}


@override
int get hashCode => Object.hash(runtimeType,campaignListRes,selectedFilter);

@override
String toString() {
  return 'CampaignListState(campaignListRes: $campaignListRes, selectedFilter: $selectedFilter)';
}


}

/// @nodoc
abstract mixin class $CampaignListStateCopyWith<$Res>  {
  factory $CampaignListStateCopyWith(CampaignListState value, $Res Function(CampaignListState) _then) = _$CampaignListStateCopyWithImpl;
@useResult
$Res call({
 Result<CampaignListResponse> campaignListRes, String selectedFilter
});




}
/// @nodoc
class _$CampaignListStateCopyWithImpl<$Res>
    implements $CampaignListStateCopyWith<$Res> {
  _$CampaignListStateCopyWithImpl(this._self, this._then);

  final CampaignListState _self;
  final $Res Function(CampaignListState) _then;

/// Create a copy of CampaignListState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? campaignListRes = null,Object? selectedFilter = null,}) {
  return _then(_self.copyWith(
campaignListRes: null == campaignListRes ? _self.campaignListRes : campaignListRes // ignore: cast_nullable_to_non_nullable
as Result<CampaignListResponse>,selectedFilter: null == selectedFilter ? _self.selectedFilter : selectedFilter // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CampaignListState].
extension CampaignListStatePatterns on CampaignListState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CampaignListState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CampaignListState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CampaignListState value)  $default,){
final _that = this;
switch (_that) {
case _CampaignListState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CampaignListState value)?  $default,){
final _that = this;
switch (_that) {
case _CampaignListState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Result<CampaignListResponse> campaignListRes,  String selectedFilter)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CampaignListState() when $default != null:
return $default(_that.campaignListRes,_that.selectedFilter);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Result<CampaignListResponse> campaignListRes,  String selectedFilter)  $default,) {final _that = this;
switch (_that) {
case _CampaignListState():
return $default(_that.campaignListRes,_that.selectedFilter);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Result<CampaignListResponse> campaignListRes,  String selectedFilter)?  $default,) {final _that = this;
switch (_that) {
case _CampaignListState() when $default != null:
return $default(_that.campaignListRes,_that.selectedFilter);case _:
  return null;

}
}

}

/// @nodoc


class _CampaignListState implements CampaignListState {
   _CampaignListState({required this.campaignListRes, this.selectedFilter = 'All'});
  

@override final  Result<CampaignListResponse> campaignListRes;
@override@JsonKey() final  String selectedFilter;

/// Create a copy of CampaignListState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CampaignListStateCopyWith<_CampaignListState> get copyWith => __$CampaignListStateCopyWithImpl<_CampaignListState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CampaignListState&&(identical(other.campaignListRes, campaignListRes) || other.campaignListRes == campaignListRes)&&(identical(other.selectedFilter, selectedFilter) || other.selectedFilter == selectedFilter));
}


@override
int get hashCode => Object.hash(runtimeType,campaignListRes,selectedFilter);

@override
String toString() {
  return 'CampaignListState(campaignListRes: $campaignListRes, selectedFilter: $selectedFilter)';
}


}

/// @nodoc
abstract mixin class _$CampaignListStateCopyWith<$Res> implements $CampaignListStateCopyWith<$Res> {
  factory _$CampaignListStateCopyWith(_CampaignListState value, $Res Function(_CampaignListState) _then) = __$CampaignListStateCopyWithImpl;
@override @useResult
$Res call({
 Result<CampaignListResponse> campaignListRes, String selectedFilter
});




}
/// @nodoc
class __$CampaignListStateCopyWithImpl<$Res>
    implements _$CampaignListStateCopyWith<$Res> {
  __$CampaignListStateCopyWithImpl(this._self, this._then);

  final _CampaignListState _self;
  final $Res Function(_CampaignListState) _then;

/// Create a copy of CampaignListState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? campaignListRes = null,Object? selectedFilter = null,}) {
  return _then(_CampaignListState(
campaignListRes: null == campaignListRes ? _self.campaignListRes : campaignListRes // ignore: cast_nullable_to_non_nullable
as Result<CampaignListResponse>,selectedFilter: null == selectedFilter ? _self.selectedFilter : selectedFilter // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
