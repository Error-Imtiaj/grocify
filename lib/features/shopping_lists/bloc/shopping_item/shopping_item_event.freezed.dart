// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'shopping_item_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ShoppingItemEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShoppingItemEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ShoppingItemEvent()';
}


}

/// @nodoc
class $ShoppingItemEventCopyWith<$Res>  {
$ShoppingItemEventCopyWith(ShoppingItemEvent _, $Res Function(ShoppingItemEvent) __);
}


/// Adds pattern-matching-related methods to [ShoppingItemEvent].
extension ShoppingItemEventPatterns on ShoppingItemEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( LoadShoppingItems value)?  load,TResult Function( AddShoppingItemEvent value)?  add,TResult Function( UpdateShoppingItemEvent value)?  update,TResult Function( DeleteShoppingItemEvent value)?  delete,TResult Function( ToggleShoppingItemEvent value)?  togglePurchased,TResult Function( RefreshShoppingTotalsEvent value)?  refreshTotals,required TResult orElse(),}){
final _that = this;
switch (_that) {
case LoadShoppingItems() when load != null:
return load(_that);case AddShoppingItemEvent() when add != null:
return add(_that);case UpdateShoppingItemEvent() when update != null:
return update(_that);case DeleteShoppingItemEvent() when delete != null:
return delete(_that);case ToggleShoppingItemEvent() when togglePurchased != null:
return togglePurchased(_that);case RefreshShoppingTotalsEvent() when refreshTotals != null:
return refreshTotals(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( LoadShoppingItems value)  load,required TResult Function( AddShoppingItemEvent value)  add,required TResult Function( UpdateShoppingItemEvent value)  update,required TResult Function( DeleteShoppingItemEvent value)  delete,required TResult Function( ToggleShoppingItemEvent value)  togglePurchased,required TResult Function( RefreshShoppingTotalsEvent value)  refreshTotals,}){
final _that = this;
switch (_that) {
case LoadShoppingItems():
return load(_that);case AddShoppingItemEvent():
return add(_that);case UpdateShoppingItemEvent():
return update(_that);case DeleteShoppingItemEvent():
return delete(_that);case ToggleShoppingItemEvent():
return togglePurchased(_that);case RefreshShoppingTotalsEvent():
return refreshTotals(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( LoadShoppingItems value)?  load,TResult? Function( AddShoppingItemEvent value)?  add,TResult? Function( UpdateShoppingItemEvent value)?  update,TResult? Function( DeleteShoppingItemEvent value)?  delete,TResult? Function( ToggleShoppingItemEvent value)?  togglePurchased,TResult? Function( RefreshShoppingTotalsEvent value)?  refreshTotals,}){
final _that = this;
switch (_that) {
case LoadShoppingItems() when load != null:
return load(_that);case AddShoppingItemEvent() when add != null:
return add(_that);case UpdateShoppingItemEvent() when update != null:
return update(_that);case DeleteShoppingItemEvent() when delete != null:
return delete(_that);case ToggleShoppingItemEvent() when togglePurchased != null:
return togglePurchased(_that);case RefreshShoppingTotalsEvent() when refreshTotals != null:
return refreshTotals(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String listId)?  load,TResult Function( String listId,  String name,  double quantity,  String? unit,  String? category,  int estimatedPriceMinor)?  add,TResult Function( ShoppingItem item)?  update,TResult Function( String itemId)?  delete,TResult Function( String itemId,  bool isPurchased)?  togglePurchased,TResult Function( String listId)?  refreshTotals,required TResult orElse(),}) {final _that = this;
switch (_that) {
case LoadShoppingItems() when load != null:
return load(_that.listId);case AddShoppingItemEvent() when add != null:
return add(_that.listId,_that.name,_that.quantity,_that.unit,_that.category,_that.estimatedPriceMinor);case UpdateShoppingItemEvent() when update != null:
return update(_that.item);case DeleteShoppingItemEvent() when delete != null:
return delete(_that.itemId);case ToggleShoppingItemEvent() when togglePurchased != null:
return togglePurchased(_that.itemId,_that.isPurchased);case RefreshShoppingTotalsEvent() when refreshTotals != null:
return refreshTotals(_that.listId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String listId)  load,required TResult Function( String listId,  String name,  double quantity,  String? unit,  String? category,  int estimatedPriceMinor)  add,required TResult Function( ShoppingItem item)  update,required TResult Function( String itemId)  delete,required TResult Function( String itemId,  bool isPurchased)  togglePurchased,required TResult Function( String listId)  refreshTotals,}) {final _that = this;
switch (_that) {
case LoadShoppingItems():
return load(_that.listId);case AddShoppingItemEvent():
return add(_that.listId,_that.name,_that.quantity,_that.unit,_that.category,_that.estimatedPriceMinor);case UpdateShoppingItemEvent():
return update(_that.item);case DeleteShoppingItemEvent():
return delete(_that.itemId);case ToggleShoppingItemEvent():
return togglePurchased(_that.itemId,_that.isPurchased);case RefreshShoppingTotalsEvent():
return refreshTotals(_that.listId);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String listId)?  load,TResult? Function( String listId,  String name,  double quantity,  String? unit,  String? category,  int estimatedPriceMinor)?  add,TResult? Function( ShoppingItem item)?  update,TResult? Function( String itemId)?  delete,TResult? Function( String itemId,  bool isPurchased)?  togglePurchased,TResult? Function( String listId)?  refreshTotals,}) {final _that = this;
switch (_that) {
case LoadShoppingItems() when load != null:
return load(_that.listId);case AddShoppingItemEvent() when add != null:
return add(_that.listId,_that.name,_that.quantity,_that.unit,_that.category,_that.estimatedPriceMinor);case UpdateShoppingItemEvent() when update != null:
return update(_that.item);case DeleteShoppingItemEvent() when delete != null:
return delete(_that.itemId);case ToggleShoppingItemEvent() when togglePurchased != null:
return togglePurchased(_that.itemId,_that.isPurchased);case RefreshShoppingTotalsEvent() when refreshTotals != null:
return refreshTotals(_that.listId);case _:
  return null;

}
}

}

/// @nodoc


class LoadShoppingItems implements ShoppingItemEvent {
  const LoadShoppingItems({required this.listId});
  

 final  String listId;

/// Create a copy of ShoppingItemEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoadShoppingItemsCopyWith<LoadShoppingItems> get copyWith => _$LoadShoppingItemsCopyWithImpl<LoadShoppingItems>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadShoppingItems&&(identical(other.listId, listId) || other.listId == listId));
}


@override
int get hashCode => Object.hash(runtimeType,listId);

@override
String toString() {
  return 'ShoppingItemEvent.load(listId: $listId)';
}


}

/// @nodoc
abstract mixin class $LoadShoppingItemsCopyWith<$Res> implements $ShoppingItemEventCopyWith<$Res> {
  factory $LoadShoppingItemsCopyWith(LoadShoppingItems value, $Res Function(LoadShoppingItems) _then) = _$LoadShoppingItemsCopyWithImpl;
@useResult
$Res call({
 String listId
});




}
/// @nodoc
class _$LoadShoppingItemsCopyWithImpl<$Res>
    implements $LoadShoppingItemsCopyWith<$Res> {
  _$LoadShoppingItemsCopyWithImpl(this._self, this._then);

  final LoadShoppingItems _self;
  final $Res Function(LoadShoppingItems) _then;

/// Create a copy of ShoppingItemEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? listId = null,}) {
  return _then(LoadShoppingItems(
listId: null == listId ? _self.listId : listId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class AddShoppingItemEvent implements ShoppingItemEvent {
  const AddShoppingItemEvent({required this.listId, required this.name, this.quantity = 1, this.unit, this.category, this.estimatedPriceMinor = 0});
  

 final  String listId;
 final  String name;
@JsonKey() final  double quantity;
 final  String? unit;
 final  String? category;
@JsonKey() final  int estimatedPriceMinor;

/// Create a copy of ShoppingItemEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddShoppingItemEventCopyWith<AddShoppingItemEvent> get copyWith => _$AddShoppingItemEventCopyWithImpl<AddShoppingItemEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddShoppingItemEvent&&(identical(other.listId, listId) || other.listId == listId)&&(identical(other.name, name) || other.name == name)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.category, category) || other.category == category)&&(identical(other.estimatedPriceMinor, estimatedPriceMinor) || other.estimatedPriceMinor == estimatedPriceMinor));
}


@override
int get hashCode => Object.hash(runtimeType,listId,name,quantity,unit,category,estimatedPriceMinor);

@override
String toString() {
  return 'ShoppingItemEvent.add(listId: $listId, name: $name, quantity: $quantity, unit: $unit, category: $category, estimatedPriceMinor: $estimatedPriceMinor)';
}


}

/// @nodoc
abstract mixin class $AddShoppingItemEventCopyWith<$Res> implements $ShoppingItemEventCopyWith<$Res> {
  factory $AddShoppingItemEventCopyWith(AddShoppingItemEvent value, $Res Function(AddShoppingItemEvent) _then) = _$AddShoppingItemEventCopyWithImpl;
@useResult
$Res call({
 String listId, String name, double quantity, String? unit, String? category, int estimatedPriceMinor
});




}
/// @nodoc
class _$AddShoppingItemEventCopyWithImpl<$Res>
    implements $AddShoppingItemEventCopyWith<$Res> {
  _$AddShoppingItemEventCopyWithImpl(this._self, this._then);

  final AddShoppingItemEvent _self;
  final $Res Function(AddShoppingItemEvent) _then;

/// Create a copy of ShoppingItemEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? listId = null,Object? name = null,Object? quantity = null,Object? unit = freezed,Object? category = freezed,Object? estimatedPriceMinor = null,}) {
  return _then(AddShoppingItemEvent(
listId: null == listId ? _self.listId : listId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as double,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,estimatedPriceMinor: null == estimatedPriceMinor ? _self.estimatedPriceMinor : estimatedPriceMinor // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class UpdateShoppingItemEvent implements ShoppingItemEvent {
  const UpdateShoppingItemEvent({required this.item});
  

 final  ShoppingItem item;

/// Create a copy of ShoppingItemEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateShoppingItemEventCopyWith<UpdateShoppingItemEvent> get copyWith => _$UpdateShoppingItemEventCopyWithImpl<UpdateShoppingItemEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateShoppingItemEvent&&(identical(other.item, item) || other.item == item));
}


@override
int get hashCode => Object.hash(runtimeType,item);

@override
String toString() {
  return 'ShoppingItemEvent.update(item: $item)';
}


}

/// @nodoc
abstract mixin class $UpdateShoppingItemEventCopyWith<$Res> implements $ShoppingItemEventCopyWith<$Res> {
  factory $UpdateShoppingItemEventCopyWith(UpdateShoppingItemEvent value, $Res Function(UpdateShoppingItemEvent) _then) = _$UpdateShoppingItemEventCopyWithImpl;
@useResult
$Res call({
 ShoppingItem item
});


$ShoppingItemCopyWith<$Res> get item;

}
/// @nodoc
class _$UpdateShoppingItemEventCopyWithImpl<$Res>
    implements $UpdateShoppingItemEventCopyWith<$Res> {
  _$UpdateShoppingItemEventCopyWithImpl(this._self, this._then);

  final UpdateShoppingItemEvent _self;
  final $Res Function(UpdateShoppingItemEvent) _then;

/// Create a copy of ShoppingItemEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? item = null,}) {
  return _then(UpdateShoppingItemEvent(
item: null == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as ShoppingItem,
  ));
}

/// Create a copy of ShoppingItemEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ShoppingItemCopyWith<$Res> get item {
  
  return $ShoppingItemCopyWith<$Res>(_self.item, (value) {
    return _then(_self.copyWith(item: value));
  });
}
}

/// @nodoc


class DeleteShoppingItemEvent implements ShoppingItemEvent {
  const DeleteShoppingItemEvent({required this.itemId});
  

 final  String itemId;

/// Create a copy of ShoppingItemEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeleteShoppingItemEventCopyWith<DeleteShoppingItemEvent> get copyWith => _$DeleteShoppingItemEventCopyWithImpl<DeleteShoppingItemEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeleteShoppingItemEvent&&(identical(other.itemId, itemId) || other.itemId == itemId));
}


@override
int get hashCode => Object.hash(runtimeType,itemId);

@override
String toString() {
  return 'ShoppingItemEvent.delete(itemId: $itemId)';
}


}

/// @nodoc
abstract mixin class $DeleteShoppingItemEventCopyWith<$Res> implements $ShoppingItemEventCopyWith<$Res> {
  factory $DeleteShoppingItemEventCopyWith(DeleteShoppingItemEvent value, $Res Function(DeleteShoppingItemEvent) _then) = _$DeleteShoppingItemEventCopyWithImpl;
@useResult
$Res call({
 String itemId
});




}
/// @nodoc
class _$DeleteShoppingItemEventCopyWithImpl<$Res>
    implements $DeleteShoppingItemEventCopyWith<$Res> {
  _$DeleteShoppingItemEventCopyWithImpl(this._self, this._then);

  final DeleteShoppingItemEvent _self;
  final $Res Function(DeleteShoppingItemEvent) _then;

/// Create a copy of ShoppingItemEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? itemId = null,}) {
  return _then(DeleteShoppingItemEvent(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class ToggleShoppingItemEvent implements ShoppingItemEvent {
  const ToggleShoppingItemEvent({required this.itemId, required this.isPurchased});
  

 final  String itemId;
 final  bool isPurchased;

/// Create a copy of ShoppingItemEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ToggleShoppingItemEventCopyWith<ToggleShoppingItemEvent> get copyWith => _$ToggleShoppingItemEventCopyWithImpl<ToggleShoppingItemEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ToggleShoppingItemEvent&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.isPurchased, isPurchased) || other.isPurchased == isPurchased));
}


@override
int get hashCode => Object.hash(runtimeType,itemId,isPurchased);

@override
String toString() {
  return 'ShoppingItemEvent.togglePurchased(itemId: $itemId, isPurchased: $isPurchased)';
}


}

/// @nodoc
abstract mixin class $ToggleShoppingItemEventCopyWith<$Res> implements $ShoppingItemEventCopyWith<$Res> {
  factory $ToggleShoppingItemEventCopyWith(ToggleShoppingItemEvent value, $Res Function(ToggleShoppingItemEvent) _then) = _$ToggleShoppingItemEventCopyWithImpl;
@useResult
$Res call({
 String itemId, bool isPurchased
});




}
/// @nodoc
class _$ToggleShoppingItemEventCopyWithImpl<$Res>
    implements $ToggleShoppingItemEventCopyWith<$Res> {
  _$ToggleShoppingItemEventCopyWithImpl(this._self, this._then);

  final ToggleShoppingItemEvent _self;
  final $Res Function(ToggleShoppingItemEvent) _then;

/// Create a copy of ShoppingItemEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? itemId = null,Object? isPurchased = null,}) {
  return _then(ToggleShoppingItemEvent(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,isPurchased: null == isPurchased ? _self.isPurchased : isPurchased // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class RefreshShoppingTotalsEvent implements ShoppingItemEvent {
  const RefreshShoppingTotalsEvent({required this.listId});
  

 final  String listId;

/// Create a copy of ShoppingItemEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RefreshShoppingTotalsEventCopyWith<RefreshShoppingTotalsEvent> get copyWith => _$RefreshShoppingTotalsEventCopyWithImpl<RefreshShoppingTotalsEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RefreshShoppingTotalsEvent&&(identical(other.listId, listId) || other.listId == listId));
}


@override
int get hashCode => Object.hash(runtimeType,listId);

@override
String toString() {
  return 'ShoppingItemEvent.refreshTotals(listId: $listId)';
}


}

/// @nodoc
abstract mixin class $RefreshShoppingTotalsEventCopyWith<$Res> implements $ShoppingItemEventCopyWith<$Res> {
  factory $RefreshShoppingTotalsEventCopyWith(RefreshShoppingTotalsEvent value, $Res Function(RefreshShoppingTotalsEvent) _then) = _$RefreshShoppingTotalsEventCopyWithImpl;
@useResult
$Res call({
 String listId
});




}
/// @nodoc
class _$RefreshShoppingTotalsEventCopyWithImpl<$Res>
    implements $RefreshShoppingTotalsEventCopyWith<$Res> {
  _$RefreshShoppingTotalsEventCopyWithImpl(this._self, this._then);

  final RefreshShoppingTotalsEvent _self;
  final $Res Function(RefreshShoppingTotalsEvent) _then;

/// Create a copy of ShoppingItemEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? listId = null,}) {
  return _then(RefreshShoppingTotalsEvent(
listId: null == listId ? _self.listId : listId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
