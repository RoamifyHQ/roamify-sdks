//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class EsimEvent {
  /// Returns a new [EsimEvent] instance.
  EsimEvent({
    this.iccid,
    this.eid,
    this.status,
    this.timeStamp,
    this.dateTime,
  });

  String? iccid;

  String? eid;

  String? status;

  /// Unix timestamp (seconds since epoch).
  num? timeStamp;

  String? dateTime;

  @override
  bool operator ==(Object other) => identical(this, other) || other is EsimEvent &&
    other.iccid == iccid &&
    other.eid == eid &&
    other.status == status &&
    other.timeStamp == timeStamp &&
    other.dateTime == dateTime;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (iccid == null ? 0 : iccid!.hashCode) +
    (eid == null ? 0 : eid!.hashCode) +
    (status == null ? 0 : status!.hashCode) +
    (timeStamp == null ? 0 : timeStamp!.hashCode) +
    (dateTime == null ? 0 : dateTime!.hashCode);

  @override
  String toString() => 'EsimEvent[iccid=$iccid, eid=$eid, status=$status, timeStamp=$timeStamp, dateTime=$dateTime]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.iccid != null) {
      json[r'iccid'] = this.iccid;
    } else {
      json[r'iccid'] = null;
    }
    if (this.eid != null) {
      json[r'eid'] = this.eid;
    } else {
      json[r'eid'] = null;
    }
    if (this.status != null) {
      json[r'status'] = this.status;
    } else {
      json[r'status'] = null;
    }
    if (this.timeStamp != null) {
      json[r'timeStamp'] = this.timeStamp;
    } else {
      json[r'timeStamp'] = null;
    }
    if (this.dateTime != null) {
      json[r'dateTime'] = this.dateTime;
    } else {
      json[r'dateTime'] = null;
    }
    return json;
  }

  /// Returns a new [EsimEvent] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EsimEvent? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "EsimEvent[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "EsimEvent[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EsimEvent(
        iccid: mapValueOfType<String>(json, r'iccid'),
        eid: mapValueOfType<String>(json, r'eid'),
        status: mapValueOfType<String>(json, r'status'),
        timeStamp: json[r'timeStamp'] == null
            ? null
            : num.parse('${json[r'timeStamp']}'),
        dateTime: mapValueOfType<String>(json, r'dateTime'),
      );
    }
    return null;
  }

  static List<EsimEvent> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EsimEvent>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EsimEvent.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EsimEvent> mapFromJson(dynamic json) {
    final map = <String, EsimEvent>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EsimEvent.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EsimEvent-objects as value to a dart map
  static Map<String, List<EsimEvent>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EsimEvent>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EsimEvent.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

