// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_shift_model.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$UserShiftModelCWProxy {
  UserShiftModel id(int? id);

  UserShiftModel userId(int? userId);

  UserShiftModel shiftId(int? shiftId);

  UserShiftModel createdAt(String? createdAt);

  UserShiftModel updatedAt(String? updatedAt);

  UserShiftModel deletedAt(Null deletedAt);

  UserShiftModel user(User? user);

  UserShiftModel shift(Shift? shift);

  UserShiftModel createdAtDateTime(CreatedAtDateTime? createdAtDateTime);

  UserShiftModel updatedAtDateTime(CreatedAtDateTime? updatedAtDateTime);

  UserShiftModel deletedAtDateTime(CreatedAtDateTime? deletedAtDateTime);

  UserShiftModel isCanDelete(bool? isCanDelete);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `UserShiftModel(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// UserShiftModel(...).copyWith(id: 12, name: "My name")
  /// ````
  UserShiftModel call({
    int? id,
    int? userId,
    int? shiftId,
    String? createdAt,
    String? updatedAt,
    Null deletedAt,
    User? user,
    Shift? shift,
    CreatedAtDateTime? createdAtDateTime,
    CreatedAtDateTime? updatedAtDateTime,
    CreatedAtDateTime? deletedAtDateTime,
    bool? isCanDelete,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfUserShiftModel.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfUserShiftModel.copyWith.fieldName(...)`
class _$UserShiftModelCWProxyImpl implements _$UserShiftModelCWProxy {
  const _$UserShiftModelCWProxyImpl(this._value);

  final UserShiftModel _value;

  @override
  UserShiftModel id(int? id) => this(id: id);

  @override
  UserShiftModel userId(int? userId) => this(userId: userId);

  @override
  UserShiftModel shiftId(int? shiftId) => this(shiftId: shiftId);

  @override
  UserShiftModel createdAt(String? createdAt) => this(createdAt: createdAt);

  @override
  UserShiftModel updatedAt(String? updatedAt) => this(updatedAt: updatedAt);

  @override
  UserShiftModel deletedAt(Null deletedAt) => this(deletedAt: deletedAt);

  @override
  UserShiftModel user(User? user) => this(user: user);

  @override
  UserShiftModel shift(Shift? shift) => this(shift: shift);

  @override
  UserShiftModel createdAtDateTime(CreatedAtDateTime? createdAtDateTime) =>
      this(createdAtDateTime: createdAtDateTime);

  @override
  UserShiftModel updatedAtDateTime(CreatedAtDateTime? updatedAtDateTime) =>
      this(updatedAtDateTime: updatedAtDateTime);

  @override
  UserShiftModel deletedAtDateTime(CreatedAtDateTime? deletedAtDateTime) =>
      this(deletedAtDateTime: deletedAtDateTime);

  @override
  UserShiftModel isCanDelete(bool? isCanDelete) =>
      this(isCanDelete: isCanDelete);

  @override

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `UserShiftModel(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// UserShiftModel(...).copyWith(id: 12, name: "My name")
  /// ````
  UserShiftModel call({
    Object? id = const $CopyWithPlaceholder(),
    Object? userId = const $CopyWithPlaceholder(),
    Object? shiftId = const $CopyWithPlaceholder(),
    Object? createdAt = const $CopyWithPlaceholder(),
    Object? updatedAt = const $CopyWithPlaceholder(),
    Object? deletedAt = const $CopyWithPlaceholder(),
    Object? user = const $CopyWithPlaceholder(),
    Object? shift = const $CopyWithPlaceholder(),
    Object? createdAtDateTime = const $CopyWithPlaceholder(),
    Object? updatedAtDateTime = const $CopyWithPlaceholder(),
    Object? deletedAtDateTime = const $CopyWithPlaceholder(),
    Object? isCanDelete = const $CopyWithPlaceholder(),
  }) {
    return UserShiftModel(
      id: id == const $CopyWithPlaceholder()
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as int?,
      userId: userId == const $CopyWithPlaceholder()
          ? _value.userId
          // ignore: cast_nullable_to_non_nullable
          : userId as int?,
      shiftId: shiftId == const $CopyWithPlaceholder()
          ? _value.shiftId
          // ignore: cast_nullable_to_non_nullable
          : shiftId as int?,
      createdAt: createdAt == const $CopyWithPlaceholder()
          ? _value.createdAt
          // ignore: cast_nullable_to_non_nullable
          : createdAt as String?,
      updatedAt: updatedAt == const $CopyWithPlaceholder()
          ? _value.updatedAt
          // ignore: cast_nullable_to_non_nullable
          : updatedAt as String?,
      deletedAt: deletedAt == const $CopyWithPlaceholder()
          ? _value.deletedAt
          // ignore: cast_nullable_to_non_nullable
          : deletedAt as Null,
      user: user == const $CopyWithPlaceholder()
          ? _value.user
          // ignore: cast_nullable_to_non_nullable
          : user as User?,
      shift: shift == const $CopyWithPlaceholder()
          ? _value.shift
          // ignore: cast_nullable_to_non_nullable
          : shift as Shift?,
      createdAtDateTime: createdAtDateTime == const $CopyWithPlaceholder()
          ? _value.createdAtDateTime
          // ignore: cast_nullable_to_non_nullable
          : createdAtDateTime as CreatedAtDateTime?,
      updatedAtDateTime: updatedAtDateTime == const $CopyWithPlaceholder()
          ? _value.updatedAtDateTime
          // ignore: cast_nullable_to_non_nullable
          : updatedAtDateTime as CreatedAtDateTime?,
      deletedAtDateTime: deletedAtDateTime == const $CopyWithPlaceholder()
          ? _value.deletedAtDateTime
          // ignore: cast_nullable_to_non_nullable
          : deletedAtDateTime as CreatedAtDateTime?,
      isCanDelete: isCanDelete == const $CopyWithPlaceholder()
          ? _value.isCanDelete
          // ignore: cast_nullable_to_non_nullable
          : isCanDelete as bool?,
    );
  }
}

extension $UserShiftModelCopyWith on UserShiftModel {
  /// Returns a callable class that can be used as follows: `instanceOfUserShiftModel.copyWith(...)` or like so:`instanceOfUserShiftModel.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$UserShiftModelCWProxy get copyWith => _$UserShiftModelCWProxyImpl(this);
}
