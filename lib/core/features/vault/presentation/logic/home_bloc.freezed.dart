// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'home_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HomeEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'HomeEvent()';
}


}

/// @nodoc
class $HomeEventCopyWith<$Res>  {
$HomeEventCopyWith(HomeEvent _, $Res Function(HomeEvent) __);
}


/// Adds pattern-matching-related methods to [HomeEvent].
extension HomeEventPatterns on HomeEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( LoadHomeEvent value)?  load,TResult Function( RefreshDefaultBrowserEvent value)?  refreshDefaultBrowser,TResult Function( RequestDefaultBrowserEvent value)?  requestDefaultBrowser,TResult Function( ToggleClearUrlsEvent value)?  toggleClearUrls,TResult Function( ToggleUnwrapWrappersEvent value)?  toggleUnwrapWrappers,TResult Function( ToggleAutoUnshortenEvent value)?  toggleAutoUnshorten,TResult Function( ChangeThemeModeEvent value)?  changeThemeMode,TResult Function( SaveVirusTotalKeyEvent value)?  saveVirusTotalKey,TResult Function( OpenExternalUrlEvent value)?  openExternalUrl,required TResult orElse(),}){
final _that = this;
switch (_that) {
case LoadHomeEvent() when load != null:
return load(_that);case RefreshDefaultBrowserEvent() when refreshDefaultBrowser != null:
return refreshDefaultBrowser(_that);case RequestDefaultBrowserEvent() when requestDefaultBrowser != null:
return requestDefaultBrowser(_that);case ToggleClearUrlsEvent() when toggleClearUrls != null:
return toggleClearUrls(_that);case ToggleUnwrapWrappersEvent() when toggleUnwrapWrappers != null:
return toggleUnwrapWrappers(_that);case ToggleAutoUnshortenEvent() when toggleAutoUnshorten != null:
return toggleAutoUnshorten(_that);case ChangeThemeModeEvent() when changeThemeMode != null:
return changeThemeMode(_that);case SaveVirusTotalKeyEvent() when saveVirusTotalKey != null:
return saveVirusTotalKey(_that);case OpenExternalUrlEvent() when openExternalUrl != null:
return openExternalUrl(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( LoadHomeEvent value)  load,required TResult Function( RefreshDefaultBrowserEvent value)  refreshDefaultBrowser,required TResult Function( RequestDefaultBrowserEvent value)  requestDefaultBrowser,required TResult Function( ToggleClearUrlsEvent value)  toggleClearUrls,required TResult Function( ToggleUnwrapWrappersEvent value)  toggleUnwrapWrappers,required TResult Function( ToggleAutoUnshortenEvent value)  toggleAutoUnshorten,required TResult Function( ChangeThemeModeEvent value)  changeThemeMode,required TResult Function( SaveVirusTotalKeyEvent value)  saveVirusTotalKey,required TResult Function( OpenExternalUrlEvent value)  openExternalUrl,}){
final _that = this;
switch (_that) {
case LoadHomeEvent():
return load(_that);case RefreshDefaultBrowserEvent():
return refreshDefaultBrowser(_that);case RequestDefaultBrowserEvent():
return requestDefaultBrowser(_that);case ToggleClearUrlsEvent():
return toggleClearUrls(_that);case ToggleUnwrapWrappersEvent():
return toggleUnwrapWrappers(_that);case ToggleAutoUnshortenEvent():
return toggleAutoUnshorten(_that);case ChangeThemeModeEvent():
return changeThemeMode(_that);case SaveVirusTotalKeyEvent():
return saveVirusTotalKey(_that);case OpenExternalUrlEvent():
return openExternalUrl(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( LoadHomeEvent value)?  load,TResult? Function( RefreshDefaultBrowserEvent value)?  refreshDefaultBrowser,TResult? Function( RequestDefaultBrowserEvent value)?  requestDefaultBrowser,TResult? Function( ToggleClearUrlsEvent value)?  toggleClearUrls,TResult? Function( ToggleUnwrapWrappersEvent value)?  toggleUnwrapWrappers,TResult? Function( ToggleAutoUnshortenEvent value)?  toggleAutoUnshorten,TResult? Function( ChangeThemeModeEvent value)?  changeThemeMode,TResult? Function( SaveVirusTotalKeyEvent value)?  saveVirusTotalKey,TResult? Function( OpenExternalUrlEvent value)?  openExternalUrl,}){
final _that = this;
switch (_that) {
case LoadHomeEvent() when load != null:
return load(_that);case RefreshDefaultBrowserEvent() when refreshDefaultBrowser != null:
return refreshDefaultBrowser(_that);case RequestDefaultBrowserEvent() when requestDefaultBrowser != null:
return requestDefaultBrowser(_that);case ToggleClearUrlsEvent() when toggleClearUrls != null:
return toggleClearUrls(_that);case ToggleUnwrapWrappersEvent() when toggleUnwrapWrappers != null:
return toggleUnwrapWrappers(_that);case ToggleAutoUnshortenEvent() when toggleAutoUnshorten != null:
return toggleAutoUnshorten(_that);case ChangeThemeModeEvent() when changeThemeMode != null:
return changeThemeMode(_that);case SaveVirusTotalKeyEvent() when saveVirusTotalKey != null:
return saveVirusTotalKey(_that);case OpenExternalUrlEvent() when openExternalUrl != null:
return openExternalUrl(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  load,TResult Function()?  refreshDefaultBrowser,TResult Function()?  requestDefaultBrowser,TResult Function( bool enabled)?  toggleClearUrls,TResult Function( bool enabled)?  toggleUnwrapWrappers,TResult Function( bool enabled)?  toggleAutoUnshorten,TResult Function( AppThemeMode mode)?  changeThemeMode,TResult Function( String? apiKey)?  saveVirusTotalKey,TResult Function( String url)?  openExternalUrl,required TResult orElse(),}) {final _that = this;
switch (_that) {
case LoadHomeEvent() when load != null:
return load();case RefreshDefaultBrowserEvent() when refreshDefaultBrowser != null:
return refreshDefaultBrowser();case RequestDefaultBrowserEvent() when requestDefaultBrowser != null:
return requestDefaultBrowser();case ToggleClearUrlsEvent() when toggleClearUrls != null:
return toggleClearUrls(_that.enabled);case ToggleUnwrapWrappersEvent() when toggleUnwrapWrappers != null:
return toggleUnwrapWrappers(_that.enabled);case ToggleAutoUnshortenEvent() when toggleAutoUnshorten != null:
return toggleAutoUnshorten(_that.enabled);case ChangeThemeModeEvent() when changeThemeMode != null:
return changeThemeMode(_that.mode);case SaveVirusTotalKeyEvent() when saveVirusTotalKey != null:
return saveVirusTotalKey(_that.apiKey);case OpenExternalUrlEvent() when openExternalUrl != null:
return openExternalUrl(_that.url);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  load,required TResult Function()  refreshDefaultBrowser,required TResult Function()  requestDefaultBrowser,required TResult Function( bool enabled)  toggleClearUrls,required TResult Function( bool enabled)  toggleUnwrapWrappers,required TResult Function( bool enabled)  toggleAutoUnshorten,required TResult Function( AppThemeMode mode)  changeThemeMode,required TResult Function( String? apiKey)  saveVirusTotalKey,required TResult Function( String url)  openExternalUrl,}) {final _that = this;
switch (_that) {
case LoadHomeEvent():
return load();case RefreshDefaultBrowserEvent():
return refreshDefaultBrowser();case RequestDefaultBrowserEvent():
return requestDefaultBrowser();case ToggleClearUrlsEvent():
return toggleClearUrls(_that.enabled);case ToggleUnwrapWrappersEvent():
return toggleUnwrapWrappers(_that.enabled);case ToggleAutoUnshortenEvent():
return toggleAutoUnshorten(_that.enabled);case ChangeThemeModeEvent():
return changeThemeMode(_that.mode);case SaveVirusTotalKeyEvent():
return saveVirusTotalKey(_that.apiKey);case OpenExternalUrlEvent():
return openExternalUrl(_that.url);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  load,TResult? Function()?  refreshDefaultBrowser,TResult? Function()?  requestDefaultBrowser,TResult? Function( bool enabled)?  toggleClearUrls,TResult? Function( bool enabled)?  toggleUnwrapWrappers,TResult? Function( bool enabled)?  toggleAutoUnshorten,TResult? Function( AppThemeMode mode)?  changeThemeMode,TResult? Function( String? apiKey)?  saveVirusTotalKey,TResult? Function( String url)?  openExternalUrl,}) {final _that = this;
switch (_that) {
case LoadHomeEvent() when load != null:
return load();case RefreshDefaultBrowserEvent() when refreshDefaultBrowser != null:
return refreshDefaultBrowser();case RequestDefaultBrowserEvent() when requestDefaultBrowser != null:
return requestDefaultBrowser();case ToggleClearUrlsEvent() when toggleClearUrls != null:
return toggleClearUrls(_that.enabled);case ToggleUnwrapWrappersEvent() when toggleUnwrapWrappers != null:
return toggleUnwrapWrappers(_that.enabled);case ToggleAutoUnshortenEvent() when toggleAutoUnshorten != null:
return toggleAutoUnshorten(_that.enabled);case ChangeThemeModeEvent() when changeThemeMode != null:
return changeThemeMode(_that.mode);case SaveVirusTotalKeyEvent() when saveVirusTotalKey != null:
return saveVirusTotalKey(_that.apiKey);case OpenExternalUrlEvent() when openExternalUrl != null:
return openExternalUrl(_that.url);case _:
  return null;

}
}

}

/// @nodoc


class LoadHomeEvent implements HomeEvent {
  const LoadHomeEvent();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadHomeEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'HomeEvent.load()';
}


}




/// @nodoc


class RefreshDefaultBrowserEvent implements HomeEvent {
  const RefreshDefaultBrowserEvent();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RefreshDefaultBrowserEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'HomeEvent.refreshDefaultBrowser()';
}


}




/// @nodoc


class RequestDefaultBrowserEvent implements HomeEvent {
  const RequestDefaultBrowserEvent();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RequestDefaultBrowserEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'HomeEvent.requestDefaultBrowser()';
}


}




/// @nodoc


class ToggleClearUrlsEvent implements HomeEvent {
  const ToggleClearUrlsEvent(this.enabled);
  

 final  bool enabled;

/// Create a copy of HomeEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ToggleClearUrlsEventCopyWith<ToggleClearUrlsEvent> get copyWith => _$ToggleClearUrlsEventCopyWithImpl<ToggleClearUrlsEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ToggleClearUrlsEvent&&(identical(other.enabled, enabled) || other.enabled == enabled));
}


@override
int get hashCode {
    return Object.hash(runtimeType,enabled);
}

@override
String toString() {
    return 'HomeEvent.toggleClearUrls(enabled: $enabled)';
}


}

/// @nodoc
abstract mixin class $ToggleClearUrlsEventCopyWith<$Res> implements $HomeEventCopyWith<$Res> {
  factory $ToggleClearUrlsEventCopyWith(ToggleClearUrlsEvent value, $Res Function(ToggleClearUrlsEvent) _then) = _$ToggleClearUrlsEventCopyWithImpl;
@useResult
$Res call({
 bool enabled
});




}
/// @nodoc
class _$ToggleClearUrlsEventCopyWithImpl<$Res>
    implements $ToggleClearUrlsEventCopyWith<$Res> {
  _$ToggleClearUrlsEventCopyWithImpl(this._self, this._then);

  final ToggleClearUrlsEvent _self;
  final $Res Function(ToggleClearUrlsEvent) _then;

/// Create a copy of HomeEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? enabled = null,}) {
  return _then(ToggleClearUrlsEvent(
null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class ToggleUnwrapWrappersEvent implements HomeEvent {
  const ToggleUnwrapWrappersEvent(this.enabled);
  

 final  bool enabled;

/// Create a copy of HomeEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ToggleUnwrapWrappersEventCopyWith<ToggleUnwrapWrappersEvent> get copyWith => _$ToggleUnwrapWrappersEventCopyWithImpl<ToggleUnwrapWrappersEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ToggleUnwrapWrappersEvent&&(identical(other.enabled, enabled) || other.enabled == enabled));
}


@override
int get hashCode {
    return Object.hash(runtimeType,enabled);
}

@override
String toString() {
    return 'HomeEvent.toggleUnwrapWrappers(enabled: $enabled)';
}


}

/// @nodoc
abstract mixin class $ToggleUnwrapWrappersEventCopyWith<$Res> implements $HomeEventCopyWith<$Res> {
  factory $ToggleUnwrapWrappersEventCopyWith(ToggleUnwrapWrappersEvent value, $Res Function(ToggleUnwrapWrappersEvent) _then) = _$ToggleUnwrapWrappersEventCopyWithImpl;
@useResult
$Res call({
 bool enabled
});




}
/// @nodoc
class _$ToggleUnwrapWrappersEventCopyWithImpl<$Res>
    implements $ToggleUnwrapWrappersEventCopyWith<$Res> {
  _$ToggleUnwrapWrappersEventCopyWithImpl(this._self, this._then);

  final ToggleUnwrapWrappersEvent _self;
  final $Res Function(ToggleUnwrapWrappersEvent) _then;

/// Create a copy of HomeEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? enabled = null,}) {
  return _then(ToggleUnwrapWrappersEvent(
null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class ToggleAutoUnshortenEvent implements HomeEvent {
  const ToggleAutoUnshortenEvent(this.enabled);
  

 final  bool enabled;

/// Create a copy of HomeEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ToggleAutoUnshortenEventCopyWith<ToggleAutoUnshortenEvent> get copyWith => _$ToggleAutoUnshortenEventCopyWithImpl<ToggleAutoUnshortenEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ToggleAutoUnshortenEvent&&(identical(other.enabled, enabled) || other.enabled == enabled));
}


@override
int get hashCode {
    return Object.hash(runtimeType,enabled);
}

@override
String toString() {
    return 'HomeEvent.toggleAutoUnshorten(enabled: $enabled)';
}


}

/// @nodoc
abstract mixin class $ToggleAutoUnshortenEventCopyWith<$Res> implements $HomeEventCopyWith<$Res> {
  factory $ToggleAutoUnshortenEventCopyWith(ToggleAutoUnshortenEvent value, $Res Function(ToggleAutoUnshortenEvent) _then) = _$ToggleAutoUnshortenEventCopyWithImpl;
@useResult
$Res call({
 bool enabled
});




}
/// @nodoc
class _$ToggleAutoUnshortenEventCopyWithImpl<$Res>
    implements $ToggleAutoUnshortenEventCopyWith<$Res> {
  _$ToggleAutoUnshortenEventCopyWithImpl(this._self, this._then);

  final ToggleAutoUnshortenEvent _self;
  final $Res Function(ToggleAutoUnshortenEvent) _then;

/// Create a copy of HomeEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? enabled = null,}) {
  return _then(ToggleAutoUnshortenEvent(
null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class ChangeThemeModeEvent implements HomeEvent {
  const ChangeThemeModeEvent(this.mode);
  

 final  AppThemeMode mode;

/// Create a copy of HomeEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChangeThemeModeEventCopyWith<ChangeThemeModeEvent> get copyWith => _$ChangeThemeModeEventCopyWithImpl<ChangeThemeModeEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ChangeThemeModeEvent&&(identical(other.mode, mode) || other.mode == mode));
}


@override
int get hashCode {
    return Object.hash(runtimeType,mode);
}

@override
String toString() {
    return 'HomeEvent.changeThemeMode(mode: $mode)';
}


}

/// @nodoc
abstract mixin class $ChangeThemeModeEventCopyWith<$Res> implements $HomeEventCopyWith<$Res> {
  factory $ChangeThemeModeEventCopyWith(ChangeThemeModeEvent value, $Res Function(ChangeThemeModeEvent) _then) = _$ChangeThemeModeEventCopyWithImpl;
@useResult
$Res call({
 AppThemeMode mode
});




}
/// @nodoc
class _$ChangeThemeModeEventCopyWithImpl<$Res>
    implements $ChangeThemeModeEventCopyWith<$Res> {
  _$ChangeThemeModeEventCopyWithImpl(this._self, this._then);

  final ChangeThemeModeEvent _self;
  final $Res Function(ChangeThemeModeEvent) _then;

/// Create a copy of HomeEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? mode = null,}) {
  return _then(ChangeThemeModeEvent(
null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as AppThemeMode,
  ));
}


}

/// @nodoc


class SaveVirusTotalKeyEvent implements HomeEvent {
  const SaveVirusTotalKeyEvent(this.apiKey);
  

 final  String? apiKey;

/// Create a copy of HomeEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SaveVirusTotalKeyEventCopyWith<SaveVirusTotalKeyEvent> get copyWith => _$SaveVirusTotalKeyEventCopyWithImpl<SaveVirusTotalKeyEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SaveVirusTotalKeyEvent&&(identical(other.apiKey, apiKey) || other.apiKey == apiKey));
}


@override
int get hashCode {
    return Object.hash(runtimeType,apiKey);
}

@override
String toString() {
    return 'HomeEvent.saveVirusTotalKey(apiKey: $apiKey)';
}


}

/// @nodoc
abstract mixin class $SaveVirusTotalKeyEventCopyWith<$Res> implements $HomeEventCopyWith<$Res> {
  factory $SaveVirusTotalKeyEventCopyWith(SaveVirusTotalKeyEvent value, $Res Function(SaveVirusTotalKeyEvent) _then) = _$SaveVirusTotalKeyEventCopyWithImpl;
@useResult
$Res call({
 String? apiKey
});




}
/// @nodoc
class _$SaveVirusTotalKeyEventCopyWithImpl<$Res>
    implements $SaveVirusTotalKeyEventCopyWith<$Res> {
  _$SaveVirusTotalKeyEventCopyWithImpl(this._self, this._then);

  final SaveVirusTotalKeyEvent _self;
  final $Res Function(SaveVirusTotalKeyEvent) _then;

/// Create a copy of HomeEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? apiKey = freezed,}) {
  return _then(SaveVirusTotalKeyEvent(
freezed == apiKey ? _self.apiKey : apiKey // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class OpenExternalUrlEvent implements HomeEvent {
  const OpenExternalUrlEvent(this.url);
  

 final  String url;

/// Create a copy of HomeEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OpenExternalUrlEventCopyWith<OpenExternalUrlEvent> get copyWith => _$OpenExternalUrlEventCopyWithImpl<OpenExternalUrlEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OpenExternalUrlEvent&&(identical(other.url, url) || other.url == url));
}


@override
int get hashCode {
    return Object.hash(runtimeType,url);
}

@override
String toString() {
    return 'HomeEvent.openExternalUrl(url: $url)';
}


}

/// @nodoc
abstract mixin class $OpenExternalUrlEventCopyWith<$Res> implements $HomeEventCopyWith<$Res> {
  factory $OpenExternalUrlEventCopyWith(OpenExternalUrlEvent value, $Res Function(OpenExternalUrlEvent) _then) = _$OpenExternalUrlEventCopyWithImpl;
@useResult
$Res call({
 String url
});




}
/// @nodoc
class _$OpenExternalUrlEventCopyWithImpl<$Res>
    implements $OpenExternalUrlEventCopyWith<$Res> {
  _$OpenExternalUrlEventCopyWithImpl(this._self, this._then);

  final OpenExternalUrlEvent _self;
  final $Res Function(OpenExternalUrlEvent) _then;

/// Create a copy of HomeEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? url = null,}) {
  return _then(OpenExternalUrlEvent(
null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$HomeState {

 StateStatus get status; bool get isDefaultBrowser; AppPreferencesData get preferences;
/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeStateCopyWith<HomeState> get copyWith => _$HomeStateCopyWithImpl<HomeState>(this as HomeState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as HomeState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeState&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.isDefaultBrowser, _this.isDefaultBrowser) || other.isDefaultBrowser == _this.isDefaultBrowser)&&(identical(other.preferences, _this.preferences) || other.preferences == _this.preferences));
}


@override
int get hashCode {
  final _this = this as HomeState;
  return Object.hash(runtimeType,_this.status,_this.isDefaultBrowser,_this.preferences);
}

@override
String toString() {
  final _this = this as HomeState;
  return 'HomeState(status: ${_this.status}, isDefaultBrowser: ${_this.isDefaultBrowser}, preferences: ${_this.preferences})';
}


}

/// @nodoc
abstract mixin class $HomeStateCopyWith<$Res>  {
  factory $HomeStateCopyWith(HomeState value, $Res Function(HomeState) _then) = _$HomeStateCopyWithImpl;
@useResult
$Res call({
 StateStatus status, bool isDefaultBrowser, AppPreferencesData preferences
});




}
/// @nodoc
class _$HomeStateCopyWithImpl<$Res>
    implements $HomeStateCopyWith<$Res> {
  _$HomeStateCopyWithImpl(this._self, this._then);

  final HomeState _self;
  final $Res Function(HomeState) _then;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? isDefaultBrowser = null,Object? preferences = null,}) {
  return _then(HomeState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as StateStatus,isDefaultBrowser: null == isDefaultBrowser ? _self.isDefaultBrowser : isDefaultBrowser // ignore: cast_nullable_to_non_nullable
as bool,preferences: null == preferences ? _self.preferences : preferences // ignore: cast_nullable_to_non_nullable
as AppPreferencesData,
  ));
}

}


/// Adds pattern-matching-related methods to [HomeState].
extension HomeStatePatterns on HomeState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomeState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomeState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomeState value)  $default,){
final _that = this;
switch (_that) {
case _HomeState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomeState value)?  $default,){
final _that = this;
switch (_that) {
case _HomeState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( StateStatus status,  bool isDefaultBrowser,  AppPreferencesData preferences)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomeState() when $default != null:
return $default(_that.status,_that.isDefaultBrowser,_that.preferences);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( StateStatus status,  bool isDefaultBrowser,  AppPreferencesData preferences)  $default,) {final _that = this;
switch (_that) {
case _HomeState():
return $default(_that.status,_that.isDefaultBrowser,_that.preferences);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( StateStatus status,  bool isDefaultBrowser,  AppPreferencesData preferences)?  $default,) {final _that = this;
switch (_that) {
case _HomeState() when $default != null:
return $default(_that.status,_that.isDefaultBrowser,_that.preferences);case _:
  return null;

}
}

}

/// @nodoc


class _HomeState implements HomeState {
  const _HomeState({this.status = StateStatus.initial, this.isDefaultBrowser = false, this.preferences = const AppPreferencesData()});
  

@override@JsonKey() final  StateStatus status;
@override@JsonKey() final  bool isDefaultBrowser;
@override@JsonKey() final  AppPreferencesData preferences;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomeStateCopyWith<_HomeState> get copyWith => __$HomeStateCopyWithImpl<_HomeState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomeState&&(identical(other.status, status) || other.status == status)&&(identical(other.isDefaultBrowser, isDefaultBrowser) || other.isDefaultBrowser == isDefaultBrowser)&&(identical(other.preferences, preferences) || other.preferences == preferences));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,isDefaultBrowser,preferences);
}

@override
String toString() {
    return 'HomeState(status: $status, isDefaultBrowser: $isDefaultBrowser, preferences: $preferences)';
}


}

/// @nodoc
abstract mixin class _$HomeStateCopyWith<$Res> implements $HomeStateCopyWith<$Res> {
  factory _$HomeStateCopyWith(_HomeState value, $Res Function(_HomeState) _then) = __$HomeStateCopyWithImpl;
@override @useResult
$Res call({
 StateStatus status, bool isDefaultBrowser, AppPreferencesData preferences
});




}
/// @nodoc
class __$HomeStateCopyWithImpl<$Res>
    implements _$HomeStateCopyWith<$Res> {
  __$HomeStateCopyWithImpl(this._self, this._then);

  final _HomeState _self;
  final $Res Function(_HomeState) _then;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? isDefaultBrowser = null,Object? preferences = null,}) {
  return _then(_HomeState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as StateStatus,isDefaultBrowser: null == isDefaultBrowser ? _self.isDefaultBrowser : isDefaultBrowser // ignore: cast_nullable_to_non_nullable
as bool,preferences: null == preferences ? _self.preferences : preferences // ignore: cast_nullable_to_non_nullable
as AppPreferencesData,
  ));
}


}

// dart format on
