// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'motivational_model.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$MotivationalCWProxy {
  Motivational id(int? id);

  Motivational word(String? word);

  Motivational createdAt(String? createdAt);

  Motivational updatedAt(String? updatedAt);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `Motivational(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// Motivational(...).copyWith(id: 12, name: "My name")
  /// ````
  Motivational call({
    int? id,
    String? word,
    String? createdAt,
    String? updatedAt,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfMotivational.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfMotivational.copyWith.fieldName(...)`
class _$MotivationalCWProxyImpl implements _$MotivationalCWProxy {
  const _$MotivationalCWProxyImpl(this._value);

  final Motivational _value;

  @override
  Motivational id(int? id) => this(id: id);

  @override
  Motivational word(String? word) => this(word: word);

  @override
  Motivational createdAt(String? createdAt) => this(createdAt: createdAt);

  @override
  Motivational updatedAt(String? updatedAt) => this(updatedAt: updatedAt);

  @override

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `Motivational(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// Motivational(...).copyWith(id: 12, name: "My name")
  /// ````
  Motivational call({
    Object? id = const $CopyWithPlaceholder(),
    Object? word = const $CopyWithPlaceholder(),
    Object? createdAt = const $CopyWithPlaceholder(),
    Object? updatedAt = const $CopyWithPlaceholder(),
  }) {
    return Motivational(
      id: id == const $CopyWithPlaceholder()
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as int?,
      word: word == const $CopyWithPlaceholder()
          ? _value.word
          // ignore: cast_nullable_to_non_nullable
          : word as String?,
      createdAt: createdAt == const $CopyWithPlaceholder()
          ? _value.createdAt
          // ignore: cast_nullable_to_non_nullable
          : createdAt as String?,
      updatedAt: updatedAt == const $CopyWithPlaceholder()
          ? _value.updatedAt
          // ignore: cast_nullable_to_non_nullable
          : updatedAt as String?,
    );
  }
}

extension $MotivationalCopyWith on Motivational {
  /// Returns a callable class that can be used as follows: `instanceOfMotivational.copyWith(...)` or like so:`instanceOfMotivational.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$MotivationalCWProxy get copyWith => _$MotivationalCWProxyImpl(this);
}
