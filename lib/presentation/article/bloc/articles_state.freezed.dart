// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'articles_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ArticlesState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ArticlesState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ArticlesState()';
}


}

/// @nodoc
class $ArticlesStateCopyWith<$Res>  {
$ArticlesStateCopyWith(ArticlesState _, $Res Function(ArticlesState) __);
}


/// Adds pattern-matching-related methods to [ArticlesState].
extension ArticlesStatePatterns on ArticlesState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ArticlesInitial value)?  initial,TResult Function( ArticlesLoading value)?  loading,TResult Function( ArticlesLoaded value)?  loaded,TResult Function( ArticlesError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ArticlesInitial() when initial != null:
return initial(_that);case ArticlesLoading() when loading != null:
return loading(_that);case ArticlesLoaded() when loaded != null:
return loaded(_that);case ArticlesError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ArticlesInitial value)  initial,required TResult Function( ArticlesLoading value)  loading,required TResult Function( ArticlesLoaded value)  loaded,required TResult Function( ArticlesError value)  error,}){
final _that = this;
switch (_that) {
case ArticlesInitial():
return initial(_that);case ArticlesLoading():
return loading(_that);case ArticlesLoaded():
return loaded(_that);case ArticlesError():
return error(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ArticlesInitial value)?  initial,TResult? Function( ArticlesLoading value)?  loading,TResult? Function( ArticlesLoaded value)?  loaded,TResult? Function( ArticlesError value)?  error,}){
final _that = this;
switch (_that) {
case ArticlesInitial() when initial != null:
return initial(_that);case ArticlesLoading() when loading != null:
return loading(_that);case ArticlesLoaded() when loaded != null:
return loaded(_that);case ArticlesError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( List<Article> articles)?  loaded,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ArticlesInitial() when initial != null:
return initial();case ArticlesLoading() when loading != null:
return loading();case ArticlesLoaded() when loaded != null:
return loaded(_that.articles);case ArticlesError() when error != null:
return error(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( List<Article> articles)  loaded,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case ArticlesInitial():
return initial();case ArticlesLoading():
return loading();case ArticlesLoaded():
return loaded(_that.articles);case ArticlesError():
return error(_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( List<Article> articles)?  loaded,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case ArticlesInitial() when initial != null:
return initial();case ArticlesLoading() when loading != null:
return loading();case ArticlesLoaded() when loaded != null:
return loaded(_that.articles);case ArticlesError() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class ArticlesInitial implements ArticlesState {
  const ArticlesInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ArticlesInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ArticlesState.initial()';
}


}




/// @nodoc


class ArticlesLoading implements ArticlesState {
  const ArticlesLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ArticlesLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ArticlesState.loading()';
}


}




/// @nodoc


class ArticlesLoaded implements ArticlesState {
  const ArticlesLoaded(final  List<Article> articles): _articles = articles;
  

 final  List<Article> _articles;
 List<Article> get articles {
  if (_articles is EqualUnmodifiableListView) return _articles;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_articles);
}


/// Create a copy of ArticlesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ArticlesLoadedCopyWith<ArticlesLoaded> get copyWith => _$ArticlesLoadedCopyWithImpl<ArticlesLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ArticlesLoaded&&const DeepCollectionEquality().equals(other._articles, _articles));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_articles));

@override
String toString() {
  return 'ArticlesState.loaded(articles: $articles)';
}


}

/// @nodoc
abstract mixin class $ArticlesLoadedCopyWith<$Res> implements $ArticlesStateCopyWith<$Res> {
  factory $ArticlesLoadedCopyWith(ArticlesLoaded value, $Res Function(ArticlesLoaded) _then) = _$ArticlesLoadedCopyWithImpl;
@useResult
$Res call({
 List<Article> articles
});




}
/// @nodoc
class _$ArticlesLoadedCopyWithImpl<$Res>
    implements $ArticlesLoadedCopyWith<$Res> {
  _$ArticlesLoadedCopyWithImpl(this._self, this._then);

  final ArticlesLoaded _self;
  final $Res Function(ArticlesLoaded) _then;

/// Create a copy of ArticlesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? articles = null,}) {
  return _then(ArticlesLoaded(
null == articles ? _self._articles : articles // ignore: cast_nullable_to_non_nullable
as List<Article>,
  ));
}


}

/// @nodoc


class ArticlesError implements ArticlesState {
  const ArticlesError(this.message);
  

 final  String message;

/// Create a copy of ArticlesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ArticlesErrorCopyWith<ArticlesError> get copyWith => _$ArticlesErrorCopyWithImpl<ArticlesError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ArticlesError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'ArticlesState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $ArticlesErrorCopyWith<$Res> implements $ArticlesStateCopyWith<$Res> {
  factory $ArticlesErrorCopyWith(ArticlesError value, $Res Function(ArticlesError) _then) = _$ArticlesErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$ArticlesErrorCopyWithImpl<$Res>
    implements $ArticlesErrorCopyWith<$Res> {
  _$ArticlesErrorCopyWithImpl(this._self, this._then);

  final ArticlesError _self;
  final $Res Function(ArticlesError) _then;

/// Create a copy of ArticlesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(ArticlesError(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
