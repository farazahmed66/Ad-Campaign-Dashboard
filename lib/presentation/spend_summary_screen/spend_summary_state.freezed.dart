// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'spend_summary_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SpendSummaryState {

 Result<CampaignSummaryResponse> get summaryRes; int get selectedDays;
/// Create a copy of SpendSummaryState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SpendSummaryStateCopyWith<SpendSummaryState> get copyWith => _$SpendSummaryStateCopyWithImpl<SpendSummaryState>(this as SpendSummaryState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SpendSummaryState&&(identical(other.summaryRes, summaryRes) || other.summaryRes == summaryRes)&&(identical(other.selectedDays, selectedDays) || other.selectedDays == selectedDays));
}


@override
int get hashCode => Object.hash(runtimeType,summaryRes,selectedDays);

@override
String toString() {
  return 'SpendSummaryState(summaryRes: $summaryRes, selectedDays: $selectedDays)';
}


}

/// @nodoc
abstract mixin class $SpendSummaryStateCopyWith<$Res>  {
  factory $SpendSummaryStateCopyWith(SpendSummaryState value, $Res Function(SpendSummaryState) _then) = _$SpendSummaryStateCopyWithImpl;
@useResult
$Res call({
 Result<CampaignSummaryResponse> summaryRes, int selectedDays
});




}
/// @nodoc
class _$SpendSummaryStateCopyWithImpl<$Res>
    implements $SpendSummaryStateCopyWith<$Res> {
  _$SpendSummaryStateCopyWithImpl(this._self, this._then);

  final SpendSummaryState _self;
  final $Res Function(SpendSummaryState) _then;

/// Create a copy of SpendSummaryState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? summaryRes = null,Object? selectedDays = null,}) {
  return _then(_self.copyWith(
summaryRes: null == summaryRes ? _self.summaryRes : summaryRes // ignore: cast_nullable_to_non_nullable
as Result<CampaignSummaryResponse>,selectedDays: null == selectedDays ? _self.selectedDays : selectedDays // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [SpendSummaryState].
extension SpendSummaryStatePatterns on SpendSummaryState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SpendSummaryState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SpendSummaryState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SpendSummaryState value)  $default,){
final _that = this;
switch (_that) {
case _SpendSummaryState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SpendSummaryState value)?  $default,){
final _that = this;
switch (_that) {
case _SpendSummaryState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Result<CampaignSummaryResponse> summaryRes,  int selectedDays)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SpendSummaryState() when $default != null:
return $default(_that.summaryRes,_that.selectedDays);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Result<CampaignSummaryResponse> summaryRes,  int selectedDays)  $default,) {final _that = this;
switch (_that) {
case _SpendSummaryState():
return $default(_that.summaryRes,_that.selectedDays);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Result<CampaignSummaryResponse> summaryRes,  int selectedDays)?  $default,) {final _that = this;
switch (_that) {
case _SpendSummaryState() when $default != null:
return $default(_that.summaryRes,_that.selectedDays);case _:
  return null;

}
}

}

/// @nodoc


class _SpendSummaryState implements SpendSummaryState {
   _SpendSummaryState({required this.summaryRes, this.selectedDays = 7});
  

@override final  Result<CampaignSummaryResponse> summaryRes;
@override@JsonKey() final  int selectedDays;

/// Create a copy of SpendSummaryState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SpendSummaryStateCopyWith<_SpendSummaryState> get copyWith => __$SpendSummaryStateCopyWithImpl<_SpendSummaryState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SpendSummaryState&&(identical(other.summaryRes, summaryRes) || other.summaryRes == summaryRes)&&(identical(other.selectedDays, selectedDays) || other.selectedDays == selectedDays));
}


@override
int get hashCode => Object.hash(runtimeType,summaryRes,selectedDays);

@override
String toString() {
  return 'SpendSummaryState(summaryRes: $summaryRes, selectedDays: $selectedDays)';
}


}

/// @nodoc
abstract mixin class _$SpendSummaryStateCopyWith<$Res> implements $SpendSummaryStateCopyWith<$Res> {
  factory _$SpendSummaryStateCopyWith(_SpendSummaryState value, $Res Function(_SpendSummaryState) _then) = __$SpendSummaryStateCopyWithImpl;
@override @useResult
$Res call({
 Result<CampaignSummaryResponse> summaryRes, int selectedDays
});




}
/// @nodoc
class __$SpendSummaryStateCopyWithImpl<$Res>
    implements _$SpendSummaryStateCopyWith<$Res> {
  __$SpendSummaryStateCopyWithImpl(this._self, this._then);

  final _SpendSummaryState _self;
  final $Res Function(_SpendSummaryState) _then;

/// Create a copy of SpendSummaryState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? summaryRes = null,Object? selectedDays = null,}) {
  return _then(_SpendSummaryState(
summaryRes: null == summaryRes ? _self.summaryRes : summaryRes // ignore: cast_nullable_to_non_nullable
as Result<CampaignSummaryResponse>,selectedDays: null == selectedDays ? _self.selectedDays : selectedDays // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
