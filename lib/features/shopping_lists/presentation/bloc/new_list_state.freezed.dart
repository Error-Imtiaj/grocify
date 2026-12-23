// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'new_list_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DraftProduct {

 String get name; double get quantity; String get unit; String get category; double get unitPrice;
/// Create a copy of DraftProduct
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DraftProductCopyWith<DraftProduct> get copyWith => _$DraftProductCopyWithImpl<DraftProduct>(this as DraftProduct, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DraftProduct&&(identical(other.name, name) || other.name == name)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.category, category) || other.category == category)&&(identical(other.unitPrice, unitPrice) || other.unitPrice == unitPrice));
}


@override
int get hashCode => Object.hash(runtimeType,name,quantity,unit,category,unitPrice);

@override
String toString() {
  return 'DraftProduct(name: $name, quantity: $quantity, unit: $unit, category: $category, unitPrice: $unitPrice)';
}


}

/// @nodoc
abstract mixin class $DraftProductCopyWith<$Res>  {
  factory $DraftProductCopyWith(DraftProduct value, $Res Function(DraftProduct) _then) = _$DraftProductCopyWithImpl;
@useResult
$Res call({
 String name, double quantity, String unit, String category, double unitPrice
});




}
/// @nodoc
class _$DraftProductCopyWithImpl<$Res>
    implements $DraftProductCopyWith<$Res> {
  _$DraftProductCopyWithImpl(this._self, this._then);

  final DraftProduct _self;
  final $Res Function(DraftProduct) _then;

/// Create a copy of DraftProduct
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? quantity = null,Object? unit = null,Object? category = null,Object? unitPrice = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as double,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,unitPrice: null == unitPrice ? _self.unitPrice : unitPrice // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [DraftProduct].
extension DraftProductPatterns on DraftProduct {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DraftProduct value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DraftProduct() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DraftProduct value)  $default,){
final _that = this;
switch (_that) {
case _DraftProduct():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DraftProduct value)?  $default,){
final _that = this;
switch (_that) {
case _DraftProduct() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  double quantity,  String unit,  String category,  double unitPrice)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DraftProduct() when $default != null:
return $default(_that.name,_that.quantity,_that.unit,_that.category,_that.unitPrice);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  double quantity,  String unit,  String category,  double unitPrice)  $default,) {final _that = this;
switch (_that) {
case _DraftProduct():
return $default(_that.name,_that.quantity,_that.unit,_that.category,_that.unitPrice);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  double quantity,  String unit,  String category,  double unitPrice)?  $default,) {final _that = this;
switch (_that) {
case _DraftProduct() when $default != null:
return $default(_that.name,_that.quantity,_that.unit,_that.category,_that.unitPrice);case _:
  return null;

}
}

}

/// @nodoc


class _DraftProduct extends DraftProduct {
  const _DraftProduct({required this.name, required this.quantity, required this.unit, required this.category, required this.unitPrice}): super._();
  

@override final  String name;
@override final  double quantity;
@override final  String unit;
@override final  String category;
@override final  double unitPrice;

/// Create a copy of DraftProduct
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DraftProductCopyWith<_DraftProduct> get copyWith => __$DraftProductCopyWithImpl<_DraftProduct>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DraftProduct&&(identical(other.name, name) || other.name == name)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.category, category) || other.category == category)&&(identical(other.unitPrice, unitPrice) || other.unitPrice == unitPrice));
}


@override
int get hashCode => Object.hash(runtimeType,name,quantity,unit,category,unitPrice);

@override
String toString() {
  return 'DraftProduct(name: $name, quantity: $quantity, unit: $unit, category: $category, unitPrice: $unitPrice)';
}


}

/// @nodoc
abstract mixin class _$DraftProductCopyWith<$Res> implements $DraftProductCopyWith<$Res> {
  factory _$DraftProductCopyWith(_DraftProduct value, $Res Function(_DraftProduct) _then) = __$DraftProductCopyWithImpl;
@override @useResult
$Res call({
 String name, double quantity, String unit, String category, double unitPrice
});




}
/// @nodoc
class __$DraftProductCopyWithImpl<$Res>
    implements _$DraftProductCopyWith<$Res> {
  __$DraftProductCopyWithImpl(this._self, this._then);

  final _DraftProduct _self;
  final $Res Function(_DraftProduct) _then;

/// Create a copy of DraftProduct
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? quantity = null,Object? unit = null,Object? category = null,Object? unitPrice = null,}) {
  return _then(_DraftProduct(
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
mixin _$NewListState {

 String get listName; List<DraftProduct> get products; String get selectedUnit; String get selectedCategory; NewListSaveStatus get saveStatus; String? get errorMessage; String? get successMessage;
/// Create a copy of NewListState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NewListStateCopyWith<NewListState> get copyWith => _$NewListStateCopyWithImpl<NewListState>(this as NewListState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NewListState&&(identical(other.listName, listName) || other.listName == listName)&&const DeepCollectionEquality().equals(other.products, products)&&(identical(other.selectedUnit, selectedUnit) || other.selectedUnit == selectedUnit)&&(identical(other.selectedCategory, selectedCategory) || other.selectedCategory == selectedCategory)&&(identical(other.saveStatus, saveStatus) || other.saveStatus == saveStatus)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.successMessage, successMessage) || other.successMessage == successMessage));
}


@override
int get hashCode => Object.hash(runtimeType,listName,const DeepCollectionEquality().hash(products),selectedUnit,selectedCategory,saveStatus,errorMessage,successMessage);

@override
String toString() {
  return 'NewListState(listName: $listName, products: $products, selectedUnit: $selectedUnit, selectedCategory: $selectedCategory, saveStatus: $saveStatus, errorMessage: $errorMessage, successMessage: $successMessage)';
}


}

/// @nodoc
abstract mixin class $NewListStateCopyWith<$Res>  {
  factory $NewListStateCopyWith(NewListState value, $Res Function(NewListState) _then) = _$NewListStateCopyWithImpl;
@useResult
$Res call({
 String listName, List<DraftProduct> products, String selectedUnit, String selectedCategory, NewListSaveStatus saveStatus, String? errorMessage, String? successMessage
});




}
/// @nodoc
class _$NewListStateCopyWithImpl<$Res>
    implements $NewListStateCopyWith<$Res> {
  _$NewListStateCopyWithImpl(this._self, this._then);

  final NewListState _self;
  final $Res Function(NewListState) _then;

/// Create a copy of NewListState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? listName = null,Object? products = null,Object? selectedUnit = null,Object? selectedCategory = null,Object? saveStatus = null,Object? errorMessage = freezed,Object? successMessage = freezed,}) {
  return _then(_self.copyWith(
listName: null == listName ? _self.listName : listName // ignore: cast_nullable_to_non_nullable
as String,products: null == products ? _self.products : products // ignore: cast_nullable_to_non_nullable
as List<DraftProduct>,selectedUnit: null == selectedUnit ? _self.selectedUnit : selectedUnit // ignore: cast_nullable_to_non_nullable
as String,selectedCategory: null == selectedCategory ? _self.selectedCategory : selectedCategory // ignore: cast_nullable_to_non_nullable
as String,saveStatus: null == saveStatus ? _self.saveStatus : saveStatus // ignore: cast_nullable_to_non_nullable
as NewListSaveStatus,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,successMessage: freezed == successMessage ? _self.successMessage : successMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [NewListState].
extension NewListStatePatterns on NewListState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NewListState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NewListState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NewListState value)  $default,){
final _that = this;
switch (_that) {
case _NewListState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NewListState value)?  $default,){
final _that = this;
switch (_that) {
case _NewListState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String listName,  List<DraftProduct> products,  String selectedUnit,  String selectedCategory,  NewListSaveStatus saveStatus,  String? errorMessage,  String? successMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NewListState() when $default != null:
return $default(_that.listName,_that.products,_that.selectedUnit,_that.selectedCategory,_that.saveStatus,_that.errorMessage,_that.successMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String listName,  List<DraftProduct> products,  String selectedUnit,  String selectedCategory,  NewListSaveStatus saveStatus,  String? errorMessage,  String? successMessage)  $default,) {final _that = this;
switch (_that) {
case _NewListState():
return $default(_that.listName,_that.products,_that.selectedUnit,_that.selectedCategory,_that.saveStatus,_that.errorMessage,_that.successMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String listName,  List<DraftProduct> products,  String selectedUnit,  String selectedCategory,  NewListSaveStatus saveStatus,  String? errorMessage,  String? successMessage)?  $default,) {final _that = this;
switch (_that) {
case _NewListState() when $default != null:
return $default(_that.listName,_that.products,_that.selectedUnit,_that.selectedCategory,_that.saveStatus,_that.errorMessage,_that.successMessage);case _:
  return null;

}
}

}

/// @nodoc


class _NewListState extends NewListState {
  const _NewListState({this.listName = '', final  List<DraftProduct> products = const [], this.selectedUnit = ProductUnits.defaultUnit, this.selectedCategory = ProductCategories.defaultCategory, this.saveStatus = NewListSaveStatus.initial, this.errorMessage, this.successMessage}): _products = products,super._();
  

@override@JsonKey() final  String listName;
 final  List<DraftProduct> _products;
@override@JsonKey() List<DraftProduct> get products {
  if (_products is EqualUnmodifiableListView) return _products;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_products);
}

@override@JsonKey() final  String selectedUnit;
@override@JsonKey() final  String selectedCategory;
@override@JsonKey() final  NewListSaveStatus saveStatus;
@override final  String? errorMessage;
@override final  String? successMessage;

/// Create a copy of NewListState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NewListStateCopyWith<_NewListState> get copyWith => __$NewListStateCopyWithImpl<_NewListState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NewListState&&(identical(other.listName, listName) || other.listName == listName)&&const DeepCollectionEquality().equals(other._products, _products)&&(identical(other.selectedUnit, selectedUnit) || other.selectedUnit == selectedUnit)&&(identical(other.selectedCategory, selectedCategory) || other.selectedCategory == selectedCategory)&&(identical(other.saveStatus, saveStatus) || other.saveStatus == saveStatus)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.successMessage, successMessage) || other.successMessage == successMessage));
}


@override
int get hashCode => Object.hash(runtimeType,listName,const DeepCollectionEquality().hash(_products),selectedUnit,selectedCategory,saveStatus,errorMessage,successMessage);

@override
String toString() {
  return 'NewListState(listName: $listName, products: $products, selectedUnit: $selectedUnit, selectedCategory: $selectedCategory, saveStatus: $saveStatus, errorMessage: $errorMessage, successMessage: $successMessage)';
}


}

/// @nodoc
abstract mixin class _$NewListStateCopyWith<$Res> implements $NewListStateCopyWith<$Res> {
  factory _$NewListStateCopyWith(_NewListState value, $Res Function(_NewListState) _then) = __$NewListStateCopyWithImpl;
@override @useResult
$Res call({
 String listName, List<DraftProduct> products, String selectedUnit, String selectedCategory, NewListSaveStatus saveStatus, String? errorMessage, String? successMessage
});




}
/// @nodoc
class __$NewListStateCopyWithImpl<$Res>
    implements _$NewListStateCopyWith<$Res> {
  __$NewListStateCopyWithImpl(this._self, this._then);

  final _NewListState _self;
  final $Res Function(_NewListState) _then;

/// Create a copy of NewListState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? listName = null,Object? products = null,Object? selectedUnit = null,Object? selectedCategory = null,Object? saveStatus = null,Object? errorMessage = freezed,Object? successMessage = freezed,}) {
  return _then(_NewListState(
listName: null == listName ? _self.listName : listName // ignore: cast_nullable_to_non_nullable
as String,products: null == products ? _self._products : products // ignore: cast_nullable_to_non_nullable
as List<DraftProduct>,selectedUnit: null == selectedUnit ? _self.selectedUnit : selectedUnit // ignore: cast_nullable_to_non_nullable
as String,selectedCategory: null == selectedCategory ? _self.selectedCategory : selectedCategory // ignore: cast_nullable_to_non_nullable
as String,saveStatus: null == saveStatus ? _self.saveStatus : saveStatus // ignore: cast_nullable_to_non_nullable
as NewListSaveStatus,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,successMessage: freezed == successMessage ? _self.successMessage : successMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
