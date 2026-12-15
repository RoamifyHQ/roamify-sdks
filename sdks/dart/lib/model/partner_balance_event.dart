//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class PartnerBalanceEvent {
  /// Returns a new [PartnerBalanceEvent] instance.
  PartnerBalanceEvent({
    this.eventCategory,
    this.eventType,
    this.data,
  });

  /// For partner events, this is `partner`.
  PartnerBalanceEventEventCategoryEnum? eventCategory;

  /// `low_balance`: your balance fell below the configured threshold. `insufficient_balance`: a transaction was attempted that exceeds your current balance. `top_up`: funds were added to your partner account.
  PartnerBalanceEventEventTypeEnum? eventType;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  PartnerBalanceEventData? data;

  @override
  bool operator ==(Object other) => identical(this, other) || other is PartnerBalanceEvent &&
    other.eventCategory == eventCategory &&
    other.eventType == eventType &&
    other.data == data;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (eventCategory == null ? 0 : eventCategory!.hashCode) +
    (eventType == null ? 0 : eventType!.hashCode) +
    (data == null ? 0 : data!.hashCode);

  @override
  String toString() => 'PartnerBalanceEvent[eventCategory=$eventCategory, eventType=$eventType, data=$data]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.eventCategory != null) {
      json[r'event_category'] = this.eventCategory;
    } else {
      json[r'event_category'] = null;
    }
    if (this.eventType != null) {
      json[r'event_type'] = this.eventType;
    } else {
      json[r'event_type'] = null;
    }
    if (this.data != null) {
      json[r'data'] = this.data;
    } else {
      json[r'data'] = null;
    }
    return json;
  }

  /// Returns a new [PartnerBalanceEvent] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static PartnerBalanceEvent? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "PartnerBalanceEvent[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "PartnerBalanceEvent[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return PartnerBalanceEvent(
        eventCategory: PartnerBalanceEventEventCategoryEnum.fromJson(json[r'event_category']),
        eventType: PartnerBalanceEventEventTypeEnum.fromJson(json[r'event_type']),
        data: PartnerBalanceEventData.fromJson(json[r'data']),
      );
    }
    return null;
  }

  static List<PartnerBalanceEvent> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <PartnerBalanceEvent>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = PartnerBalanceEvent.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, PartnerBalanceEvent> mapFromJson(dynamic json) {
    final map = <String, PartnerBalanceEvent>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = PartnerBalanceEvent.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of PartnerBalanceEvent-objects as value to a dart map
  static Map<String, List<PartnerBalanceEvent>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<PartnerBalanceEvent>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = PartnerBalanceEvent.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

/// For partner events, this is `partner`.
class PartnerBalanceEventEventCategoryEnum {
  /// Instantiate a new enum with the provided [value].
  const PartnerBalanceEventEventCategoryEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const partner = PartnerBalanceEventEventCategoryEnum._(r'partner');

  /// List of all possible values in this [enum][PartnerBalanceEventEventCategoryEnum].
  static const values = <PartnerBalanceEventEventCategoryEnum>[
    partner,
  ];

  static PartnerBalanceEventEventCategoryEnum? fromJson(dynamic value) => PartnerBalanceEventEventCategoryEnumTypeTransformer().decode(value);

  static List<PartnerBalanceEventEventCategoryEnum> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <PartnerBalanceEventEventCategoryEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = PartnerBalanceEventEventCategoryEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [PartnerBalanceEventEventCategoryEnum] to String,
/// and [decode] dynamic data back to [PartnerBalanceEventEventCategoryEnum].
class PartnerBalanceEventEventCategoryEnumTypeTransformer {
  factory PartnerBalanceEventEventCategoryEnumTypeTransformer() => _instance ??= const PartnerBalanceEventEventCategoryEnumTypeTransformer._();

  const PartnerBalanceEventEventCategoryEnumTypeTransformer._();

  String encode(PartnerBalanceEventEventCategoryEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a PartnerBalanceEventEventCategoryEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  PartnerBalanceEventEventCategoryEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'partner': return PartnerBalanceEventEventCategoryEnum.partner;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [PartnerBalanceEventEventCategoryEnumTypeTransformer] instance.
  static PartnerBalanceEventEventCategoryEnumTypeTransformer? _instance;
}


/// `low_balance`: your balance fell below the configured threshold. `insufficient_balance`: a transaction was attempted that exceeds your current balance. `top_up`: funds were added to your partner account.
class PartnerBalanceEventEventTypeEnum {
  /// Instantiate a new enum with the provided [value].
  const PartnerBalanceEventEventTypeEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const lowBalance = PartnerBalanceEventEventTypeEnum._(r'low_balance');
  static const insufficientBalance = PartnerBalanceEventEventTypeEnum._(r'insufficient_balance');
  static const topUp = PartnerBalanceEventEventTypeEnum._(r'top_up');

  /// List of all possible values in this [enum][PartnerBalanceEventEventTypeEnum].
  static const values = <PartnerBalanceEventEventTypeEnum>[
    lowBalance,
    insufficientBalance,
    topUp,
  ];

  static PartnerBalanceEventEventTypeEnum? fromJson(dynamic value) => PartnerBalanceEventEventTypeEnumTypeTransformer().decode(value);

  static List<PartnerBalanceEventEventTypeEnum> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <PartnerBalanceEventEventTypeEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = PartnerBalanceEventEventTypeEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [PartnerBalanceEventEventTypeEnum] to String,
/// and [decode] dynamic data back to [PartnerBalanceEventEventTypeEnum].
class PartnerBalanceEventEventTypeEnumTypeTransformer {
  factory PartnerBalanceEventEventTypeEnumTypeTransformer() => _instance ??= const PartnerBalanceEventEventTypeEnumTypeTransformer._();

  const PartnerBalanceEventEventTypeEnumTypeTransformer._();

  String encode(PartnerBalanceEventEventTypeEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a PartnerBalanceEventEventTypeEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  PartnerBalanceEventEventTypeEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'low_balance': return PartnerBalanceEventEventTypeEnum.lowBalance;
        case r'insufficient_balance': return PartnerBalanceEventEventTypeEnum.insufficientBalance;
        case r'top_up': return PartnerBalanceEventEventTypeEnum.topUp;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [PartnerBalanceEventEventTypeEnumTypeTransformer] instance.
  static PartnerBalanceEventEventTypeEnumTypeTransformer? _instance;
}


