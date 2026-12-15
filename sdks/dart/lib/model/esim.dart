//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class Esim {
  /// Returns a new [Esim] instance.
  Esim({
    this.id,
    this.iccid,
    this.status,
    this.activation,
    this.withTopUp,
    this.withHotspot,
    this.withDataRoaming,
    this.withDestinationInstall,
    this.withUsageCheck,
    this.esim,
    this.apn,
    this.data,
    this.call,
    this.sms,
    this.notes = const [],
    this.createdAt,
    this.updatedAt,
    this.expiredAt,
    this.requirements,
  });

  /// The eSIM ID (`esimId`).
  String? id;

  String? iccid;

  /// eSIM status, for example `NEW`, `READY`, `INSTALLED`, `REVOKED`, `EXPIRED` or `UNKNOWN`.
  String? status;

  String? activation;

  /// Whether the eSIM supports top-up.
  bool? withTopUp;

  bool? withHotspot;

  bool? withDataRoaming;

  bool? withDestinationInstall;

  /// If `false`, usage check is not supported; find instructions in the `notes` property.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? withUsageCheck;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  EsimProfile? esim;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  Apn? apn;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  EsimDataInfo? data;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  EsimCallInfo? call;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  EsimSmsInfo? sms;

  /// Extra instructions for this eSIM. Show them to your customer.
  List<String> notes;

  /// Unix timestamp (seconds since epoch).
  num? createdAt;

  /// Unix timestamp (seconds since epoch).
  num? updatedAt;

  /// Unix timestamp (seconds since epoch).
  num? expiredAt;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  PackageRequirements? requirements;

  @override
  bool operator ==(Object other) => identical(this, other) || other is Esim &&
    other.id == id &&
    other.iccid == iccid &&
    other.status == status &&
    other.activation == activation &&
    other.withTopUp == withTopUp &&
    other.withHotspot == withHotspot &&
    other.withDataRoaming == withDataRoaming &&
    other.withDestinationInstall == withDestinationInstall &&
    other.withUsageCheck == withUsageCheck &&
    other.esim == esim &&
    other.apn == apn &&
    other.data == data &&
    other.call == call &&
    other.sms == sms &&
    _deepEquality.equals(other.notes, notes) &&
    other.createdAt == createdAt &&
    other.updatedAt == updatedAt &&
    other.expiredAt == expiredAt &&
    other.requirements == requirements;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (id == null ? 0 : id!.hashCode) +
    (iccid == null ? 0 : iccid!.hashCode) +
    (status == null ? 0 : status!.hashCode) +
    (activation == null ? 0 : activation!.hashCode) +
    (withTopUp == null ? 0 : withTopUp!.hashCode) +
    (withHotspot == null ? 0 : withHotspot!.hashCode) +
    (withDataRoaming == null ? 0 : withDataRoaming!.hashCode) +
    (withDestinationInstall == null ? 0 : withDestinationInstall!.hashCode) +
    (withUsageCheck == null ? 0 : withUsageCheck!.hashCode) +
    (esim == null ? 0 : esim!.hashCode) +
    (apn == null ? 0 : apn!.hashCode) +
    (data == null ? 0 : data!.hashCode) +
    (call == null ? 0 : call!.hashCode) +
    (sms == null ? 0 : sms!.hashCode) +
    (notes.hashCode) +
    (createdAt == null ? 0 : createdAt!.hashCode) +
    (updatedAt == null ? 0 : updatedAt!.hashCode) +
    (expiredAt == null ? 0 : expiredAt!.hashCode) +
    (requirements == null ? 0 : requirements!.hashCode);

  @override
  String toString() => 'Esim[id=$id, iccid=$iccid, status=$status, activation=$activation, withTopUp=$withTopUp, withHotspot=$withHotspot, withDataRoaming=$withDataRoaming, withDestinationInstall=$withDestinationInstall, withUsageCheck=$withUsageCheck, esim=$esim, apn=$apn, data=$data, call=$call, sms=$sms, notes=$notes, createdAt=$createdAt, updatedAt=$updatedAt, expiredAt=$expiredAt, requirements=$requirements]';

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
    if (this.activation != null) {
      json[r'activation'] = this.activation;
    } else {
      json[r'activation'] = null;
    }
    if (this.withTopUp != null) {
      json[r'withTopUp'] = this.withTopUp;
    } else {
      json[r'withTopUp'] = null;
    }
    if (this.withHotspot != null) {
      json[r'withHotspot'] = this.withHotspot;
    } else {
      json[r'withHotspot'] = null;
    }
    if (this.withDataRoaming != null) {
      json[r'withDataRoaming'] = this.withDataRoaming;
    } else {
      json[r'withDataRoaming'] = null;
    }
    if (this.withDestinationInstall != null) {
      json[r'withDestinationInstall'] = this.withDestinationInstall;
    } else {
      json[r'withDestinationInstall'] = null;
    }
    if (this.withUsageCheck != null) {
      json[r'withUsageCheck'] = this.withUsageCheck;
    } else {
      json[r'withUsageCheck'] = null;
    }
    if (this.esim != null) {
      json[r'esim'] = this.esim;
    } else {
      json[r'esim'] = null;
    }
    if (this.apn != null) {
      json[r'apn'] = this.apn;
    } else {
      json[r'apn'] = null;
    }
    if (this.data != null) {
      json[r'data'] = this.data;
    } else {
      json[r'data'] = null;
    }
    if (this.call != null) {
      json[r'call'] = this.call;
    } else {
      json[r'call'] = null;
    }
    if (this.sms != null) {
      json[r'sms'] = this.sms;
    } else {
      json[r'sms'] = null;
    }
      json[r'notes'] = this.notes;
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
    if (this.expiredAt != null) {
      json[r'expiredAt'] = this.expiredAt;
    } else {
      json[r'expiredAt'] = null;
    }
    if (this.requirements != null) {
      json[r'requirements'] = this.requirements;
    } else {
      json[r'requirements'] = null;
    }
    return json;
  }

  /// Returns a new [Esim] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static Esim? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "Esim[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "Esim[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return Esim(
        id: mapValueOfType<String>(json, r'id'),
        iccid: mapValueOfType<String>(json, r'iccid'),
        status: mapValueOfType<String>(json, r'status'),
        activation: mapValueOfType<String>(json, r'activation'),
        withTopUp: mapValueOfType<bool>(json, r'withTopUp'),
        withHotspot: mapValueOfType<bool>(json, r'withHotspot'),
        withDataRoaming: mapValueOfType<bool>(json, r'withDataRoaming'),
        withDestinationInstall: mapValueOfType<bool>(json, r'withDestinationInstall'),
        withUsageCheck: mapValueOfType<bool>(json, r'withUsageCheck'),
        esim: EsimProfile.fromJson(json[r'esim']),
        apn: Apn.fromJson(json[r'apn']),
        data: EsimDataInfo.fromJson(json[r'data']),
        call: EsimCallInfo.fromJson(json[r'call']),
        sms: EsimSmsInfo.fromJson(json[r'sms']),
        notes: json[r'notes'] is Iterable
            ? (json[r'notes'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        createdAt: json[r'createdAt'] == null
            ? null
            : num.parse('${json[r'createdAt']}'),
        updatedAt: json[r'updatedAt'] == null
            ? null
            : num.parse('${json[r'updatedAt']}'),
        expiredAt: json[r'expiredAt'] == null
            ? null
            : num.parse('${json[r'expiredAt']}'),
        requirements: PackageRequirements.fromJson(json[r'requirements']),
      );
    }
    return null;
  }

  static List<Esim> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <Esim>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = Esim.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, Esim> mapFromJson(dynamic json) {
    final map = <String, Esim>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = Esim.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of Esim-objects as value to a dart map
  static Map<String, List<Esim>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<Esim>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = Esim.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

