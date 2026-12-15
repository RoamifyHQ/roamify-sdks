//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class EsimProfile {
  /// Returns a new [EsimProfile] instance.
  EsimProfile({
    this.lpaCode,
    this.smdpAddress,
    this.activationCode,
    this.qrCodeUrl,
    this.pin,
    this.puk,
    this.number,
    this.iosQuickInstall,
    this.androidQuickInstall,
    this.status,
  });

  String? lpaCode;

  String? smdpAddress;

  String? activationCode;

  String? qrCodeUrl;

  String? pin;

  String? puk;

  String? number;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? iosQuickInstall;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? androidQuickInstall;

  /// Profile status; `PENDING` while it is still being generated.
  String? status;

  @override
  bool operator ==(Object other) => identical(this, other) || other is EsimProfile &&
    other.lpaCode == lpaCode &&
    other.smdpAddress == smdpAddress &&
    other.activationCode == activationCode &&
    other.qrCodeUrl == qrCodeUrl &&
    other.pin == pin &&
    other.puk == puk &&
    other.number == number &&
    other.iosQuickInstall == iosQuickInstall &&
    other.androidQuickInstall == androidQuickInstall &&
    other.status == status;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (lpaCode == null ? 0 : lpaCode!.hashCode) +
    (smdpAddress == null ? 0 : smdpAddress!.hashCode) +
    (activationCode == null ? 0 : activationCode!.hashCode) +
    (qrCodeUrl == null ? 0 : qrCodeUrl!.hashCode) +
    (pin == null ? 0 : pin!.hashCode) +
    (puk == null ? 0 : puk!.hashCode) +
    (number == null ? 0 : number!.hashCode) +
    (iosQuickInstall == null ? 0 : iosQuickInstall!.hashCode) +
    (androidQuickInstall == null ? 0 : androidQuickInstall!.hashCode) +
    (status == null ? 0 : status!.hashCode);

  @override
  String toString() => 'EsimProfile[lpaCode=$lpaCode, smdpAddress=$smdpAddress, activationCode=$activationCode, qrCodeUrl=$qrCodeUrl, pin=$pin, puk=$puk, number=$number, iosQuickInstall=$iosQuickInstall, androidQuickInstall=$androidQuickInstall, status=$status]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.lpaCode != null) {
      json[r'lpaCode'] = this.lpaCode;
    } else {
      json[r'lpaCode'] = null;
    }
    if (this.smdpAddress != null) {
      json[r'smdpAddress'] = this.smdpAddress;
    } else {
      json[r'smdpAddress'] = null;
    }
    if (this.activationCode != null) {
      json[r'activationCode'] = this.activationCode;
    } else {
      json[r'activationCode'] = null;
    }
    if (this.qrCodeUrl != null) {
      json[r'qrCodeUrl'] = this.qrCodeUrl;
    } else {
      json[r'qrCodeUrl'] = null;
    }
    if (this.pin != null) {
      json[r'pin'] = this.pin;
    } else {
      json[r'pin'] = null;
    }
    if (this.puk != null) {
      json[r'puk'] = this.puk;
    } else {
      json[r'puk'] = null;
    }
    if (this.number != null) {
      json[r'number'] = this.number;
    } else {
      json[r'number'] = null;
    }
    if (this.iosQuickInstall != null) {
      json[r'iosQuickInstall'] = this.iosQuickInstall;
    } else {
      json[r'iosQuickInstall'] = null;
    }
    if (this.androidQuickInstall != null) {
      json[r'androidQuickInstall'] = this.androidQuickInstall;
    } else {
      json[r'androidQuickInstall'] = null;
    }
    if (this.status != null) {
      json[r'status'] = this.status;
    } else {
      json[r'status'] = null;
    }
    return json;
  }

  /// Returns a new [EsimProfile] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EsimProfile? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "EsimProfile[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "EsimProfile[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EsimProfile(
        lpaCode: mapValueOfType<String>(json, r'lpaCode'),
        smdpAddress: mapValueOfType<String>(json, r'smdpAddress'),
        activationCode: mapValueOfType<String>(json, r'activationCode'),
        qrCodeUrl: mapValueOfType<String>(json, r'qrCodeUrl'),
        pin: mapValueOfType<String>(json, r'pin'),
        puk: mapValueOfType<String>(json, r'puk'),
        number: mapValueOfType<String>(json, r'number'),
        iosQuickInstall: mapValueOfType<String>(json, r'iosQuickInstall'),
        androidQuickInstall: mapValueOfType<String>(json, r'androidQuickInstall'),
        status: mapValueOfType<String>(json, r'status'),
      );
    }
    return null;
  }

  static List<EsimProfile> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EsimProfile>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EsimProfile.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EsimProfile> mapFromJson(dynamic json) {
    final map = <String, EsimProfile>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EsimProfile.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EsimProfile-objects as value to a dart map
  static Map<String, List<EsimProfile>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EsimProfile>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EsimProfile.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

