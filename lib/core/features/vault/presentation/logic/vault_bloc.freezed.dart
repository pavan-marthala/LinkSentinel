// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'vault_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$VaultEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is VaultEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'VaultEvent()';
}


}

/// @nodoc
class $VaultEventCopyWith<$Res>  {
$VaultEventCopyWith(VaultEvent _, $Res Function(VaultEvent) __);
}


/// Adds pattern-matching-related methods to [VaultEvent].
extension VaultEventPatterns on VaultEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( LoadVaultEvent value)?  load,TResult Function( DeleteHistoryEvent value)?  deleteHistory,TResult Function( ClearHistoryEvent value)?  clearHistory,TResult Function( SaveCustomRuleEvent value)?  saveCustomRule,TResult Function( DeleteCustomRuleEvent value)?  deleteCustomRule,TResult Function( SaveAutomationEvent value)?  saveAutomation,TResult Function( DeleteAutomationEvent value)?  deleteAutomation,TResult Function( UpdateRulesetsEvent value)?  updateRulesets,TResult Function( ResetRulesetsEvent value)?  resetRulesets,TResult Function( ExportBackupEvent value)?  exportBackup,TResult Function( ImportBackupEvent value)?  importBackup,TResult Function( ClearVaultMessageEvent value)?  clearMessage,required TResult orElse(),}){
final _that = this;
switch (_that) {
case LoadVaultEvent() when load != null:
return load(_that);case DeleteHistoryEvent() when deleteHistory != null:
return deleteHistory(_that);case ClearHistoryEvent() when clearHistory != null:
return clearHistory(_that);case SaveCustomRuleEvent() when saveCustomRule != null:
return saveCustomRule(_that);case DeleteCustomRuleEvent() when deleteCustomRule != null:
return deleteCustomRule(_that);case SaveAutomationEvent() when saveAutomation != null:
return saveAutomation(_that);case DeleteAutomationEvent() when deleteAutomation != null:
return deleteAutomation(_that);case UpdateRulesetsEvent() when updateRulesets != null:
return updateRulesets(_that);case ResetRulesetsEvent() when resetRulesets != null:
return resetRulesets(_that);case ExportBackupEvent() when exportBackup != null:
return exportBackup(_that);case ImportBackupEvent() when importBackup != null:
return importBackup(_that);case ClearVaultMessageEvent() when clearMessage != null:
return clearMessage(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( LoadVaultEvent value)  load,required TResult Function( DeleteHistoryEvent value)  deleteHistory,required TResult Function( ClearHistoryEvent value)  clearHistory,required TResult Function( SaveCustomRuleEvent value)  saveCustomRule,required TResult Function( DeleteCustomRuleEvent value)  deleteCustomRule,required TResult Function( SaveAutomationEvent value)  saveAutomation,required TResult Function( DeleteAutomationEvent value)  deleteAutomation,required TResult Function( UpdateRulesetsEvent value)  updateRulesets,required TResult Function( ResetRulesetsEvent value)  resetRulesets,required TResult Function( ExportBackupEvent value)  exportBackup,required TResult Function( ImportBackupEvent value)  importBackup,required TResult Function( ClearVaultMessageEvent value)  clearMessage,}){
final _that = this;
switch (_that) {
case LoadVaultEvent():
return load(_that);case DeleteHistoryEvent():
return deleteHistory(_that);case ClearHistoryEvent():
return clearHistory(_that);case SaveCustomRuleEvent():
return saveCustomRule(_that);case DeleteCustomRuleEvent():
return deleteCustomRule(_that);case SaveAutomationEvent():
return saveAutomation(_that);case DeleteAutomationEvent():
return deleteAutomation(_that);case UpdateRulesetsEvent():
return updateRulesets(_that);case ResetRulesetsEvent():
return resetRulesets(_that);case ExportBackupEvent():
return exportBackup(_that);case ImportBackupEvent():
return importBackup(_that);case ClearVaultMessageEvent():
return clearMessage(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( LoadVaultEvent value)?  load,TResult? Function( DeleteHistoryEvent value)?  deleteHistory,TResult? Function( ClearHistoryEvent value)?  clearHistory,TResult? Function( SaveCustomRuleEvent value)?  saveCustomRule,TResult? Function( DeleteCustomRuleEvent value)?  deleteCustomRule,TResult? Function( SaveAutomationEvent value)?  saveAutomation,TResult? Function( DeleteAutomationEvent value)?  deleteAutomation,TResult? Function( UpdateRulesetsEvent value)?  updateRulesets,TResult? Function( ResetRulesetsEvent value)?  resetRulesets,TResult? Function( ExportBackupEvent value)?  exportBackup,TResult? Function( ImportBackupEvent value)?  importBackup,TResult? Function( ClearVaultMessageEvent value)?  clearMessage,}){
final _that = this;
switch (_that) {
case LoadVaultEvent() when load != null:
return load(_that);case DeleteHistoryEvent() when deleteHistory != null:
return deleteHistory(_that);case ClearHistoryEvent() when clearHistory != null:
return clearHistory(_that);case SaveCustomRuleEvent() when saveCustomRule != null:
return saveCustomRule(_that);case DeleteCustomRuleEvent() when deleteCustomRule != null:
return deleteCustomRule(_that);case SaveAutomationEvent() when saveAutomation != null:
return saveAutomation(_that);case DeleteAutomationEvent() when deleteAutomation != null:
return deleteAutomation(_that);case UpdateRulesetsEvent() when updateRulesets != null:
return updateRulesets(_that);case ResetRulesetsEvent() when resetRulesets != null:
return resetRulesets(_that);case ExportBackupEvent() when exportBackup != null:
return exportBackup(_that);case ImportBackupEvent() when importBackup != null:
return importBackup(_that);case ClearVaultMessageEvent() when clearMessage != null:
return clearMessage(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  load,TResult Function( String id)?  deleteHistory,TResult Function()?  clearHistory,TResult Function( CustomRule rule)?  saveCustomRule,TResult Function( String id)?  deleteCustomRule,TResult Function( DomainAutomation automation)?  saveAutomation,TResult Function( String id)?  deleteAutomation,TResult Function()?  updateRulesets,TResult Function()?  resetRulesets,TResult Function()?  exportBackup,TResult Function()?  importBackup,TResult Function()?  clearMessage,required TResult orElse(),}) {final _that = this;
switch (_that) {
case LoadVaultEvent() when load != null:
return load();case DeleteHistoryEvent() when deleteHistory != null:
return deleteHistory(_that.id);case ClearHistoryEvent() when clearHistory != null:
return clearHistory();case SaveCustomRuleEvent() when saveCustomRule != null:
return saveCustomRule(_that.rule);case DeleteCustomRuleEvent() when deleteCustomRule != null:
return deleteCustomRule(_that.id);case SaveAutomationEvent() when saveAutomation != null:
return saveAutomation(_that.automation);case DeleteAutomationEvent() when deleteAutomation != null:
return deleteAutomation(_that.id);case UpdateRulesetsEvent() when updateRulesets != null:
return updateRulesets();case ResetRulesetsEvent() when resetRulesets != null:
return resetRulesets();case ExportBackupEvent() when exportBackup != null:
return exportBackup();case ImportBackupEvent() when importBackup != null:
return importBackup();case ClearVaultMessageEvent() when clearMessage != null:
return clearMessage();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  load,required TResult Function( String id)  deleteHistory,required TResult Function()  clearHistory,required TResult Function( CustomRule rule)  saveCustomRule,required TResult Function( String id)  deleteCustomRule,required TResult Function( DomainAutomation automation)  saveAutomation,required TResult Function( String id)  deleteAutomation,required TResult Function()  updateRulesets,required TResult Function()  resetRulesets,required TResult Function()  exportBackup,required TResult Function()  importBackup,required TResult Function()  clearMessage,}) {final _that = this;
switch (_that) {
case LoadVaultEvent():
return load();case DeleteHistoryEvent():
return deleteHistory(_that.id);case ClearHistoryEvent():
return clearHistory();case SaveCustomRuleEvent():
return saveCustomRule(_that.rule);case DeleteCustomRuleEvent():
return deleteCustomRule(_that.id);case SaveAutomationEvent():
return saveAutomation(_that.automation);case DeleteAutomationEvent():
return deleteAutomation(_that.id);case UpdateRulesetsEvent():
return updateRulesets();case ResetRulesetsEvent():
return resetRulesets();case ExportBackupEvent():
return exportBackup();case ImportBackupEvent():
return importBackup();case ClearVaultMessageEvent():
return clearMessage();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  load,TResult? Function( String id)?  deleteHistory,TResult? Function()?  clearHistory,TResult? Function( CustomRule rule)?  saveCustomRule,TResult? Function( String id)?  deleteCustomRule,TResult? Function( DomainAutomation automation)?  saveAutomation,TResult? Function( String id)?  deleteAutomation,TResult? Function()?  updateRulesets,TResult? Function()?  resetRulesets,TResult? Function()?  exportBackup,TResult? Function()?  importBackup,TResult? Function()?  clearMessage,}) {final _that = this;
switch (_that) {
case LoadVaultEvent() when load != null:
return load();case DeleteHistoryEvent() when deleteHistory != null:
return deleteHistory(_that.id);case ClearHistoryEvent() when clearHistory != null:
return clearHistory();case SaveCustomRuleEvent() when saveCustomRule != null:
return saveCustomRule(_that.rule);case DeleteCustomRuleEvent() when deleteCustomRule != null:
return deleteCustomRule(_that.id);case SaveAutomationEvent() when saveAutomation != null:
return saveAutomation(_that.automation);case DeleteAutomationEvent() when deleteAutomation != null:
return deleteAutomation(_that.id);case UpdateRulesetsEvent() when updateRulesets != null:
return updateRulesets();case ResetRulesetsEvent() when resetRulesets != null:
return resetRulesets();case ExportBackupEvent() when exportBackup != null:
return exportBackup();case ImportBackupEvent() when importBackup != null:
return importBackup();case ClearVaultMessageEvent() when clearMessage != null:
return clearMessage();case _:
  return null;

}
}

}

/// @nodoc


class LoadVaultEvent implements VaultEvent {
  const LoadVaultEvent();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadVaultEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'VaultEvent.load()';
}


}




/// @nodoc


class DeleteHistoryEvent implements VaultEvent {
  const DeleteHistoryEvent(this.id);
  

 final  String id;

/// Create a copy of VaultEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeleteHistoryEventCopyWith<DeleteHistoryEvent> get copyWith => _$DeleteHistoryEventCopyWithImpl<DeleteHistoryEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DeleteHistoryEvent&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'VaultEvent.deleteHistory(id: $id)';
}


}

/// @nodoc
abstract mixin class $DeleteHistoryEventCopyWith<$Res> implements $VaultEventCopyWith<$Res> {
  factory $DeleteHistoryEventCopyWith(DeleteHistoryEvent value, $Res Function(DeleteHistoryEvent) _then) = _$DeleteHistoryEventCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class _$DeleteHistoryEventCopyWithImpl<$Res>
    implements $DeleteHistoryEventCopyWith<$Res> {
  _$DeleteHistoryEventCopyWithImpl(this._self, this._then);

  final DeleteHistoryEvent _self;
  final $Res Function(DeleteHistoryEvent) _then;

/// Create a copy of VaultEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(DeleteHistoryEvent(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class ClearHistoryEvent implements VaultEvent {
  const ClearHistoryEvent();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ClearHistoryEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'VaultEvent.clearHistory()';
}


}




/// @nodoc


class SaveCustomRuleEvent implements VaultEvent {
  const SaveCustomRuleEvent(this.rule);
  

 final  CustomRule rule;

/// Create a copy of VaultEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SaveCustomRuleEventCopyWith<SaveCustomRuleEvent> get copyWith => _$SaveCustomRuleEventCopyWithImpl<SaveCustomRuleEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SaveCustomRuleEvent&&(identical(other.rule, rule) || other.rule == rule));
}


@override
int get hashCode {
    return Object.hash(runtimeType,rule);
}

@override
String toString() {
    return 'VaultEvent.saveCustomRule(rule: $rule)';
}


}

/// @nodoc
abstract mixin class $SaveCustomRuleEventCopyWith<$Res> implements $VaultEventCopyWith<$Res> {
  factory $SaveCustomRuleEventCopyWith(SaveCustomRuleEvent value, $Res Function(SaveCustomRuleEvent) _then) = _$SaveCustomRuleEventCopyWithImpl;
@useResult
$Res call({
 CustomRule rule
});




}
/// @nodoc
class _$SaveCustomRuleEventCopyWithImpl<$Res>
    implements $SaveCustomRuleEventCopyWith<$Res> {
  _$SaveCustomRuleEventCopyWithImpl(this._self, this._then);

  final SaveCustomRuleEvent _self;
  final $Res Function(SaveCustomRuleEvent) _then;

/// Create a copy of VaultEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? rule = null,}) {
  return _then(SaveCustomRuleEvent(
null == rule ? _self.rule : rule // ignore: cast_nullable_to_non_nullable
as CustomRule,
  ));
}


}

/// @nodoc


class DeleteCustomRuleEvent implements VaultEvent {
  const DeleteCustomRuleEvent(this.id);
  

 final  String id;

/// Create a copy of VaultEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeleteCustomRuleEventCopyWith<DeleteCustomRuleEvent> get copyWith => _$DeleteCustomRuleEventCopyWithImpl<DeleteCustomRuleEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DeleteCustomRuleEvent&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'VaultEvent.deleteCustomRule(id: $id)';
}


}

/// @nodoc
abstract mixin class $DeleteCustomRuleEventCopyWith<$Res> implements $VaultEventCopyWith<$Res> {
  factory $DeleteCustomRuleEventCopyWith(DeleteCustomRuleEvent value, $Res Function(DeleteCustomRuleEvent) _then) = _$DeleteCustomRuleEventCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class _$DeleteCustomRuleEventCopyWithImpl<$Res>
    implements $DeleteCustomRuleEventCopyWith<$Res> {
  _$DeleteCustomRuleEventCopyWithImpl(this._self, this._then);

  final DeleteCustomRuleEvent _self;
  final $Res Function(DeleteCustomRuleEvent) _then;

/// Create a copy of VaultEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(DeleteCustomRuleEvent(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class SaveAutomationEvent implements VaultEvent {
  const SaveAutomationEvent(this.automation);
  

 final  DomainAutomation automation;

/// Create a copy of VaultEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SaveAutomationEventCopyWith<SaveAutomationEvent> get copyWith => _$SaveAutomationEventCopyWithImpl<SaveAutomationEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SaveAutomationEvent&&(identical(other.automation, automation) || other.automation == automation));
}


@override
int get hashCode {
    return Object.hash(runtimeType,automation);
}

@override
String toString() {
    return 'VaultEvent.saveAutomation(automation: $automation)';
}


}

/// @nodoc
abstract mixin class $SaveAutomationEventCopyWith<$Res> implements $VaultEventCopyWith<$Res> {
  factory $SaveAutomationEventCopyWith(SaveAutomationEvent value, $Res Function(SaveAutomationEvent) _then) = _$SaveAutomationEventCopyWithImpl;
@useResult
$Res call({
 DomainAutomation automation
});




}
/// @nodoc
class _$SaveAutomationEventCopyWithImpl<$Res>
    implements $SaveAutomationEventCopyWith<$Res> {
  _$SaveAutomationEventCopyWithImpl(this._self, this._then);

  final SaveAutomationEvent _self;
  final $Res Function(SaveAutomationEvent) _then;

/// Create a copy of VaultEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? automation = null,}) {
  return _then(SaveAutomationEvent(
null == automation ? _self.automation : automation // ignore: cast_nullable_to_non_nullable
as DomainAutomation,
  ));
}


}

/// @nodoc


class DeleteAutomationEvent implements VaultEvent {
  const DeleteAutomationEvent(this.id);
  

 final  String id;

/// Create a copy of VaultEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeleteAutomationEventCopyWith<DeleteAutomationEvent> get copyWith => _$DeleteAutomationEventCopyWithImpl<DeleteAutomationEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DeleteAutomationEvent&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'VaultEvent.deleteAutomation(id: $id)';
}


}

/// @nodoc
abstract mixin class $DeleteAutomationEventCopyWith<$Res> implements $VaultEventCopyWith<$Res> {
  factory $DeleteAutomationEventCopyWith(DeleteAutomationEvent value, $Res Function(DeleteAutomationEvent) _then) = _$DeleteAutomationEventCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class _$DeleteAutomationEventCopyWithImpl<$Res>
    implements $DeleteAutomationEventCopyWith<$Res> {
  _$DeleteAutomationEventCopyWithImpl(this._self, this._then);

  final DeleteAutomationEvent _self;
  final $Res Function(DeleteAutomationEvent) _then;

/// Create a copy of VaultEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(DeleteAutomationEvent(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class UpdateRulesetsEvent implements VaultEvent {
  const UpdateRulesetsEvent();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateRulesetsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'VaultEvent.updateRulesets()';
}


}




/// @nodoc


class ResetRulesetsEvent implements VaultEvent {
  const ResetRulesetsEvent();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ResetRulesetsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'VaultEvent.resetRulesets()';
}


}




/// @nodoc


class ExportBackupEvent implements VaultEvent {
  const ExportBackupEvent();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ExportBackupEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'VaultEvent.exportBackup()';
}


}




/// @nodoc


class ImportBackupEvent implements VaultEvent {
  const ImportBackupEvent();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ImportBackupEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'VaultEvent.importBackup()';
}


}




/// @nodoc


class ClearVaultMessageEvent implements VaultEvent {
  const ClearVaultMessageEvent();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ClearVaultMessageEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'VaultEvent.clearMessage()';
}


}




/// @nodoc
mixin _$VaultState {

 StateStatus get status; List<InspectionHistoryEntry> get history; List<CustomRule> get customRules; List<DomainAutomation> get automations; List<HandoffTarget> get installedBrowsers; RulesetCacheInfo? get rulesetCacheInfo; bool get isUpdatingRulesets; bool get isBackingUp; String? get statusMessage;
/// Create a copy of VaultState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VaultStateCopyWith<VaultState> get copyWith => _$VaultStateCopyWithImpl<VaultState>(this as VaultState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as VaultState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VaultState&&(identical(other.status, _this.status) || other.status == _this.status)&&const DeepCollectionEquality().equals(other.history, _this.history)&&const DeepCollectionEquality().equals(other.customRules, _this.customRules)&&const DeepCollectionEquality().equals(other.automations, _this.automations)&&const DeepCollectionEquality().equals(other.installedBrowsers, _this.installedBrowsers)&&(identical(other.rulesetCacheInfo, _this.rulesetCacheInfo) || other.rulesetCacheInfo == _this.rulesetCacheInfo)&&(identical(other.isUpdatingRulesets, _this.isUpdatingRulesets) || other.isUpdatingRulesets == _this.isUpdatingRulesets)&&(identical(other.isBackingUp, _this.isBackingUp) || other.isBackingUp == _this.isBackingUp)&&(identical(other.statusMessage, _this.statusMessage) || other.statusMessage == _this.statusMessage));
}


@override
int get hashCode {
  final _this = this as VaultState;
  return Object.hash(runtimeType,_this.status,const DeepCollectionEquality().hash(_this.history),const DeepCollectionEquality().hash(_this.customRules),const DeepCollectionEquality().hash(_this.automations),const DeepCollectionEquality().hash(_this.installedBrowsers),_this.rulesetCacheInfo,_this.isUpdatingRulesets,_this.isBackingUp,_this.statusMessage);
}

@override
String toString() {
  final _this = this as VaultState;
  return 'VaultState(status: ${_this.status}, history: ${_this.history}, customRules: ${_this.customRules}, automations: ${_this.automations}, installedBrowsers: ${_this.installedBrowsers}, rulesetCacheInfo: ${_this.rulesetCacheInfo}, isUpdatingRulesets: ${_this.isUpdatingRulesets}, isBackingUp: ${_this.isBackingUp}, statusMessage: ${_this.statusMessage})';
}


}

/// @nodoc
abstract mixin class $VaultStateCopyWith<$Res>  {
  factory $VaultStateCopyWith(VaultState value, $Res Function(VaultState) _then) = _$VaultStateCopyWithImpl;
@useResult
$Res call({
 StateStatus status, List<InspectionHistoryEntry> history, List<CustomRule> customRules, List<DomainAutomation> automations, List<HandoffTarget> installedBrowsers, RulesetCacheInfo? rulesetCacheInfo, bool isUpdatingRulesets, bool isBackingUp, String? statusMessage
});




}
/// @nodoc
class _$VaultStateCopyWithImpl<$Res>
    implements $VaultStateCopyWith<$Res> {
  _$VaultStateCopyWithImpl(this._self, this._then);

  final VaultState _self;
  final $Res Function(VaultState) _then;

/// Create a copy of VaultState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? history = null,Object? customRules = null,Object? automations = null,Object? installedBrowsers = null,Object? rulesetCacheInfo = freezed,Object? isUpdatingRulesets = null,Object? isBackingUp = null,Object? statusMessage = freezed,}) {
  return _then(VaultState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as StateStatus,history: null == history ? _self.history : history // ignore: cast_nullable_to_non_nullable
as List<InspectionHistoryEntry>,customRules: null == customRules ? _self.customRules : customRules // ignore: cast_nullable_to_non_nullable
as List<CustomRule>,automations: null == automations ? _self.automations : automations // ignore: cast_nullable_to_non_nullable
as List<DomainAutomation>,installedBrowsers: null == installedBrowsers ? _self.installedBrowsers : installedBrowsers // ignore: cast_nullable_to_non_nullable
as List<HandoffTarget>,rulesetCacheInfo: freezed == rulesetCacheInfo ? _self.rulesetCacheInfo : rulesetCacheInfo // ignore: cast_nullable_to_non_nullable
as RulesetCacheInfo?,isUpdatingRulesets: null == isUpdatingRulesets ? _self.isUpdatingRulesets : isUpdatingRulesets // ignore: cast_nullable_to_non_nullable
as bool,isBackingUp: null == isBackingUp ? _self.isBackingUp : isBackingUp // ignore: cast_nullable_to_non_nullable
as bool,statusMessage: freezed == statusMessage ? _self.statusMessage : statusMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [VaultState].
extension VaultStatePatterns on VaultState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VaultState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VaultState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VaultState value)  $default,){
final _that = this;
switch (_that) {
case _VaultState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VaultState value)?  $default,){
final _that = this;
switch (_that) {
case _VaultState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( StateStatus status,  List<InspectionHistoryEntry> history,  List<CustomRule> customRules,  List<DomainAutomation> automations,  List<HandoffTarget> installedBrowsers,  RulesetCacheInfo? rulesetCacheInfo,  bool isUpdatingRulesets,  bool isBackingUp,  String? statusMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VaultState() when $default != null:
return $default(_that.status,_that.history,_that.customRules,_that.automations,_that.installedBrowsers,_that.rulesetCacheInfo,_that.isUpdatingRulesets,_that.isBackingUp,_that.statusMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( StateStatus status,  List<InspectionHistoryEntry> history,  List<CustomRule> customRules,  List<DomainAutomation> automations,  List<HandoffTarget> installedBrowsers,  RulesetCacheInfo? rulesetCacheInfo,  bool isUpdatingRulesets,  bool isBackingUp,  String? statusMessage)  $default,) {final _that = this;
switch (_that) {
case _VaultState():
return $default(_that.status,_that.history,_that.customRules,_that.automations,_that.installedBrowsers,_that.rulesetCacheInfo,_that.isUpdatingRulesets,_that.isBackingUp,_that.statusMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( StateStatus status,  List<InspectionHistoryEntry> history,  List<CustomRule> customRules,  List<DomainAutomation> automations,  List<HandoffTarget> installedBrowsers,  RulesetCacheInfo? rulesetCacheInfo,  bool isUpdatingRulesets,  bool isBackingUp,  String? statusMessage)?  $default,) {final _that = this;
switch (_that) {
case _VaultState() when $default != null:
return $default(_that.status,_that.history,_that.customRules,_that.automations,_that.installedBrowsers,_that.rulesetCacheInfo,_that.isUpdatingRulesets,_that.isBackingUp,_that.statusMessage);case _:
  return null;

}
}

}

/// @nodoc


class _VaultState implements VaultState {
  const _VaultState({this.status = StateStatus.initial,  List<InspectionHistoryEntry> history = const [],  List<CustomRule> customRules = const [],  List<DomainAutomation> automations = const [],  List<HandoffTarget> installedBrowsers = const [], this.rulesetCacheInfo, this.isUpdatingRulesets = false, this.isBackingUp = false, this.statusMessage}): _history = history,_customRules = customRules,_automations = automations,_installedBrowsers = installedBrowsers;
  

@override@JsonKey() final  StateStatus status;
 final  List<InspectionHistoryEntry> _history;
@override@JsonKey() List<InspectionHistoryEntry> get history {
  if (_history is EqualUnmodifiableListView) return _history;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_history);
}

 final  List<CustomRule> _customRules;
@override@JsonKey() List<CustomRule> get customRules {
  if (_customRules is EqualUnmodifiableListView) return _customRules;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_customRules);
}

 final  List<DomainAutomation> _automations;
@override@JsonKey() List<DomainAutomation> get automations {
  if (_automations is EqualUnmodifiableListView) return _automations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_automations);
}

 final  List<HandoffTarget> _installedBrowsers;
@override@JsonKey() List<HandoffTarget> get installedBrowsers {
  if (_installedBrowsers is EqualUnmodifiableListView) return _installedBrowsers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_installedBrowsers);
}

@override final  RulesetCacheInfo? rulesetCacheInfo;
@override@JsonKey() final  bool isUpdatingRulesets;
@override@JsonKey() final  bool isBackingUp;
@override final  String? statusMessage;

/// Create a copy of VaultState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VaultStateCopyWith<_VaultState> get copyWith => __$VaultStateCopyWithImpl<_VaultState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VaultState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.history, _history)&&const DeepCollectionEquality().equals(other.customRules, _customRules)&&const DeepCollectionEquality().equals(other.automations, _automations)&&const DeepCollectionEquality().equals(other.installedBrowsers, _installedBrowsers)&&(identical(other.rulesetCacheInfo, rulesetCacheInfo) || other.rulesetCacheInfo == rulesetCacheInfo)&&(identical(other.isUpdatingRulesets, isUpdatingRulesets) || other.isUpdatingRulesets == isUpdatingRulesets)&&(identical(other.isBackingUp, isBackingUp) || other.isBackingUp == isBackingUp)&&(identical(other.statusMessage, statusMessage) || other.statusMessage == statusMessage));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,const DeepCollectionEquality().hash(_history),const DeepCollectionEquality().hash(_customRules),const DeepCollectionEquality().hash(_automations),const DeepCollectionEquality().hash(_installedBrowsers),rulesetCacheInfo,isUpdatingRulesets,isBackingUp,statusMessage);
}

@override
String toString() {
    return 'VaultState(status: $status, history: $history, customRules: $customRules, automations: $automations, installedBrowsers: $installedBrowsers, rulesetCacheInfo: $rulesetCacheInfo, isUpdatingRulesets: $isUpdatingRulesets, isBackingUp: $isBackingUp, statusMessage: $statusMessage)';
}


}

/// @nodoc
abstract mixin class _$VaultStateCopyWith<$Res> implements $VaultStateCopyWith<$Res> {
  factory _$VaultStateCopyWith(_VaultState value, $Res Function(_VaultState) _then) = __$VaultStateCopyWithImpl;
@override @useResult
$Res call({
 StateStatus status, List<InspectionHistoryEntry> history, List<CustomRule> customRules, List<DomainAutomation> automations, List<HandoffTarget> installedBrowsers, RulesetCacheInfo? rulesetCacheInfo, bool isUpdatingRulesets, bool isBackingUp, String? statusMessage
});




}
/// @nodoc
class __$VaultStateCopyWithImpl<$Res>
    implements _$VaultStateCopyWith<$Res> {
  __$VaultStateCopyWithImpl(this._self, this._then);

  final _VaultState _self;
  final $Res Function(_VaultState) _then;

/// Create a copy of VaultState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? history = null,Object? customRules = null,Object? automations = null,Object? installedBrowsers = null,Object? rulesetCacheInfo = freezed,Object? isUpdatingRulesets = null,Object? isBackingUp = null,Object? statusMessage = freezed,}) {
  return _then(_VaultState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as StateStatus,history: null == history ? _self._history : history // ignore: cast_nullable_to_non_nullable
as List<InspectionHistoryEntry>,customRules: null == customRules ? _self._customRules : customRules // ignore: cast_nullable_to_non_nullable
as List<CustomRule>,automations: null == automations ? _self._automations : automations // ignore: cast_nullable_to_non_nullable
as List<DomainAutomation>,installedBrowsers: null == installedBrowsers ? _self._installedBrowsers : installedBrowsers // ignore: cast_nullable_to_non_nullable
as List<HandoffTarget>,rulesetCacheInfo: freezed == rulesetCacheInfo ? _self.rulesetCacheInfo : rulesetCacheInfo // ignore: cast_nullable_to_non_nullable
as RulesetCacheInfo?,isUpdatingRulesets: null == isUpdatingRulesets ? _self.isUpdatingRulesets : isUpdatingRulesets // ignore: cast_nullable_to_non_nullable
as bool,isBackingUp: null == isBackingUp ? _self.isBackingUp : isBackingUp // ignore: cast_nullable_to_non_nullable
as bool,statusMessage: freezed == statusMessage ? _self.statusMessage : statusMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
