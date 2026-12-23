// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'new_list_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NewListEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NewListEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NewListEvent()';
}


}

/// @nodoc
class $NewListEventCopyWith<$Res>  {
$NewListEventCopyWith(NewListEvent _, $Res Function(NewListEvent) __);
}


/// Adds pattern-matching-related methods to [NewListEvent].
extension NewListEventPatterns on NewListEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AddDraftProduct value)?  addProduct,TResult Function( UpdateDraftProduct value)?  updateProduct,TResult Function( DeleteDraftProduct value)?  deleteProduct,TResult Function( UpdateDraftListName value)?  updateListName,TResult Function( UpdateFormUnit value)?  updateFormUnit,TResult Function( UpdateFormCategory value)?  updateFormCategory,TResult Function( SaveDraftShoppingList value)?  saveList,TResult Function( ResetNewList value)?  reset,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AddDraftProduct() when addProduct != null:
return addProduct(_that);case UpdateDraftProduct() when updateProduct != null:
return updateProduct(_that);case DeleteDraftProduct() when deleteProduct != null:
return deleteProduct(_that);case UpdateDraftListName() when updateListName != null:
return updateListName(_that);case UpdateFormUnit() when updateFormUnit != null:
return updateFormUnit(_that);case UpdateFormCategory() when updateFormCategory != null:
return updateFormCategory(_that);case SaveDraftShoppingList() when saveList != null:
return saveList(_that);case ResetNewList() when reset != null:
return reset(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AddDraftProduct value)  addProduct,required TResult Function( UpdateDraftProduct value)  updateProduct,required TResult Function( DeleteDraftProduct value)  deleteProduct,required TResult Function( UpdateDraftListName value)  updateListName,required TResult Function( UpdateFormUnit value)  updateFormUnit,required TResult Function( UpdateFormCategory value)  updateFormCategory,required TResult Function( SaveDraftShoppingList value)  saveList,required TResult Function( ResetNewList value)  reset,}){
final _that = this;
switch (_that) {
case AddDraftProduct():
return addProduct(_that);case UpdateDraftProduct():
return updateProduct(_that);case DeleteDraftProduct():
return deleteProduct(_that);case UpdateDraftListName():
return updateListName(_that);case UpdateFormUnit():
return updateFormUnit(_that);case UpdateFormCategory():
return updateFormCategory(_that);case SaveDraftShoppingList():
return saveList(_that);case ResetNewList():
return reset(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AddDraftProduct value)?  addProduct,TResult? Function( UpdateDraftProduct value)?  updateProduct,TResult? Function( DeleteDraftProduct value)?  deleteProduct,TResult? Function( UpdateDraftListName value)?  updateListName,TResult? Function( UpdateFormUnit value)?  updateFormUnit,TResult? Function( UpdateFormCategory value)?  updateFormCategory,TResult? Function( SaveDraftShoppingList value)?  saveList,TResult? Function( ResetNewList value)?  reset,}){
final _that = this;
switch (_that) {
case AddDraftProduct() when addProduct != null:
return addProduct(_that);case UpdateDraftProduct() when updateProduct != null:
return updateProduct(_that);case DeleteDraftProduct() when deleteProduct != null:
return deleteProduct(_that);case UpdateDraftListName() when updateListName != null:
return updateListName(_that);case UpdateFormUnit() when updateFormUnit != null:
return updateFormUnit(_that);case UpdateFormCategory() when updateFormCategory != null:
return updateFormCategory(_that);case SaveDraftShoppingList() when saveList != null:
return saveList(_that);case ResetNewList() when reset != null:
return reset(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String name,  double quantity,  String unit,  String category,  double unitPrice)?  addProduct,TResult Function( int index,  String name,  double quantity,  String unit,  String category,  double unitPrice)?  updateProduct,TResult Function( int index)?  deleteProduct,TResult Function( String name)?  updateListName,TResult Function( String unit)?  updateFormUnit,TResult Function( String category)?  updateFormCategory,TResult Function( String currencyCode,  int decimalDigits)?  saveList,TResult Function()?  reset,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AddDraftProduct() when addProduct != null:
return addProduct(_that.name,_that.quantity,_that.unit,_that.category,_that.unitPrice);case UpdateDraftProduct() when updateProduct != null:
return updateProduct(_that.index,_that.name,_that.quantity,_that.unit,_that.category,_that.unitPrice);case DeleteDraftProduct() when deleteProduct != null:
return deleteProduct(_that.index);case UpdateDraftListName() when updateListName != null:
return updateListName(_that.name);case UpdateFormUnit() when updateFormUnit != null:
return updateFormUnit(_that.unit);case UpdateFormCategory() when updateFormCategory != null:
return updateFormCategory(_that.category);case SaveDraftShoppingList() when saveList != null:
return saveList(_that.currencyCode,_that.decimalDigits);case ResetNewList() when reset != null:
return reset();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String name,  double quantity,  String unit,  String category,  double unitPrice)  addProduct,required TResult Function( int index,  String name,  double quantity,  String unit,  String category,  double unitPrice)  updateProduct,required TResult Function( int index)  deleteProduct,required TResult Function( String name)  updateListName,required TResult Function( String unit)  updateFormUnit,required TResult Function( String category)  updateFormCategory,required TResult Function( String currencyCode,  int decimalDigits)  saveList,required TResult Function()  reset,}) {final _that = this;
switch (_that) {
case AddDraftProduct():
return addProduct(_that.name,_that.quantity,_that.unit,_that.category,_that.unitPrice);case UpdateDraftProduct():
return updateProduct(_that.index,_that.name,_that.quantity,_that.unit,_that.category,_that.unitPrice);case DeleteDraftProduct():
return deleteProduct(_that.index);case UpdateDraftListName():
return updateListName(_that.name);case UpdateFormUnit():
return updateFormUnit(_that.unit);case UpdateFormCategory():
return updateFormCategory(_that.category);case SaveDraftShoppingList():
return saveList(_that.currencyCode,_that.decimalDigits);case ResetNewList():
return reset();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String name,  double quantity,  String unit,  String category,  double unitPrice)?  addProduct,TResult? Function( int index,  String name,  double quantity,  String unit,  String category,  double unitPrice)?  updateProduct,TResult? Function( int index)?  deleteProduct,TResult? Function( String name)?  updateListName,TResult? Function( String unit)?  updateFormUnit,TResult? Function( String category)?  updateFormCategory,TResult? Function( String currencyCode,  int decimalDigits)?  saveList,TResult? Function()?  reset,}) {final _that = this;
switch (_that) {
case AddDraftProduct() when addProduct != null:
return addProduct(_that.name,_that.quantity,_that.unit,_that.category,_that.unitPrice);case UpdateDraftProduct() when updateProduct != null:
return updateProduct(_that.index,_that.name,_that.quantity,_that.unit,_that.category,_that.unitPrice);case DeleteDraftProduct() when deleteProduct != null:
return deleteProduct(_that.index);case UpdateDraftListName() when updateListName != null:
return updateListName(_that.name);case UpdateFormUnit() when updateFormUnit != null:
return updateFormUnit(_that.unit);case UpdateFormCategory() when updateFormCategory != null:
return updateFormCategory(_that.category);case SaveDraftShoppingList() when saveList != null:
return saveList(_that.currencyCode,_that.decimalDigits);case ResetNewList() when reset != null:
return reset();case _:
  return null;

}
}

}

/// @nodoc


class AddDraftProduct implements NewListEvent {
  const AddDraftProduct({required this.name, required this.quantity, required this.unit, required this.category, required this.unitPrice});
  

 final  String name;
 final  double quantity;
 final  String unit;
 final  String category;
 final  double unitPrice;

/// Create a copy of NewListEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddDraftProductCopyWith<AddDraftProduct> get copyWith => _$AddDraftProductCopyWithImpl<AddDraftProduct>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddDraftProduct&&(identical(other.name, name) || other.name == name)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.category, category) || other.category == category)&&(identical(other.unitPrice, unitPrice) || other.unitPrice == unitPrice));
}


@override
int get hashCode => Object.hash(runtimeType,name,quantity,unit,category,unitPrice);

@override
String toString() {
  return 'NewListEvent.addProduct(name: $name, quantity: $quantity, unit: $unit, category: $category, unitPrice: $unitPrice)';
}


}

/// @nodoc
abstract mixin class $AddDraftProductCopyWith<$Res> implements $NewListEventCopyWith<$Res> {
  factory $AddDraftProductCopyWith(AddDraftProduct value, $Res Function(AddDraftProduct) _then) = _$AddDraftProductCopyWithImpl;
@useResult
$Res call({
 String name, double quantity, String unit, String category, double unitPrice
});




}
/// @nodoc
class _$AddDraftProductCopyWithImpl<$Res>
    implements $AddDraftProductCopyWith<$Res> {
  _$AddDraftProductCopyWithImpl(this._self, this._then);

  final AddDraftProduct _self;
  final $Res Function(AddDraftProduct) _then;

/// Create a copy of NewListEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? name = null,Object? quantity = null,Object? unit = null,Object? category = null,Object? unitPrice = null,}) {
  return _then(AddDraftProduct(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as double,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,unitPrice: null == unitPrice ? _self.unitPrice : unitPrice // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc


class UpdateDraftProduct implements NewListEvent {
  const UpdateDraftProduct({required this.index, required this.name, required this.quantity, required this.unit, required this.category, required this.unitPrice});
  

 final  int index;
 final  String name;
 final  double quantity;
 final  String unit;
 final  String category;
 final  double unitPrice;

/// Create a copy of NewListEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateDraftProductCopyWith<UpdateDraftProduct> get copyWith => _$UpdateDraftProductCopyWithImpl<UpdateDraftProduct>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateDraftProduct&&(identical(other.index, index) || other.index == index)&&(identical(other.name, name) || other.name == name)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.category, category) || other.category == category)&&(identical(other.unitPrice, unitPrice) || other.unitPrice == unitPrice));
}


@override
int get hashCode => Object.hash(runtimeType,index,name,quantity,unit,category,unitPrice);

@override
String toString() {
  return 'NewListEvent.updateProduct(index: $index, name: $name, quantity: $quantity, unit: $unit, category: $category, unitPrice: $unitPrice)';
}


}

/// @nodoc
abstract mixin class $UpdateDraftProductCopyWith<$Res> implements $NewListEventCopyWith<$Res> {
  factory $UpdateDraftProductCopyWith(UpdateDraftProduct value, $Res Function(UpdateDraftProduct) _then) = _$UpdateDraftProductCopyWithImpl;
@useResult
$Res call({
 int index, String name, double quantity, String unit, String category, double unitPrice
});




}
/// @nodoc
class _$UpdateDraftProductCopyWithImpl<$Res>
    implements $UpdateDraftProductCopyWith<$Res> {
  _$UpdateDraftProductCopyWithImpl(this._self, this._then);

  final UpdateDraftProduct _self;
  final $Res Function(UpdateDraftProduct) _then;

/// Create a copy of NewListEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? index = null,Object? name = null,Object? quantity = null,Object? unit = null,Object? category = null,Object? unitPrice = null,}) {
  return _then(UpdateDraftProduct(
index: null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as double,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,unitPrice: null == unitPrice ? _self.unitPrice : unitPrice // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc


class DeleteDraftProduct implements NewListEvent {
  const DeleteDraftProduct({required this.index});
  

 final  int index;

/// Create a copy of NewListEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeleteDraftProductCopyWith<DeleteDraftProduct> get copyWith => _$DeleteDraftProductCopyWithImpl<DeleteDraftProduct>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeleteDraftProduct&&(identical(other.index, index) || other.index == index));
}


@override
int get hashCode => Object.hash(runtimeType,index);

@override
String toString() {
  return 'NewListEvent.deleteProduct(index: $index)';
}


}

/// @nodoc
abstract mixin class $DeleteDraftProductCopyWith<$Res> implements $NewListEventCopyWith<$Res> {
  factory $DeleteDraftProductCopyWith(DeleteDraftProduct value, $Res Function(DeleteDraftProduct) _then) = _$DeleteDraftProductCopyWithImpl;
@useResult
$Res call({
 int index
});




}
/// @nodoc
class _$DeleteDraftProductCopyWithImpl<$Res>
    implements $DeleteDraftProductCopyWith<$Res> {
  _$DeleteDraftProductCopyWithImpl(this._self, this._then);

  final DeleteDraftProduct _self;
  final $Res Function(DeleteDraftProduct) _then;

/// Create a copy of NewListEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? index = null,}) {
  return _then(DeleteDraftProduct(
index: null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class UpdateDraftListName implements NewListEvent {
  const UpdateDraftListName({required this.name});
  

 final  String name;

/// Create a copy of NewListEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateDraftListNameCopyWith<UpdateDraftListName> get copyWith => _$UpdateDraftListNameCopyWithImpl<UpdateDraftListName>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateDraftListName&&(identical(other.name, name) || other.name == name));
}


@override
int get hashCode => Object.hash(runtimeType,name);

@override
String toString() {
  return 'NewListEvent.updateListName(name: $name)';
}


}

/// @nodoc
abstract mixin class $UpdateDraftListNameCopyWith<$Res> implements $NewListEventCopyWith<$Res> {
  factory $UpdateDraftListNameCopyWith(UpdateDraftListName value, $Res Function(UpdateDraftListName) _then) = _$UpdateDraftListNameCopyWithImpl;
@useResult
$Res call({
 String name
});




}
/// @nodoc
class _$UpdateDraftListNameCopyWithImpl<$Res>
    implements $UpdateDraftListNameCopyWith<$Res> {
  _$UpdateDraftListNameCopyWithImpl(this._self, this._then);

  final UpdateDraftListName _self;
  final $Res Function(UpdateDraftListName) _then;

/// Create a copy of NewListEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? name = null,}) {
  return _then(UpdateDraftListName(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class UpdateFormUnit implements NewListEvent {
  const UpdateFormUnit({required this.unit});
  

 final  String unit;

/// Create a copy of NewListEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateFormUnitCopyWith<UpdateFormUnit> get copyWith => _$UpdateFormUnitCopyWithImpl<UpdateFormUnit>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateFormUnit&&(identical(other.unit, unit) || other.unit == unit));
}


@override
int get hashCode => Object.hash(runtimeType,unit);

@override
String toString() {
  return 'NewListEvent.updateFormUnit(unit: $unit)';
}


}

/// @nodoc
abstract mixin class $UpdateFormUnitCopyWith<$Res> implements $NewListEventCopyWith<$Res> {
  factory $UpdateFormUnitCopyWith(UpdateFormUnit value, $Res Function(UpdateFormUnit) _then) = _$UpdateFormUnitCopyWithImpl;
@useResult
$Res call({
 String unit
});




}
/// @nodoc
class _$UpdateFormUnitCopyWithImpl<$Res>
    implements $UpdateFormUnitCopyWith<$Res> {
  _$UpdateFormUnitCopyWithImpl(this._self, this._then);

  final UpdateFormUnit _self;
  final $Res Function(UpdateFormUnit) _then;

/// Create a copy of NewListEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? unit = null,}) {
  return _then(UpdateFormUnit(
unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class UpdateFormCategory implements NewListEvent {
  const UpdateFormCategory({required this.category});
  

 final  String category;

/// Create a copy of NewListEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateFormCategoryCopyWith<UpdateFormCategory> get copyWith => _$UpdateFormCategoryCopyWithImpl<UpdateFormCategory>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateFormCategory&&(identical(other.category, category) || other.category == category));
}


@override
int get hashCode => Object.hash(runtimeType,category);

@override
String toString() {
  return 'NewListEvent.updateFormCategory(category: $category)';
}


}

/// @nodoc
abstract mixin class $UpdateFormCategoryCopyWith<$Res> implements $NewListEventCopyWith<$Res> {
  factory $UpdateFormCategoryCopyWith(UpdateFormCategory value, $Res Function(UpdateFormCategory) _then) = _$UpdateFormCategoryCopyWithImpl;
@useResult
$Res call({
 String category
});




}
/// @nodoc
class _$UpdateFormCategoryCopyWithImpl<$Res>
    implements $UpdateFormCategoryCopyWith<$Res> {
  _$UpdateFormCategoryCopyWithImpl(this._self, this._then);

  final UpdateFormCategory _self;
  final $Res Function(UpdateFormCategory) _then;

/// Create a copy of NewListEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? category = null,}) {
  return _then(UpdateFormCategory(
category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class SaveDraftShoppingList implements NewListEvent {
  const SaveDraftShoppingList({required this.currencyCode, required this.decimalDigits});
  

 final  String currencyCode;
 final  int decimalDigits;

/// Create a copy of NewListEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SaveDraftShoppingListCopyWith<SaveDraftShoppingList> get copyWith => _$SaveDraftShoppingListCopyWithImpl<SaveDraftShoppingList>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SaveDraftShoppingList&&(identical(other.currencyCode, currencyCode) || other.currencyCode == currencyCode)&&(identical(other.decimalDigits, decimalDigits) || other.decimalDigits == decimalDigits));
}


@override
int get hashCode => Object.hash(runtimeType,currencyCode,decimalDigits);

@override
String toString() {
  return 'NewListEvent.saveList(currencyCode: $currencyCode, decimalDigits: $decimalDigits)';
}


}

/// @nodoc
abstract mixin class $SaveDraftShoppingListCopyWith<$Res> implements $NewListEventCopyWith<$Res> {
  factory $SaveDraftShoppingListCopyWith(SaveDraftShoppingList value, $Res Function(SaveDraftShoppingList) _then) = _$SaveDraftShoppingListCopyWithImpl;
@useResult
$Res call({
 String currencyCode, int decimalDigits
});




}
/// @nodoc
class _$SaveDraftShoppingListCopyWithImpl<$Res>
    implements $SaveDraftShoppingListCopyWith<$Res> {
  _$SaveDraftShoppingListCopyWithImpl(this._self, this._then);

  final SaveDraftShoppingList _self;
  final $Res Function(SaveDraftShoppingList) _then;

/// Create a copy of NewListEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? currencyCode = null,Object? decimalDigits = null,}) {
  return _then(SaveDraftShoppingList(
currencyCode: null == currencyCode ? _self.currencyCode : currencyCode // ignore: cast_nullable_to_non_nullable
as String,decimalDigits: null == decimalDigits ? _self.decimalDigits : decimalDigits // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class ResetNewList implements NewListEvent {
  const ResetNewList();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ResetNewList);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NewListEvent.reset()';
}


}




// dart format on
