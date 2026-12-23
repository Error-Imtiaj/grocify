// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'shopping_item_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ShoppingItemModel {

 String get id;@JsonKey(name: 'list_id') String get listId; String get name; double get quantity; String? get unit; String? get category;@JsonKey(name: 'estimated_price_minor') int get estimatedPriceMinor;@JsonKey(name: 'actual_price_minor') int? get actualPriceMinor;@JsonKey(name: 'is_purchased') bool get isPurchased;@JsonKey(name: 'sort_order') int get sortOrder;@JsonKey(name: 'created_at') int get createdAt;@JsonKey(name: 'updated_at') int get updatedAt;
/// Create a copy of ShoppingItemModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShoppingItemModelCopyWith<ShoppingItemModel> get copyWith => _$ShoppingItemModelCopyWithImpl<ShoppingItemModel>(this as ShoppingItemModel, _$identity);

  /// Serializes this ShoppingItemModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShoppingItemModel&&(identical(other.id, id) || other.id == id)&&(identical(other.listId, listId) || other.listId == listId)&&(identical(other.name, name) || other.name == name)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.category, category) || other.category == category)&&(identical(other.estimatedPriceMinor, estimatedPriceMinor) || other.estimatedPriceMinor == estimatedPriceMinor)&&(identical(other.actualPriceMinor, actualPriceMinor) || other.actualPriceMinor == actualPriceMinor)&&(identical(other.isPurchased, isPurchased) || other.isPurchased == isPurchased)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,listId,name,quantity,unit,category,estimatedPriceMinor,actualPriceMinor,isPurchased,sortOrder,createdAt,updatedAt);

@override
String toString() {
  return 'ShoppingItemModel(id: $id, listId: $listId, name: $name, quantity: $quantity, unit: $unit, category: $category, estimatedPriceMinor: $estimatedPriceMinor, actualPriceMinor: $actualPriceMinor, isPurchased: $isPurchased, sortOrder: $sortOrder, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $ShoppingItemModelCopyWith<$Res>  {
  factory $ShoppingItemModelCopyWith(ShoppingItemModel value, $Res Function(ShoppingItemModel) _then) = _$ShoppingItemModelCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'list_id') String listId, String name, double quantity, String? unit, String? category,@JsonKey(name: 'estimated_price_minor') int estimatedPriceMinor,@JsonKey(name: 'actual_price_minor') int? actualPriceMinor,@JsonKey(name: 'is_purchased') bool isPurchased,@JsonKey(name: 'sort_order') int sortOrder,@JsonKey(name: 'created_at') int createdAt,@JsonKey(name: 'updated_at') int updatedAt
});




}
/// @nodoc
class _$ShoppingItemModelCopyWithImpl<$Res>
    implements $ShoppingItemModelCopyWith<$Res> {
  _$ShoppingItemModelCopyWithImpl(this._self, this._then);

  final ShoppingItemModel _self;
  final $Res Function(ShoppingItemModel) _then;

/// Create a copy of ShoppingItemModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? listId = null,Object? name = null,Object? quantity = null,Object? unit = freezed,Object? category = freezed,Object? estimatedPriceMinor = null,Object? actualPriceMinor = freezed,Object? isPurchased = null,Object? sortOrder = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,listId: null == listId ? _self.listId : listId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as double,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,estimatedPriceMinor: null == estimatedPriceMinor ? _self.estimatedPriceMinor : estimatedPriceMinor // ignore: cast_nullable_to_non_nullable
as int,actualPriceMinor: freezed == actualPriceMinor ? _self.actualPriceMinor : actualPriceMinor // ignore: cast_nullable_to_non_nullable
as int?,isPurchased: null == isPurchased ? _self.isPurchased : isPurchased // ignore: cast_nullable_to_non_nullable
as bool,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as int,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ShoppingItemModel].
extension ShoppingItemModelPatterns on ShoppingItemModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShoppingItemModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShoppingItemModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShoppingItemModel value)  $default,){
final _that = this;
switch (_that) {
case _ShoppingItemModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShoppingItemModel value)?  $default,){
final _that = this;
switch (_that) {
case _ShoppingItemModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'list_id')  String listId,  String name,  double quantity,  String? unit,  String? category, @JsonKey(name: 'estimated_price_minor')  int estimatedPriceMinor, @JsonKey(name: 'actual_price_minor')  int? actualPriceMinor, @JsonKey(name: 'is_purchased')  bool isPurchased, @JsonKey(name: 'sort_order')  int sortOrder, @JsonKey(name: 'created_at')  int createdAt, @JsonKey(name: 'updated_at')  int updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShoppingItemModel() when $default != null:
return $default(_that.id,_that.listId,_that.name,_that.quantity,_that.unit,_that.category,_that.estimatedPriceMinor,_that.actualPriceMinor,_that.isPurchased,_that.sortOrder,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'list_id')  String listId,  String name,  double quantity,  String? unit,  String? category, @JsonKey(name: 'estimated_price_minor')  int estimatedPriceMinor, @JsonKey(name: 'actual_price_minor')  int? actualPriceMinor, @JsonKey(name: 'is_purchased')  bool isPurchased, @JsonKey(name: 'sort_order')  int sortOrder, @JsonKey(name: 'created_at')  int createdAt, @JsonKey(name: 'updated_at')  int updatedAt)  $default,) {final _that = this;
switch (_that) {
case _ShoppingItemModel():
return $default(_that.id,_that.listId,_that.name,_that.quantity,_that.unit,_that.category,_that.estimatedPriceMinor,_that.actualPriceMinor,_that.isPurchased,_that.sortOrder,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'list_id')  String listId,  String name,  double quantity,  String? unit,  String? category, @JsonKey(name: 'estimated_price_minor')  int estimatedPriceMinor, @JsonKey(name: 'actual_price_minor')  int? actualPriceMinor, @JsonKey(name: 'is_purchased')  bool isPurchased, @JsonKey(name: 'sort_order')  int sortOrder, @JsonKey(name: 'created_at')  int createdAt, @JsonKey(name: 'updated_at')  int updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _ShoppingItemModel() when $default != null:
return $default(_that.id,_that.listId,_that.name,_that.quantity,_that.unit,_that.category,_that.estimatedPriceMinor,_that.actualPriceMinor,_that.isPurchased,_that.sortOrder,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ShoppingItemModel extends ShoppingItemModel {
  const _ShoppingItemModel({required this.id, @JsonKey(name: 'list_id') required this.listId, required this.name, this.quantity = 1.0, this.unit, this.category, @JsonKey(name: 'estimated_price_minor') this.estimatedPriceMinor = 0, @JsonKey(name: 'actual_price_minor') this.actualPriceMinor, @JsonKey(name: 'is_purchased') this.isPurchased = false, @JsonKey(name: 'sort_order') this.sortOrder = 0, @JsonKey(name: 'created_at') required this.createdAt, @JsonKey(name: 'updated_at') required this.updatedAt}): super._();
  factory _ShoppingItemModel.fromJson(Map<String, dynamic> json) => _$ShoppingItemModelFromJson(json);

@override final  String id;
@override@JsonKey(name: 'list_id') final  String listId;
@override final  String name;
@override@JsonKey() final  double quantity;
@override final  String? unit;
@override final  String? category;
@override@JsonKey(name: 'estimated_price_minor') final  int estimatedPriceMinor;
@override@JsonKey(name: 'actual_price_minor') final  int? actualPriceMinor;
@override@JsonKey(name: 'is_purchased') final  bool isPurchased;
@override@JsonKey(name: 'sort_order') final  int sortOrder;
@override@JsonKey(name: 'created_at') final  int createdAt;
@override@JsonKey(name: 'updated_at') final  int updatedAt;

/// Create a copy of ShoppingItemModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShoppingItemModelCopyWith<_ShoppingItemModel> get copyWith => __$ShoppingItemModelCopyWithImpl<_ShoppingItemModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ShoppingItemModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShoppingItemModel&&(identical(other.id, id) || other.id == id)&&(identical(other.listId, listId) || other.listId == listId)&&(identical(other.name, name) || other.name == name)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.category, category) || other.category == category)&&(identical(other.estimatedPriceMinor, estimatedPriceMinor) || other.estimatedPriceMinor == estimatedPriceMinor)&&(identical(other.actualPriceMinor, actualPriceMinor) || other.actualPriceMinor == actualPriceMinor)&&(identical(other.isPurchased, isPurchased) || other.isPurchased == isPurchased)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,listId,name,quantity,unit,category,estimatedPriceMinor,actualPriceMinor,isPurchased,sortOrder,createdAt,updatedAt);

@override
String toString() {
  return 'ShoppingItemModel(id: $id, listId: $listId, name: $name, quantity: $quantity, unit: $unit, category: $category, estimatedPriceMinor: $estimatedPriceMinor, actualPriceMinor: $actualPriceMinor, isPurchased: $isPurchased, sortOrder: $sortOrder, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$ShoppingItemModelCopyWith<$Res> implements $ShoppingItemModelCopyWith<$Res> {
  factory _$ShoppingItemModelCopyWith(_ShoppingItemModel value, $Res Function(_ShoppingItemModel) _then) = __$ShoppingItemModelCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'list_id') String listId, String name, double quantity, String? unit, String? category,@JsonKey(name: 'estimated_price_minor') int estimatedPriceMinor,@JsonKey(name: 'actual_price_minor') int? actualPriceMinor,@JsonKey(name: 'is_purchased') bool isPurchased,@JsonKey(name: 'sort_order') int sortOrder,@JsonKey(name: 'created_at') int createdAt,@JsonKey(name: 'updated_at') int updatedAt
});




}
/// @nodoc
class __$ShoppingItemModelCopyWithImpl<$Res>
    implements _$ShoppingItemModelCopyWith<$Res> {
  __$ShoppingItemModelCopyWithImpl(this._self, this._then);

  final _ShoppingItemModel _self;
  final $Res Function(_ShoppingItemModel) _then;

/// Create a copy of ShoppingItemModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? listId = null,Object? name = null,Object? quantity = null,Object? unit = freezed,Object? category = freezed,Object? estimatedPriceMinor = null,Object? actualPriceMinor = freezed,Object? isPurchased = null,Object? sortOrder = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_ShoppingItemModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,listId: null == listId ? _self.listId : listId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as double,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,estimatedPriceMinor: null == estimatedPriceMinor ? _self.estimatedPriceMinor : estimatedPriceMinor // ignore: cast_nullable_to_non_nullable
as int,actualPriceMinor: freezed == actualPriceMinor ? _self.actualPriceMinor : actualPriceMinor // ignore: cast_nullable_to_non_nullable
as int?,isPurchased: null == isPurchased ? _self.isPurchased : isPurchased // ignore: cast_nullable_to_non_nullable
as bool,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as int,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
