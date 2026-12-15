//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class EsimUsageEvent {
  /// Returns a new [EsimUsageEvent] instance.
  EsimUsageEvent({
    this.eventCategory,
    this.eventType,
    this.data,
  });

  /// For esim events, this is `esim`.
  EsimUsageEventEventCategoryEnum? eventCategory;

  /// For esim usage events, this is `usage`.
  EsimUsageEventEventTypeEnum? eventType;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  EsimUsageEventData? data;

  @override
  bool operator ==(Object other) => identical(this, other) || other is EsimUsageEvent &&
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
  String toString() => 'EsimUsageEvent[eventCategory=$eventCategory, eventType=$eventType, data=$data]';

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

  /// Returns a new [EsimUsageEvent] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EsimUsageEvent? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "EsimUsageEvent[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "EsimUsageEvent[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EsimUsageEvent(
        eventCategory: EsimUsageEventEventCategoryEnum.fromJson(json[r'event_category']),
        eventType: EsimUsageEventEventTypeEnum.fromJson(json[r'event_type']),
        data: EsimUsageEventData.fromJson(json[r'data']),
      );
    }
    return null;
  }

  static List<EsimUsageEvent> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EsimUsageEvent>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EsimUsageEvent.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EsimUsageEvent> mapFromJson(dynamic json) {
    final map = <String, EsimUsageEvent>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EsimUsageEvent.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EsimUsageEvent-objects as value to a dart map
  static Map<String, List<EsimUsageEvent>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EsimUsageEvent>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EsimUsageEvent.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

/// For esim events, this is `esim`.
class EsimUsageEventEventCategoryEnum {
  /// Instantiate a new enum with the provided [value].
  const EsimUsageEventEventCategoryEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const esim = EsimUsageEventEventCategoryEnum._(r'esim');

  /// List of all possible values in this [enum][EsimUsageEventEventCategoryEnum].
  static const values = <EsimUsageEventEventCategoryEnum>[
    esim,
  ];

  static EsimUsageEventEventCategoryEnum? fromJson(dynamic value) => EsimUsageEventEventCategoryEnumTypeTransformer().decode(value);

  static List<EsimUsageEventEventCategoryEnum> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EsimUsageEventEventCategoryEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EsimUsageEventEventCategoryEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [EsimUsageEventEventCategoryEnum] to String,
/// and [decode] dynamic data back to [EsimUsageEventEventCategoryEnum].
class EsimUsageEventEventCategoryEnumTypeTransformer {
  factory EsimUsageEventEventCategoryEnumTypeTransformer() => _instance ??= const EsimUsageEventEventCategoryEnumTypeTransformer._();

  const EsimUsageEventEventCategoryEnumTypeTransformer._();

  String encode(EsimUsageEventEventCategoryEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a EsimUsageEventEventCategoryEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  EsimUsageEventEventCategoryEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'esim': return EsimUsageEventEventCategoryEnum.esim;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [EsimUsageEventEventCategoryEnumTypeTransformer] instance.
  static EsimUsageEventEventCategoryEnumTypeTransformer? _instance;
}


/// For esim usage events, this is `usage`.
class EsimUsageEventEventTypeEnum {
  /// Instantiate a new enum with the provided [value].
  const EsimUsageEventEventTypeEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const usage = EsimUsageEventEventTypeEnum._(r'usage');

  /// List of all possible values in this [enum][EsimUsageEventEventTypeEnum].
  static const values = <EsimUsageEventEventTypeEnum>[
    usage,
  ];

  static EsimUsageEventEventTypeEnum? fromJson(dynamic value) => EsimUsageEventEventTypeEnumTypeTransformer().decode(value);

  static List<EsimUsageEventEventTypeEnum> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EsimUsageEventEventTypeEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EsimUsageEventEventTypeEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [EsimUsageEventEventTypeEnum] to String,
/// and [decode] dynamic data back to [EsimUsageEventEventTypeEnum].
class EsimUsageEventEventTypeEnumTypeTransformer {
  factory EsimUsageEventEventTypeEnumTypeTransformer() => _instance ??= const EsimUsageEventEventTypeEnumTypeTransformer._();

  const EsimUsageEventEventTypeEnumTypeTransformer._();

  String encode(EsimUsageEventEventTypeEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a EsimUsageEventEventTypeEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  EsimUsageEventEventTypeEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'usage': return EsimUsageEventEventTypeEnum.usage;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [EsimUsageEventEventTypeEnumTypeTransformer] instance.
  static EsimUsageEventEventTypeEnumTypeTransformer? _instance;
}


