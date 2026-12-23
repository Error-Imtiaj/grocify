// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'shopping_item_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ShoppingItemState {

 ShoppingItemStatus get status; List<ShoppingItem> get items; ShoppingTotals? get totals; String? get errorMessage;
/// Create a copy of ShoppingItemState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShoppingItemStateCopyWith<ShoppingItemState> get copyWith => _$ShoppingItemStateCopyWithImpl<ShoppingItemState>(this as ShoppingItemState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShoppingItemState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.items, items)&&(identical(other.totals, totals) || other.totals == totals)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,status,const DeepCollectionEquality().hash(items),totals,errorMessage);

@override
String toString() {
  return 'ShoppingItemState(status: $status, items: $items, totals: $totals, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $ShoppingItemStateCopyWith<$Res>  {
  factory $ShoppingItemStateCopyWith(ShoppingItemState value, $Res Function(ShoppingItemState) _then) = _$ShoppingItemStateCopyWithImpl;
@useResult
$Res call({
 ShoppingItemStatus status, List<ShoppingItem> items, ShoppingTotals? totals, String? errorMessage
});




}
/// @nodoc
class _$ShoppingItemStateCopyWithImpl<$Res>
    implements $ShoppingItemStateCopyWith<$Res> {
  _$ShoppingItemStateCopyWithImpl(this._self, this._then);

  final ShoppingItemState _self;
  final $Res Function(ShoppingItemState) _then;

/// Create a copy of ShoppingItemState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? items = null,Object? totals = freezed,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ShoppingItemStatus,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<ShoppingItem>,totals: freezed == totals ? _self.totals : totals // ignore: cast_nullable_to_non_nullable
as ShoppingTotals?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ShoppingItemState].
extension ShoppingItemStatePatterns on ShoppingItemState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShoppingItemState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShoppingItemState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShoppingItemState value)  $default,){
final _that = this;
switch (_that) {
case _ShoppingItemState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShoppingItemState value)?  $default,){
final _that = this;
switch (_that) {
case _ShoppingItemState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ShoppingItemStatus status,  List<ShoppingItem> items,  ShoppingTotals? totals,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShoppingItemState() when $default != null:
return $default(_that.status,_that.items,_that.totals,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ShoppingItemStatus status,  List<ShoppingItem> items,  ShoppingTotals? totals,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _ShoppingItemState():
return $default(_that.status,_that.items,_that.totals,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ShoppingItemStatus status,  List<ShoppingItem> items,  ShoppingTotals? totals,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _ShoppingItemState() when $default != null:
return $default(_that.status,_that.items,_that.totals,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _ShoppingItemState implements ShoppingItemState {
  const _ShoppingItemState({this.status = ShoppingItemStatus.initial, final  List<ShoppingItem> items = const [], this.totals, this.errorMessage}): _items = items;
  

@override@JsonKey() final  ShoppingItemStatus status;
 final  List<ShoppingItem> _items;
@override@JsonKey() List<ShoppingItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  ShoppingTotals? totals;
@override final  String? errorMessage;

/// Create a copy of ShoppingItemState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShoppingItemStateCopyWith<_ShoppingItemState> get copyWith => __$ShoppingItemStateCopyWithImpl<_ShoppingItemState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShoppingItemState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other._items, _items)&&(identical(other.totals, totals) || other.totals == totals)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,status,const DeepCollectionEquality().hash(_items),totals,errorMessage);

@override
String toString() {
  return 'ShoppingItemState(status: $status, items: $items, totals: $totals, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$ShoppingItemStateCopyWith<$Res> implements $ShoppingItemStateCopyWith<$Res> {
  factory _$ShoppingItemStateCopyWith(_ShoppingItemState value, $Res Function(_ShoppingItemState) _then) = __$ShoppingItemStateCopyWithImpl;
@override @useResult
$Res call({
 ShoppingItemStatus status, List<ShoppingItem> items, ShoppingTotals? totals, String? errorMessage
});




}
/// @nodoc
class __$ShoppingItemStateCopyWithImpl<$Res>
    implements _$ShoppingItemStateCopyWith<$Res> {
  __$ShoppingItemStateCopyWithImpl(this._self, this._then);

  final _ShoppingItemState _self;
  final $Res Function(_ShoppingItemState) _then;

/// Create a copy of ShoppingItemState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? items = null,Object? totals = freezed,Object? errorMessage = freezed,}) {
  return _then(_ShoppingItemState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ShoppingItemStatus,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<ShoppingItem>,totals: freezed == totals ? _self.totals : totals // ignore: cast_nullable_to_non_nullable
as ShoppingTotals?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
