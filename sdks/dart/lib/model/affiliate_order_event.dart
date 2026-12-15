//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class AffiliateOrderEvent {
  /// Returns a new [AffiliateOrderEvent] instance.
  AffiliateOrderEvent({
    this.eventCategory,
    this.eventType,
    this.data,
  });

  /// For affiliate events, this is `affiliate`.
  AffiliateOrderEventEventCategoryEnum? eventCategory;

  /// For affiliate order events, this is `order`.
  AffiliateOrderEventEventTypeEnum? eventType;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  AffiliateOrderEventData? data;

  @override
  bool operator ==(Object other) => identical(this, other) || other is AffiliateOrderEvent &&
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
  String toString() => 'AffiliateOrderEvent[eventCategory=$eventCategory, eventType=$eventType, data=$data]';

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

  /// Returns a new [AffiliateOrderEvent] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static AffiliateOrderEvent? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "AffiliateOrderEvent[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "AffiliateOrderEvent[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return AffiliateOrderEvent(
        eventCategory: AffiliateOrderEventEventCategoryEnum.fromJson(json[r'event_category']),
        eventType: AffiliateOrderEventEventTypeEnum.fromJson(json[r'event_type']),
        data: AffiliateOrderEventData.fromJson(json[r'data']),
      );
    }
    return null;
  }

  static List<AffiliateOrderEvent> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <AffiliateOrderEvent>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = AffiliateOrderEvent.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, AffiliateOrderEvent> mapFromJson(dynamic json) {
    final map = <String, AffiliateOrderEvent>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = AffiliateOrderEvent.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of AffiliateOrderEvent-objects as value to a dart map
  static Map<String, List<AffiliateOrderEvent>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<AffiliateOrderEvent>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = AffiliateOrderEvent.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

/// For affiliate events, this is `affiliate`.
class AffiliateOrderEventEventCategoryEnum {
  /// Instantiate a new enum with the provided [value].
  const AffiliateOrderEventEventCategoryEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const affiliate = AffiliateOrderEventEventCategoryEnum._(r'affiliate');

  /// List of all possible values in this [enum][AffiliateOrderEventEventCategoryEnum].
  static const values = <AffiliateOrderEventEventCategoryEnum>[
    affiliate,
  ];

  static AffiliateOrderEventEventCategoryEnum? fromJson(dynamic value) => AffiliateOrderEventEventCategoryEnumTypeTransformer().decode(value);

  static List<AffiliateOrderEventEventCategoryEnum> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <AffiliateOrderEventEventCategoryEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = AffiliateOrderEventEventCategoryEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [AffiliateOrderEventEventCategoryEnum] to String,
/// and [decode] dynamic data back to [AffiliateOrderEventEventCategoryEnum].
class AffiliateOrderEventEventCategoryEnumTypeTransformer {
  factory AffiliateOrderEventEventCategoryEnumTypeTransformer() => _instance ??= const AffiliateOrderEventEventCategoryEnumTypeTransformer._();

  const AffiliateOrderEventEventCategoryEnumTypeTransformer._();

  String encode(AffiliateOrderEventEventCategoryEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a AffiliateOrderEventEventCategoryEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  AffiliateOrderEventEventCategoryEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'affiliate': return AffiliateOrderEventEventCategoryEnum.affiliate;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [AffiliateOrderEventEventCategoryEnumTypeTransformer] instance.
  static AffiliateOrderEventEventCategoryEnumTypeTransformer? _instance;
}


/// For affiliate order events, this is `order`.
class AffiliateOrderEventEventTypeEnum {
  /// Instantiate a new enum with the provided [value].
  const AffiliateOrderEventEventTypeEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const order = AffiliateOrderEventEventTypeEnum._(r'order');

  /// List of all possible values in this [enum][AffiliateOrderEventEventTypeEnum].
  static const values = <AffiliateOrderEventEventTypeEnum>[
    order,
  ];

  static AffiliateOrderEventEventTypeEnum? fromJson(dynamic value) => AffiliateOrderEventEventTypeEnumTypeTransformer().decode(value);

  static List<AffiliateOrderEventEventTypeEnum> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <AffiliateOrderEventEventTypeEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = AffiliateOrderEventEventTypeEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [AffiliateOrderEventEventTypeEnum] to String,
/// and [decode] dynamic data back to [AffiliateOrderEventEventTypeEnum].
class AffiliateOrderEventEventTypeEnumTypeTransformer {
  factory AffiliateOrderEventEventTypeEnumTypeTransformer() => _instance ??= const AffiliateOrderEventEventTypeEnumTypeTransformer._();

  const AffiliateOrderEventEventTypeEnumTypeTransformer._();

  String encode(AffiliateOrderEventEventTypeEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a AffiliateOrderEventEventTypeEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  AffiliateOrderEventEventTypeEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'order': return AffiliateOrderEventEventTypeEnum.order;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [AffiliateOrderEventEventTypeEnumTypeTransformer] instance.
  static AffiliateOrderEventEventTypeEnumTypeTransformer? _instance;
}


