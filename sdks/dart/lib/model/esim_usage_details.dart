//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class EsimUsageDetails {
  /// Returns a new [EsimUsageDetails] instance.
  EsimUsageDetails({
    this.id,
    this.iccid,
    this.status,
    this.startedAt,
    this.expiredAt,
    this.allowedData,
    this.remainingData,
    this.allowedSms,
    this.remainingSms,
    this.allowedVoice,
    this.remainingVoice,
    this.dataUsages = const [],
  });

  String? id;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? iccid;

  String? status;

  /// Unix timestamp (seconds since epoch).
  num? startedAt;

  /// Unix timestamp (seconds since epoch).
  num? expiredAt;

  num? allowedData;

  num? remainingData;

  num? allowedSms;

  num? remainingSms;

  num? allowedVoice;

  num? remainingVoice;

  /// Data used per day and location.
  List<EsimDataUsage>? dataUsages;

  @override
  bool operator ==(Object other) => identical(this, other) || other is EsimUsageDetails &&
    other.id == id &&
    other.iccid == iccid &&
    other.status == status &&
    other.startedAt == startedAt &&
    other.expiredAt == expiredAt &&
    other.allowedData == allowedData &&
    other.remainingData == remainingData &&
    other.allowedSms == allowedSms &&
    other.remainingSms == remainingSms &&
    other.allowedVoice == allowedVoice &&
    other.remainingVoice == remainingVoice &&
    _deepEquality.equals(other.dataUsages, dataUsages);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (id == null ? 0 : id!.hashCode) +
    (iccid == null ? 0 : iccid!.hashCode) +
    (status == null ? 0 : status!.hashCode) +
    (startedAt == null ? 0 : startedAt!.hashCode) +
    (expiredAt == null ? 0 : expiredAt!.hashCode) +
    (allowedData == null ? 0 : allowedData!.hashCode) +
    (remainingData == null ? 0 : remainingData!.hashCode) +
    (allowedSms == null ? 0 : allowedSms!.hashCode) +
    (remainingSms == null ? 0 : remainingSms!.hashCode) +
    (allowedVoice == null ? 0 : allowedVoice!.hashCode) +
    (remainingVoice == null ? 0 : remainingVoice!.hashCode) +
    (dataUsages == null ? 0 : dataUsages!.hashCode);

  @override
  String toString() => 'EsimUsageDetails[id=$id, iccid=$iccid, status=$status, startedAt=$startedAt, expiredAt=$expiredAt, allowedData=$allowedData, remainingData=$remainingData, allowedSms=$allowedSms, remainingSms=$remainingSms, allowedVoice=$allowedVoice, remainingVoice=$remainingVoice, dataUsages=$dataUsages]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.id != null) {
      json[r'id'] = this.id;
    } else {
      json[r'id'] = null;
    }
    if (this.iccid != null) {
      json[r'iccid'] = this.iccid;
    } else {
      json[r'iccid'] = null;
    }
    if (this.status != null) {
      json[r'status'] = this.status;
    } else {
      json[r'status'] = null;
    }
    if (this.startedAt != null) {
      json[r'startedAt'] = this.startedAt;
    } else {
      json[r'startedAt'] = null;
    }
    if (this.expiredAt != null) {
      json[r'expiredAt'] = this.expiredAt;
    } else {
      json[r'expiredAt'] = null;
    }
    if (this.allowedData != null) {
      json[r'allowedData'] = this.allowedData;
    } else {
      json[r'allowedData'] = null;
    }
    if (this.remainingData != null) {
      json[r'remainingData'] = this.remainingData;
    } else {
      json[r'remainingData'] = null;
    }
    if (this.allowedSms != null) {
      json[r'allowedSms'] = this.allowedSms;
    } else {
      json[r'allowedSms'] = null;
    }
    if (this.remainingSms != null) {
      json[r'remainingSms'] = this.remainingSms;
    } else {
      json[r'remainingSms'] = null;
    }
    if (this.allowedVoice != null) {
      json[r'allowedVoice'] = this.allowedVoice;
    } else {
      json[r'allowedVoice'] = null;
    }
    if (this.remainingVoice != null) {
      json[r'remainingVoice'] = this.remainingVoice;
    } else {
      json[r'remainingVoice'] = null;
    }
    if (this.dataUsages != null) {
      json[r'dataUsages'] = this.dataUsages;
    } else {
      json[r'dataUsages'] = null;
    }
    return json;
  }

  /// Returns a new [EsimUsageDetails] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EsimUsageDetails? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "EsimUsageDetails[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "EsimUsageDetails[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EsimUsageDetails(
        id: mapValueOfType<String>(json, r'id'),
        iccid: mapValueOfType<String>(json, r'iccid'),
        status: mapValueOfType<String>(json, r'status'),
        startedAt: json[r'startedAt'] == null
            ? null
            : num.parse('${json[r'startedAt']}'),
        expiredAt: json[r'expiredAt'] == null
            ? null
            : num.parse('${json[r'expiredAt']}'),
        allowedData: json[r'allowedData'] == null
            ? null
            : num.parse('${json[r'allowedData']}'),
        remainingData: json[r'remainingData'] == null
            ? null
            : num.parse('${json[r'remainingData']}'),
        allowedSms: json[r'allowedSms'] == null
            ? null
            : num.parse('${json[r'allowedSms']}'),
        remainingSms: json[r'remainingSms'] == null
            ? null
            : num.parse('${json[r'remainingSms']}'),
        allowedVoice: json[r'allowedVoice'] == null
            ? null
            : num.parse('${json[r'allowedVoice']}'),
        remainingVoice: json[r'remainingVoice'] == null
            ? null
            : num.parse('${json[r'remainingVoice']}'),
        dataUsages: EsimDataUsage.listFromJson(json[r'dataUsages']),
      );
    }
    return null;
  }

  static List<EsimUsageDetails> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EsimUsageDetails>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EsimUsageDetails.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EsimUsageDetails> mapFromJson(dynamic json) {
    final map = <String, EsimUsageDetails>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EsimUsageDetails.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EsimUsageDetails-objects as value to a dart map
  static Map<String, List<EsimUsageDetails>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EsimUsageDetails>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EsimUsageDetails.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

