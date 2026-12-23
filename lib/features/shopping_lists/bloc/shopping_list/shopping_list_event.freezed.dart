// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'shopping_list_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ShoppingListEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShoppingListEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ShoppingListEvent()';
}


}

/// @nodoc
class $ShoppingListEventCopyWith<$Res>  {
$ShoppingListEventCopyWith(ShoppingListEvent _, $Res Function(ShoppingListEvent) __);
}


/// Adds pattern-matching-related methods to [ShoppingListEvent].
extension ShoppingListEventPatterns on ShoppingListEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( LoadAllShoppingLists value)?  loadAll,TResult Function( LoadActiveShoppingLists value)?  loadActive,TResult Function( LoadCompletedShoppingLists value)?  loadCompleted,TResult Function( CreateShoppingListEvent value)?  create,TResult Function( UpdateShoppingListEvent value)?  update,TResult Function( DeleteShoppingListEvent value)?  delete,TResult Function( SearchShoppingListsEvent value)?  search,required TResult orElse(),}){
final _that = this;
switch (_that) {
case LoadAllShoppingLists() when loadAll != null:
return loadAll(_that);case LoadActiveShoppingLists() when loadActive != null:
return loadActive(_that);case LoadCompletedShoppingLists() when loadCompleted != null:
return loadCompleted(_that);case CreateShoppingListEvent() when create != null:
return create(_that);case UpdateShoppingListEvent() when update != null:
return update(_that);case DeleteShoppingListEvent() when delete != null:
return delete(_that);case SearchShoppingListsEvent() when search != null:
return search(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( LoadAllShoppingLists value)  loadAll,required TResult Function( LoadActiveShoppingLists value)  loadActive,required TResult Function( LoadCompletedShoppingLists value)  loadCompleted,required TResult Function( CreateShoppingListEvent value)  create,required TResult Function( UpdateShoppingListEvent value)  update,required TResult Function( DeleteShoppingListEvent value)  delete,required TResult Function( SearchShoppingListsEvent value)  search,}){
final _that = this;
switch (_that) {
case LoadAllShoppingLists():
return loadAll(_that);case LoadActiveShoppingLists():
return loadActive(_that);case LoadCompletedShoppingLists():
return loadCompleted(_that);case CreateShoppingListEvent():
return create(_that);case UpdateShoppingListEvent():
return update(_that);case DeleteShoppingListEvent():
return delete(_that);case SearchShoppingListsEvent():
return search(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( LoadAllShoppingLists value)?  loadAll,TResult? Function( LoadActiveShoppingLists value)?  loadActive,TResult? Function( LoadCompletedShoppingLists value)?  loadCompleted,TResult? Function( CreateShoppingListEvent value)?  create,TResult? Function( UpdateShoppingListEvent value)?  update,TResult? Function( DeleteShoppingListEvent value)?  delete,TResult? Function( SearchShoppingListsEvent value)?  search,}){
final _that = this;
switch (_that) {
case LoadAllShoppingLists() when loadAll != null:
return loadAll(_that);case LoadActiveShoppingLists() when loadActive != null:
return loadActive(_that);case LoadCompletedShoppingLists() when loadCompleted != null:
return loadCompleted(_that);case CreateShoppingListEvent() when create != null:
return create(_that);case UpdateShoppingListEvent() when update != null:
return update(_that);case DeleteShoppingListEvent() when delete != null:
return delete(_that);case SearchShoppingListsEvent() when search != null:
return search(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loadAll,TResult Function()?  loadActive,TResult Function()?  loadCompleted,TResult Function( String name,  String currencyCode)?  create,TResult Function( ShoppingList list)?  update,TResult Function( String id)?  delete,TResult Function( String query)?  search,required TResult orElse(),}) {final _that = this;
switch (_that) {
case LoadAllShoppingLists() when loadAll != null:
return loadAll();case LoadActiveShoppingLists() when loadActive != null:
return loadActive();case LoadCompletedShoppingLists() when loadCompleted != null:
return loadCompleted();case CreateShoppingListEvent() when create != null:
return create(_that.name,_that.currencyCode);case UpdateShoppingListEvent() when update != null:
return update(_that.list);case DeleteShoppingListEvent() when delete != null:
return delete(_that.id);case SearchShoppingListsEvent() when search != null:
return search(_that.query);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loadAll,required TResult Function()  loadActive,required TResult Function()  loadCompleted,required TResult Function( String name,  String currencyCode)  create,required TResult Function( ShoppingList list)  update,required TResult Function( String id)  delete,required TResult Function( String query)  search,}) {final _that = this;
switch (_that) {
case LoadAllShoppingLists():
return loadAll();case LoadActiveShoppingLists():
return loadActive();case LoadCompletedShoppingLists():
return loadCompleted();case CreateShoppingListEvent():
return create(_that.name,_that.currencyCode);case UpdateShoppingListEvent():
return update(_that.list);case DeleteShoppingListEvent():
return delete(_that.id);case SearchShoppingListsEvent():
return search(_that.query);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loadAll,TResult? Function()?  loadActive,TResult? Function()?  loadCompleted,TResult? Function( String name,  String currencyCode)?  create,TResult? Function( ShoppingList list)?  update,TResult? Function( String id)?  delete,TResult? Function( String query)?  search,}) {final _that = this;
switch (_that) {
case LoadAllShoppingLists() when loadAll != null:
return loadAll();case LoadActiveShoppingLists() when loadActive != null:
return loadActive();case LoadCompletedShoppingLists() when loadCompleted != null:
return loadCompleted();case CreateShoppingListEvent() when create != null:
return create(_that.name,_that.currencyCode);case UpdateShoppingListEvent() when update != null:
return update(_that.list);case DeleteShoppingListEvent() when delete != null:
return delete(_that.id);case SearchShoppingListsEvent() when search != null:
return search(_that.query);case _:
  return null;

}
}

}

/// @nodoc


class LoadAllShoppingLists implements ShoppingListEvent {
  const LoadAllShoppingLists();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadAllShoppingLists);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ShoppingListEvent.loadAll()';
}


}




/// @nodoc


class LoadActiveShoppingLists implements ShoppingListEvent {
  const LoadActiveShoppingLists();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadActiveShoppingLists);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ShoppingListEvent.loadActive()';
}


}




/// @nodoc


class LoadCompletedShoppingLists implements ShoppingListEvent {
  const LoadCompletedShoppingLists();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadCompletedShoppingLists);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ShoppingListEvent.loadCompleted()';
}


}




/// @nodoc


class CreateShoppingListEvent implements ShoppingListEvent {
  const CreateShoppingListEvent({required this.name, required this.currencyCode});
  

 final  String name;
 final  String currencyCode;

/// Create a copy of ShoppingListEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateShoppingListEventCopyWith<CreateShoppingListEvent> get copyWith => _$CreateShoppingListEventCopyWithImpl<CreateShoppingListEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateShoppingListEvent&&(identical(other.name, name) || other.name == name)&&(identical(other.currencyCode, currencyCode) || other.currencyCode == currencyCode));
}


@override
int get hashCode => Object.hash(runtimeType,name,currencyCode);

@override
String toString() {
  return 'ShoppingListEvent.create(name: $name, currencyCode: $currencyCode)';
}


}

/// @nodoc
abstract mixin class $CreateShoppingListEventCopyWith<$Res> implements $ShoppingListEventCopyWith<$Res> {
  factory $CreateShoppingListEventCopyWith(CreateShoppingListEvent value, $Res Function(CreateShoppingListEvent) _then) = _$CreateShoppingListEventCopyWithImpl;
@useResult
$Res call({
 String name, String currencyCode
});




}
/// @nodoc
class _$CreateShoppingListEventCopyWithImpl<$Res>
    implements $CreateShoppingListEventCopyWith<$Res> {
  _$CreateShoppingListEventCopyWithImpl(this._self, this._then);

  final CreateShoppingListEvent _self;
  final $Res Function(CreateShoppingListEvent) _then;

/// Create a copy of ShoppingListEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? name = null,Object? currencyCode = null,}) {
  return _then(CreateShoppingListEvent(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,currencyCode: null == currencyCode ? _self.currencyCode : currencyCode // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class UpdateShoppingListEvent implements ShoppingListEvent {
  const UpdateShoppingListEvent({required this.list});
  

 final  ShoppingList list;

/// Create a copy of ShoppingListEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateShoppingListEventCopyWith<UpdateShoppingListEvent> get copyWith => _$UpdateShoppingListEventCopyWithImpl<UpdateShoppingListEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateShoppingListEvent&&(identical(other.list, list) || other.list == list));
}


@override
int get hashCode => Object.hash(runtimeType,list);

@override
String toString() {
  return 'ShoppingListEvent.update(list: $list)';
}


}

/// @nodoc
abstract mixin class $UpdateShoppingListEventCopyWith<$Res> implements $ShoppingListEventCopyWith<$Res> {
  factory $UpdateShoppingListEventCopyWith(UpdateShoppingListEvent value, $Res Function(UpdateShoppingListEvent) _then) = _$UpdateShoppingListEventCopyWithImpl;
@useResult
$Res call({
 ShoppingList list
});


$ShoppingListCopyWith<$Res> get list;

}
/// @nodoc
class _$UpdateShoppingListEventCopyWithImpl<$Res>
    implements $UpdateShoppingListEventCopyWith<$Res> {
  _$UpdateShoppingListEventCopyWithImpl(this._self, this._then);

  final UpdateShoppingListEvent _self;
  final $Res Function(UpdateShoppingListEvent) _then;

/// Create a copy of ShoppingListEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? list = null,}) {
  return _then(UpdateShoppingListEvent(
list: null == list ? _self.list : list // ignore: cast_nullable_to_non_nullable
as ShoppingList,
  ));
}

/// Create a copy of ShoppingListEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ShoppingListCopyWith<$Res> get list {
  
  return $ShoppingListCopyWith<$Res>(_self.list, (value) {
    return _then(_self.copyWith(list: value));
  });
}
}

/// @nodoc


class DeleteShoppingListEvent implements ShoppingListEvent {
  const DeleteShoppingListEvent({required this.id});
  

 final  String id;

/// Create a copy of ShoppingListEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeleteShoppingListEventCopyWith<DeleteShoppingListEvent> get copyWith => _$DeleteShoppingListEventCopyWithImpl<DeleteShoppingListEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeleteShoppingListEvent&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode => Object.hash(runtimeType,id);

@override
String toString() {
  return 'ShoppingListEvent.delete(id: $id)';
}


}

/// @nodoc
abstract mixin class $DeleteShoppingListEventCopyWith<$Res> implements $ShoppingListEventCopyWith<$Res> {
  factory $DeleteShoppingListEventCopyWith(DeleteShoppingListEvent value, $Res Function(DeleteShoppingListEvent) _then) = _$DeleteShoppingListEventCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class _$DeleteShoppingListEventCopyWithImpl<$Res>
    implements $DeleteShoppingListEventCopyWith<$Res> {
  _$DeleteShoppingListEventCopyWithImpl(this._self, this._then);

  final DeleteShoppingListEvent _self;
  final $Res Function(DeleteShoppingListEvent) _then;

/// Create a copy of ShoppingListEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(DeleteShoppingListEvent(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class SearchShoppingListsEvent implements ShoppingListEvent {
  const SearchShoppingListsEvent({required this.query});
  

 final  String query;

/// Create a copy of ShoppingListEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchShoppingListsEventCopyWith<SearchShoppingListsEvent> get copyWith => _$SearchShoppingListsEventCopyWithImpl<SearchShoppingListsEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchShoppingListsEvent&&(identical(other.query, query) || other.query == query));
}


@override
int get hashCode => Object.hash(runtimeType,query);

@override
String toString() {
  return 'ShoppingListEvent.search(query: $query)';
}


}

/// @nodoc
abstract mixin class $SearchShoppingListsEventCopyWith<$Res> implements $ShoppingListEventCopyWith<$Res> {
  factory $SearchShoppingListsEventCopyWith(SearchShoppingListsEvent value, $Res Function(SearchShoppingListsEvent) _then) = _$SearchShoppingListsEventCopyWithImpl;
@useResult
$Res call({
 String query
});




}
/// @nodoc
class _$SearchShoppingListsEventCopyWithImpl<$Res>
    implements $SearchShoppingListsEventCopyWith<$Res> {
  _$SearchShoppingListsEventCopyWithImpl(this._self, this._then);

  final SearchShoppingListsEvent _self;
  final $Res Function(SearchShoppingListsEvent) _then;

/// Create a copy of ShoppingListEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? query = null,}) {
  return _then(SearchShoppingListsEvent(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
