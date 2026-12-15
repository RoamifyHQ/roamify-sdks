//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class RefundEvent {
  /// Returns a new [RefundEvent] instance.
  RefundEvent({
    this.eventId,
    this.eventCategory,
    this.eventType,
    this.data,
  });

  /// A stable identifier of this event, in the form `rfd_{refund_id}_{event_type}`. It is the same every time the same event is delivered; use it to drop duplicates.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? eventId;

  /// For refund events, this is `refund`.
  RefundEventEventCategoryEnum? eventCategory;

  /// `refunded`: the request was approved and the refund is complete. `rejected`: the request was rejected.
  RefundEventEventTypeEnum? eventType;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  RefundEventData? data;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RefundEvent &&
    other.eventId == eventId &&
    other.eventCategory == eventCategory &&
    other.eventType == eventType &&
    other.data == data;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (eventId == null ? 0 : eventId!.hashCode) +
    (eventCategory == null ? 0 : eventCategory!.hashCode) +
    (eventType == null ? 0 : eventType!.hashCode) +
    (data == null ? 0 : data!.hashCode);

  @override
  String toString() => 'RefundEvent[eventId=$eventId, eventCategory=$eventCategory, eventType=$eventType, data=$data]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.eventId != null) {
      json[r'event_id'] = this.eventId;
    } else {
      json[r'event_id'] = null;
    }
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

  /// Returns a new [RefundEvent] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RefundEvent? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "RefundEvent[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "RefundEvent[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RefundEvent(
        eventId: mapValueOfType<String>(json, r'event_id'),
        eventCategory: RefundEventEventCategoryEnum.fromJson(json[r'event_category']),
        eventType: RefundEventEventTypeEnum.fromJson(json[r'event_type']),
        data: RefundEventData.fromJson(json[r'data']),
      );
    }
    return null;
  }

  static List<RefundEvent> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RefundEvent>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RefundEvent.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RefundEvent> mapFromJson(dynamic json) {
    final map = <String, RefundEvent>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RefundEvent.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RefundEvent-objects as value to a dart map
  static Map<String, List<RefundEvent>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RefundEvent>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RefundEvent.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

/// For refund events, this is `refund`.
class RefundEventEventCategoryEnum {
  /// Instantiate a new enum with the provided [value].
  const RefundEventEventCategoryEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const refund = RefundEventEventCategoryEnum._(r'refund');

  /// List of all possible values in this [enum][RefundEventEventCategoryEnum].
  static const values = <RefundEventEventCategoryEnum>[
    refund,
  ];

  static RefundEventEventCategoryEnum? fromJson(dynamic value) => RefundEventEventCategoryEnumTypeTransformer().decode(value);

  static List<RefundEventEventCategoryEnum> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RefundEventEventCategoryEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RefundEventEventCategoryEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [RefundEventEventCategoryEnum] to String,
/// and [decode] dynamic data back to [RefundEventEventCategoryEnum].
class RefundEventEventCategoryEnumTypeTransformer {
  factory RefundEventEventCategoryEnumTypeTransformer() => _instance ??= const RefundEventEventCategoryEnumTypeTransformer._();

  const RefundEventEventCategoryEnumTypeTransformer._();

  String encode(RefundEventEventCategoryEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a RefundEventEventCategoryEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  RefundEventEventCategoryEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'refund': return RefundEventEventCategoryEnum.refund;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [RefundEventEventCategoryEnumTypeTransformer] instance.
  static RefundEventEventCategoryEnumTypeTransformer? _instance;
}


/// `refunded`: the request was approved and the refund is complete. `rejected`: the request was rejected.
class RefundEventEventTypeEnum {
  /// Instantiate a new enum with the provided [value].
  const RefundEventEventTypeEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const refunded = RefundEventEventTypeEnum._(r'refunded');
  static const rejected = RefundEventEventTypeEnum._(r'rejected');

  /// List of all possible values in this [enum][RefundEventEventTypeEnum].
  static const values = <RefundEventEventTypeEnum>[
    refunded,
    rejected,
  ];

  static RefundEventEventTypeEnum? fromJson(dynamic value) => RefundEventEventTypeEnumTypeTransformer().decode(value);

  static List<RefundEventEventTypeEnum> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RefundEventEventTypeEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RefundEventEventTypeEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [RefundEventEventTypeEnum] to String,
/// and [decode] dynamic data back to [RefundEventEventTypeEnum].
class RefundEventEventTypeEnumTypeTransformer {
  factory RefundEventEventTypeEnumTypeTransformer() => _instance ??= const RefundEventEventTypeEnumTypeTransformer._();

  const RefundEventEventTypeEnumTypeTransformer._();

  String encode(RefundEventEventTypeEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a RefundEventEventTypeEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  RefundEventEventTypeEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'refunded': return RefundEventEventTypeEnum.refunded;
        case r'rejected': return RefundEventEventTypeEnum.rejected;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [RefundEventEventTypeEnumTypeTransformer] instance.
  static RefundEventEventTypeEnumTypeTransformer? _instance;
}


