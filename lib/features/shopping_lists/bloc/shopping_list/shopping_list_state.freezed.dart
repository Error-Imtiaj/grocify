// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'shopping_list_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ShoppingListState {

 ShoppingListStatus get status; List<ShoppingList> get lists; String? get errorMessage;
/// Create a copy of ShoppingListState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShoppingListStateCopyWith<ShoppingListState> get copyWith => _$ShoppingListStateCopyWithImpl<ShoppingListState>(this as ShoppingListState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShoppingListState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.lists, lists)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,status,const DeepCollectionEquality().hash(lists),errorMessage);

@override
String toString() {
  return 'ShoppingListState(status: $status, lists: $lists, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $ShoppingListStateCopyWith<$Res>  {
  factory $ShoppingListStateCopyWith(ShoppingListState value, $Res Function(ShoppingListState) _then) = _$ShoppingListStateCopyWithImpl;
@useResult
$Res call({
 ShoppingListStatus status, List<ShoppingList> lists, String? errorMessage
});




}
/// @nodoc
class _$ShoppingListStateCopyWithImpl<$Res>
    implements $ShoppingListStateCopyWith<$Res> {
  _$ShoppingListStateCopyWithImpl(this._self, this._then);

  final ShoppingListState _self;
  final $Res Function(ShoppingListState) _then;

/// Create a copy of ShoppingListState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? lists = null,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ShoppingListStatus,lists: null == lists ? _self.lists : lists // ignore: cast_nullable_to_non_nullable
as List<ShoppingList>,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ShoppingListState].
extension ShoppingListStatePatterns on ShoppingListState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShoppingListState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShoppingListState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShoppingListState value)  $default,){
final _that = this;
switch (_that) {
case _ShoppingListState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShoppingListState value)?  $default,){
final _that = this;
switch (_that) {
case _ShoppingListState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ShoppingListStatus status,  List<ShoppingList> lists,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShoppingListState() when $default != null:
return $default(_that.status,_that.lists,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ShoppingListStatus status,  List<ShoppingList> lists,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _ShoppingListState():
return $default(_that.status,_that.lists,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ShoppingListStatus status,  List<ShoppingList> lists,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _ShoppingListState() when $default != null:
return $default(_that.status,_that.lists,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _ShoppingListState implements ShoppingListState {
  const _ShoppingListState({this.status = ShoppingListStatus.initial, final  List<ShoppingList> lists = const [], this.errorMessage}): _lists = lists;
  

@override@JsonKey() final  ShoppingListStatus status;
 final  List<ShoppingList> _lists;
@override@JsonKey() List<ShoppingList> get lists {
  if (_lists is EqualUnmodifiableListView) return _lists;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lists);
}

@override final  String? errorMessage;

/// Create a copy of ShoppingListState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShoppingListStateCopyWith<_ShoppingListState> get copyWith => __$ShoppingListStateCopyWithImpl<_ShoppingListState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShoppingListState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other._lists, _lists)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,status,const DeepCollectionEquality().hash(_lists),errorMessage);

@override
String toString() {
  return 'ShoppingListState(status: $status, lists: $lists, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$ShoppingListStateCopyWith<$Res> implements $ShoppingListStateCopyWith<$Res> {
  factory _$ShoppingListStateCopyWith(_ShoppingListState value, $Res Function(_ShoppingListState) _then) = __$ShoppingListStateCopyWithImpl;
@override @useResult
$Res call({
 ShoppingListStatus status, List<ShoppingList> lists, String? errorMessage
});




}
/// @nodoc
class __$ShoppingListStateCopyWithImpl<$Res>
    implements _$ShoppingListStateCopyWith<$Res> {
  __$ShoppingListStateCopyWithImpl(this._self, this._then);

  final _ShoppingListState _self;
  final $Res Function(_ShoppingListState) _then;

/// Create a copy of ShoppingListState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? lists = null,Object? errorMessage = freezed,}) {
  return _then(_ShoppingListState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ShoppingListStatus,lists: null == lists ? _self._lists : lists // ignore: cast_nullable_to_non_nullable
as List<ShoppingList>,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
