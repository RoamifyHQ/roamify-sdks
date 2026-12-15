//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class EsimStatusEventData {
  /// Returns a new [EsimStatusEventData] instance.
  EsimStatusEventData({
    this.timestamp,
    this.iccid,
    this.esimId,
    this.referenceId,
    this.start,
    this.end,
    this.status,
  });

  /// The time when the event was triggered, in unix timestamp format (seconds since epoch).
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  num? timestamp;

  /// The Integrated Circuit Card Identifier of the eSIM.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? iccid;

  /// The unique identifier of the eSIM.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? esimId;

  /// A custom referenceId provided by the user when creating the order, if applicable.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? referenceId;

  /// The start time of the usage period, in unix timestamp format (seconds since epoch).
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  num? start;

  /// The end time of the usage period, in unix timestamp format (seconds since epoch).
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  num? end;

  /// The status of the eSIM. Possible values include `NEW` (newly generated, not yet installed), `INSTALLED`, `ACTIVATED`, `INACTIVE`, `DELETED`, `REVOKED`, `EXPIRED` and `UNKNOWN`.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? status;

  @override
  bool operator ==(Object other) => identical(this, other) || other is EsimStatusEventData &&
    other.timestamp == timestamp &&
    other.iccid == iccid &&
    other.esimId == esimId &&
    other.referenceId == referenceId &&
    other.start == start &&
    other.end == end &&
    other.status == status;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (timestamp == null ? 0 : timestamp!.hashCode) +
    (iccid == null ? 0 : iccid!.hashCode) +
    (esimId == null ? 0 : esimId!.hashCode) +
    (referenceId == null ? 0 : referenceId!.hashCode) +
    (start == null ? 0 : start!.hashCode) +
    (end == null ? 0 : end!.hashCode) +
    (status == null ? 0 : status!.hashCode);

  @override
  String toString() => 'EsimStatusEventData[timestamp=$timestamp, iccid=$iccid, esimId=$esimId, referenceId=$referenceId, start=$start, end=$end, status=$status]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.timestamp != null) {
      json[r'timestamp'] = this.timestamp;
    } else {
      json[r'timestamp'] = null;
    }
    if (this.iccid != null) {
      json[r'iccid'] = this.iccid;
    } else {
      json[r'iccid'] = null;
    }
    if (this.esimId != null) {
      json[r'esim_id'] = this.esimId;
    } else {
      json[r'esim_id'] = null;
    }
    if (this.referenceId != null) {
      json[r'reference_id'] = this.referenceId;
    } else {
      json[r'reference_id'] = null;
    }
    if (this.start != null) {
      json[r'start'] = this.start;
    } else {
      json[r'start'] = null;
    }
    if (this.end != null) {
      json[r'end'] = this.end;
    } else {
      json[r'end'] = null;
    }
    if (this.status != null) {
      json[r'status'] = this.status;
    } else {
      json[r'status'] = null;
    }
    return json;
  }

  /// Returns a new [EsimStatusEventData] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EsimStatusEventData? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "EsimStatusEventData[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "EsimStatusEventData[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EsimStatusEventData(
        timestamp: num.parse('${json[r'timestamp']}'),
        iccid: mapValueOfType<String>(json, r'iccid'),
        esimId: mapValueOfType<String>(json, r'esim_id'),
        referenceId: mapValueOfType<String>(json, r'reference_id'),
        start: num.parse('${json[r'start']}'),
        end: num.parse('${json[r'end']}'),
        status: mapValueOfType<String>(json, r'status'),
      );
    }
    return null;
  }

  static List<EsimStatusEventData> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EsimStatusEventData>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EsimStatusEventData.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EsimStatusEventData> mapFromJson(dynamic json) {
    final map = <String, EsimStatusEventData>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EsimStatusEventData.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EsimStatusEventData-objects as value to a dart map
  static Map<String, List<EsimStatusEventData>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EsimStatusEventData>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EsimStatusEventData.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

