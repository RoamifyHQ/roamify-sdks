//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class EsimEvents {
  /// Returns a new [EsimEvents] instance.
  EsimEvents({
    this.iccid,
    this.esimId,
    this.referenceId,
    this.events = const [],
    this.locations = const [],
    this.createdAt,
    this.updatedAt,
    this.status,
    this.message,
    this.data = const [],
  });

  String? iccid;

  String? esimId;

  String? referenceId;

  /// Lifecycle events of the eSIM.
  List<EsimEvent> events;

  /// Location records, newest first.
  List<EsimLocation> locations;

  num? createdAt;

  num? updatedAt;

  /// Only when no events are found: `success`.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? status;

  /// Only when no events are found: `No events found`.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? message;

  /// Only when no events are found: an empty array.
  List<Object> data;

  @override
  bool operator ==(Object other) => identical(this, other) || other is EsimEvents &&
    other.iccid == iccid &&
    other.esimId == esimId &&
    other.referenceId == referenceId &&
    _deepEquality.equals(other.events, events) &&
    _deepEquality.equals(other.locations, locations) &&
    other.createdAt == createdAt &&
    other.updatedAt == updatedAt &&
    other.status == status &&
    other.message == message &&
    _deepEquality.equals(other.data, data);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (iccid == null ? 0 : iccid!.hashCode) +
    (esimId == null ? 0 : esimId!.hashCode) +
    (referenceId == null ? 0 : referenceId!.hashCode) +
    (events.hashCode) +
    (locations.hashCode) +
    (createdAt == null ? 0 : createdAt!.hashCode) +
    (updatedAt == null ? 0 : updatedAt!.hashCode) +
    (status == null ? 0 : status!.hashCode) +
    (message == null ? 0 : message!.hashCode) +
    (data.hashCode);

  @override
  String toString() => 'EsimEvents[iccid=$iccid, esimId=$esimId, referenceId=$referenceId, events=$events, locations=$locations, createdAt=$createdAt, updatedAt=$updatedAt, status=$status, message=$message, data=$data]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.iccid != null) {
      json[r'iccid'] = this.iccid;
    } else {
      json[r'iccid'] = null;
    }
    if (this.esimId != null) {
      json[r'esimId'] = this.esimId;
    } else {
      json[r'esimId'] = null;
    }
    if (this.referenceId != null) {
      json[r'referenceId'] = this.referenceId;
    } else {
      json[r'referenceId'] = null;
    }
      json[r'events'] = this.events;
      json[r'locations'] = this.locations;
    if (this.createdAt != null) {
      json[r'createdAt'] = this.createdAt;
    } else {
      json[r'createdAt'] = null;
    }
    if (this.updatedAt != null) {
      json[r'updatedAt'] = this.updatedAt;
    } else {
      json[r'updatedAt'] = null;
    }
    if (this.status != null) {
      json[r'status'] = this.status;
    } else {
      json[r'status'] = null;
    }
    if (this.message != null) {
      json[r'message'] = this.message;
    } else {
      json[r'message'] = null;
    }
      json[r'data'] = this.data;
    return json;
  }

  /// Returns a new [EsimEvents] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EsimEvents? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "EsimEvents[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "EsimEvents[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EsimEvents(
        iccid: mapValueOfType<String>(json, r'iccid'),
        esimId: mapValueOfType<String>(json, r'esimId'),
        referenceId: mapValueOfType<String>(json, r'referenceId'),
        events: EsimEvent.listFromJson(json[r'events']),
        locations: EsimLocation.listFromJson(json[r'locations']),
        createdAt: json[r'createdAt'] == null
            ? null
            : num.parse('${json[r'createdAt']}'),
        updatedAt: json[r'updatedAt'] == null
            ? null
            : num.parse('${json[r'updatedAt']}'),
        status: mapValueOfType<String>(json, r'status'),
        message: mapValueOfType<String>(json, r'message'),
        data: json[r'data'] is Iterable
            ? (json[r'data'] as Iterable).cast<Object>().toList(growable: false)
            : const [],
      );
    }
    return null;
  }

  static List<EsimEvents> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EsimEvents>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EsimEvents.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EsimEvents> mapFromJson(dynamic json) {
    final map = <String, EsimEvents>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EsimEvents.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EsimEvents-objects as value to a dart map
  static Map<String, List<EsimEvents>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EsimEvents>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EsimEvents.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

