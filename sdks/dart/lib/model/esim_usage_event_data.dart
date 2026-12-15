//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class EsimUsageEventData {
  /// Returns a new [EsimUsageEventData] instance.
  EsimUsageEventData({
    this.timestamp,
    this.iccid,
    this.esimId,
    this.referenceId,
    this.start,
    this.end,
    this.status,
    this.packageId,
    this.packageName,
    this.dataUnits,
    this.voiceUnits,
    this.smsUnits,
    this.usageData,
    this.usageList = const [],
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

  /// The unique identifier of the eSIM package.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? packageId;

  /// The name of the eSIM package.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? packageName;

  /// The units used for data allocation, typically `MB`.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? dataUnits;

  /// The units used for voice allocation, typically `minutes`.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? voiceUnits;

  /// The units used for SMS allocation, typically `sms`.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? smsUnits;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  EsimUsageEventDataUsageData? usageData;

  /// Usage records.
  List<EsimUsageEventDataUsageListInner> usageList;

  @override
  bool operator ==(Object other) => identical(this, other) || other is EsimUsageEventData &&
    other.timestamp == timestamp &&
    other.iccid == iccid &&
    other.esimId == esimId &&
    other.referenceId == referenceId &&
    other.start == start &&
    other.end == end &&
    other.status == status &&
    other.packageId == packageId &&
    other.packageName == packageName &&
    other.dataUnits == dataUnits &&
    other.voiceUnits == voiceUnits &&
    other.smsUnits == smsUnits &&
    other.usageData == usageData &&
    _deepEquality.equals(other.usageList, usageList);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (timestamp == null ? 0 : timestamp!.hashCode) +
    (iccid == null ? 0 : iccid!.hashCode) +
    (esimId == null ? 0 : esimId!.hashCode) +
    (referenceId == null ? 0 : referenceId!.hashCode) +
    (start == null ? 0 : start!.hashCode) +
    (end == null ? 0 : end!.hashCode) +
    (status == null ? 0 : status!.hashCode) +
    (packageId == null ? 0 : packageId!.hashCode) +
    (packageName == null ? 0 : packageName!.hashCode) +
    (dataUnits == null ? 0 : dataUnits!.hashCode) +
    (voiceUnits == null ? 0 : voiceUnits!.hashCode) +
    (smsUnits == null ? 0 : smsUnits!.hashCode) +
    (usageData == null ? 0 : usageData!.hashCode) +
    (usageList.hashCode);

  @override
  String toString() => 'EsimUsageEventData[timestamp=$timestamp, iccid=$iccid, esimId=$esimId, referenceId=$referenceId, start=$start, end=$end, status=$status, packageId=$packageId, packageName=$packageName, dataUnits=$dataUnits, voiceUnits=$voiceUnits, smsUnits=$smsUnits, usageData=$usageData, usageList=$usageList]';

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
    if (this.packageId != null) {
      json[r'package_id'] = this.packageId;
    } else {
      json[r'package_id'] = null;
    }
    if (this.packageName != null) {
      json[r'package_name'] = this.packageName;
    } else {
      json[r'package_name'] = null;
    }
    if (this.dataUnits != null) {
      json[r'data_units'] = this.dataUnits;
    } else {
      json[r'data_units'] = null;
    }
    if (this.voiceUnits != null) {
      json[r'voice_units'] = this.voiceUnits;
    } else {
      json[r'voice_units'] = null;
    }
    if (this.smsUnits != null) {
      json[r'sms_units'] = this.smsUnits;
    } else {
      json[r'sms_units'] = null;
    }
    if (this.usageData != null) {
      json[r'usage_data'] = this.usageData;
    } else {
      json[r'usage_data'] = null;
    }
      json[r'usage_list'] = this.usageList;
    return json;
  }

  /// Returns a new [EsimUsageEventData] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EsimUsageEventData? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "EsimUsageEventData[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "EsimUsageEventData[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EsimUsageEventData(
        timestamp: num.parse('${json[r'timestamp']}'),
        iccid: mapValueOfType<String>(json, r'iccid'),
        esimId: mapValueOfType<String>(json, r'esim_id'),
        referenceId: mapValueOfType<String>(json, r'reference_id'),
        start: num.parse('${json[r'start']}'),
        end: num.parse('${json[r'end']}'),
        status: mapValueOfType<String>(json, r'status'),
        packageId: mapValueOfType<String>(json, r'package_id'),
        packageName: mapValueOfType<String>(json, r'package_name'),
        dataUnits: mapValueOfType<String>(json, r'data_units'),
        voiceUnits: mapValueOfType<String>(json, r'voice_units'),
        smsUnits: mapValueOfType<String>(json, r'sms_units'),
        usageData: EsimUsageEventDataUsageData.fromJson(json[r'usage_data']),
        usageList: EsimUsageEventDataUsageListInner.listFromJson(json[r'usage_list']),
      );
    }
    return null;
  }

  static List<EsimUsageEventData> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EsimUsageEventData>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EsimUsageEventData.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EsimUsageEventData> mapFromJson(dynamic json) {
    final map = <String, EsimUsageEventData>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EsimUsageEventData.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EsimUsageEventData-objects as value to a dart map
  static Map<String, List<EsimUsageEventData>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EsimUsageEventData>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EsimUsageEventData.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

