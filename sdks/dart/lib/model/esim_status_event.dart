//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class EsimStatusEvent {
  /// Returns a new [EsimStatusEvent] instance.
  EsimStatusEvent({
    this.eventCategory,
    this.eventType,
    this.data,
  });

  /// For esim events, this is `esim`.
  EsimStatusEventEventCategoryEnum? eventCategory;

  /// For esim status events, this is `status`.
  EsimStatusEventEventTypeEnum? eventType;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  EsimStatusEventData? data;

  @override
  bool operator ==(Object other) => identical(this, other) || other is EsimStatusEvent &&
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
  String toString() => 'EsimStatusEvent[eventCategory=$eventCategory, eventType=$eventType, data=$data]';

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

  /// Returns a new [EsimStatusEvent] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EsimStatusEvent? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "EsimStatusEvent[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "EsimStatusEvent[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EsimStatusEvent(
        eventCategory: EsimStatusEventEventCategoryEnum.fromJson(json[r'event_category']),
        eventType: EsimStatusEventEventTypeEnum.fromJson(json[r'event_type']),
        data: EsimStatusEventData.fromJson(json[r'data']),
      );
    }
    return null;
  }

  static List<EsimStatusEvent> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EsimStatusEvent>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EsimStatusEvent.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EsimStatusEvent> mapFromJson(dynamic json) {
    final map = <String, EsimStatusEvent>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EsimStatusEvent.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EsimStatusEvent-objects as value to a dart map
  static Map<String, List<EsimStatusEvent>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EsimStatusEvent>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EsimStatusEvent.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

/// For esim events, this is `esim`.
class EsimStatusEventEventCategoryEnum {
  /// Instantiate a new enum with the provided [value].
  const EsimStatusEventEventCategoryEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const esim = EsimStatusEventEventCategoryEnum._(r'esim');

  /// List of all possible values in this [enum][EsimStatusEventEventCategoryEnum].
  static const values = <EsimStatusEventEventCategoryEnum>[
    esim,
  ];

  static EsimStatusEventEventCategoryEnum? fromJson(dynamic value) => EsimStatusEventEventCategoryEnumTypeTransformer().decode(value);

  static List<EsimStatusEventEventCategoryEnum> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EsimStatusEventEventCategoryEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EsimStatusEventEventCategoryEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [EsimStatusEventEventCategoryEnum] to String,
/// and [decode] dynamic data back to [EsimStatusEventEventCategoryEnum].
class EsimStatusEventEventCategoryEnumTypeTransformer {
  factory EsimStatusEventEventCategoryEnumTypeTransformer() => _instance ??= const EsimStatusEventEventCategoryEnumTypeTransformer._();

  const EsimStatusEventEventCategoryEnumTypeTransformer._();

  String encode(EsimStatusEventEventCategoryEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a EsimStatusEventEventCategoryEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  EsimStatusEventEventCategoryEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'esim': return EsimStatusEventEventCategoryEnum.esim;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [EsimStatusEventEventCategoryEnumTypeTransformer] instance.
  static EsimStatusEventEventCategoryEnumTypeTransformer? _instance;
}


/// For esim status events, this is `status`.
class EsimStatusEventEventTypeEnum {
  /// Instantiate a new enum with the provided [value].
  const EsimStatusEventEventTypeEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const status = EsimStatusEventEventTypeEnum._(r'status');

  /// List of all possible values in this [enum][EsimStatusEventEventTypeEnum].
  static const values = <EsimStatusEventEventTypeEnum>[
    status,
  ];

  static EsimStatusEventEventTypeEnum? fromJson(dynamic value) => EsimStatusEventEventTypeEnumTypeTransformer().decode(value);

  static List<EsimStatusEventEventTypeEnum> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EsimStatusEventEventTypeEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EsimStatusEventEventTypeEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [EsimStatusEventEventTypeEnum] to String,
/// and [decode] dynamic data back to [EsimStatusEventEventTypeEnum].
class EsimStatusEventEventTypeEnumTypeTransformer {
  factory EsimStatusEventEventTypeEnumTypeTransformer() => _instance ??= const EsimStatusEventEventTypeEnumTypeTransformer._();

  const EsimStatusEventEventTypeEnumTypeTransformer._();

  String encode(EsimStatusEventEventTypeEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a EsimStatusEventEventTypeEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  EsimStatusEventEventTypeEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'status': return EsimStatusEventEventTypeEnum.status;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [EsimStatusEventEventTypeEnumTypeTransformer] instance.
  static EsimStatusEventEventTypeEnumTypeTransformer? _instance;
}


