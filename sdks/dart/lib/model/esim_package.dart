//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class EsimPackage {
  /// Returns a new [EsimPackage] instance.
  EsimPackage({
    this.packageId,
    this.package,
    this.plan,
    this.activation,
    this.day,
    this.price,
    this.isUnlimited,
    this.isAPNAutomatic,
    this.apn,
    this.dataAmount,
    this.dataUnit,
    this.callType,
    this.callAmount,
    this.callUnit,
    this.smsType,
    this.smsAmount,
    this.smsUnit,
    this.withSMS,
    this.withCall,
    this.withHotspot,
    this.withDataRoaming,
    this.withDestinationInstall,
    this.withUsageCheck,
    this.withThrottle,
    this.throttle,
    this.requirements,
    this.notes = const [],
    this.isRefundable,
    this.apnUsername,
    this.apnPassword,
    this.ipBreakout,
    this.withTopUp,
    this.socials,
  });

  /// The ID of the eSIM package. Use it when ordering.
  String? packageId;

  /// Display name of the package.
  String? package;

  String? plan;

  String? activation;

  num? day;

  num? price;

  bool? isUnlimited;

  bool? isAPNAutomatic;

  String? apn;

  num? dataAmount;

  String? dataUnit;

  String? callType;

  num? callAmount;

  String? callUnit;

  String? smsType;

  num? smsAmount;

  String? smsUnit;

  bool? withSMS;

  bool? withCall;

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

  /// If `true`, throttling is in effect; find more info in the `throttle` property.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? withThrottle;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  Throttle? throttle;

  PackageRequirements? requirements;

  /// Package notes.
  List<String> notes;

  /// `false` when the package's notes say there is no refund after the eSIM is generated.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? isRefundable;

  /// APN username, empty when none.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? apnUsername;

  /// APN password, empty when none.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? apnPassword;

  /// Country code where the data breaks out to the internet (derived from the APN), for example `GB`.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? ipBreakout;

  /// Whether the eSIM can be topped up later.
  bool? withTopUp;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  EsimPackageSocials? socials;

  @override
  bool operator ==(Object other) => identical(this, other) || other is EsimPackage &&
    other.packageId == packageId &&
    other.package == package &&
    other.plan == plan &&
    other.activation == activation &&
    other.day == day &&
    other.price == price &&
    other.isUnlimited == isUnlimited &&
    other.isAPNAutomatic == isAPNAutomatic &&
    other.apn == apn &&
    other.dataAmount == dataAmount &&
    other.dataUnit == dataUnit &&
    other.callType == callType &&
    other.callAmount == callAmount &&
    other.callUnit == callUnit &&
    other.smsType == smsType &&
    other.smsAmount == smsAmount &&
    other.smsUnit == smsUnit &&
    other.withSMS == withSMS &&
    other.withCall == withCall &&
    other.withHotspot == withHotspot &&
    other.withDataRoaming == withDataRoaming &&
    other.withDestinationInstall == withDestinationInstall &&
    other.withUsageCheck == withUsageCheck &&
    other.withThrottle == withThrottle &&
    other.throttle == throttle &&
    other.requirements == requirements &&
    _deepEquality.equals(other.notes, notes) &&
    other.isRefundable == isRefundable &&
    other.apnUsername == apnUsername &&
    other.apnPassword == apnPassword &&
    other.ipBreakout == ipBreakout &&
    other.withTopUp == withTopUp &&
    other.socials == socials;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (packageId == null ? 0 : packageId!.hashCode) +
    (package == null ? 0 : package!.hashCode) +
    (plan == null ? 0 : plan!.hashCode) +
    (activation == null ? 0 : activation!.hashCode) +
    (day == null ? 0 : day!.hashCode) +
    (price == null ? 0 : price!.hashCode) +
    (isUnlimited == null ? 0 : isUnlimited!.hashCode) +
    (isAPNAutomatic == null ? 0 : isAPNAutomatic!.hashCode) +
    (apn == null ? 0 : apn!.hashCode) +
    (dataAmount == null ? 0 : dataAmount!.hashCode) +
    (dataUnit == null ? 0 : dataUnit!.hashCode) +
    (callType == null ? 0 : callType!.hashCode) +
    (callAmount == null ? 0 : callAmount!.hashCode) +
    (callUnit == null ? 0 : callUnit!.hashCode) +
    (smsType == null ? 0 : smsType!.hashCode) +
    (smsAmount == null ? 0 : smsAmount!.hashCode) +
    (smsUnit == null ? 0 : smsUnit!.hashCode) +
    (withSMS == null ? 0 : withSMS!.hashCode) +
    (withCall == null ? 0 : withCall!.hashCode) +
    (withHotspot == null ? 0 : withHotspot!.hashCode) +
    (withDataRoaming == null ? 0 : withDataRoaming!.hashCode) +
    (withDestinationInstall == null ? 0 : withDestinationInstall!.hashCode) +
    (withUsageCheck == null ? 0 : withUsageCheck!.hashCode) +
    (withThrottle == null ? 0 : withThrottle!.hashCode) +
    (throttle == null ? 0 : throttle!.hashCode) +
    (requirements == null ? 0 : requirements!.hashCode) +
    (notes.hashCode) +
    (isRefundable == null ? 0 : isRefundable!.hashCode) +
    (apnUsername == null ? 0 : apnUsername!.hashCode) +
    (apnPassword == null ? 0 : apnPassword!.hashCode) +
    (ipBreakout == null ? 0 : ipBreakout!.hashCode) +
    (withTopUp == null ? 0 : withTopUp!.hashCode) +
    (socials == null ? 0 : socials!.hashCode);

  @override
  String toString() => 'EsimPackage[packageId=$packageId, package=$package, plan=$plan, activation=$activation, day=$day, price=$price, isUnlimited=$isUnlimited, isAPNAutomatic=$isAPNAutomatic, apn=$apn, dataAmount=$dataAmount, dataUnit=$dataUnit, callType=$callType, callAmount=$callAmount, callUnit=$callUnit, smsType=$smsType, smsAmount=$smsAmount, smsUnit=$smsUnit, withSMS=$withSMS, withCall=$withCall, withHotspot=$withHotspot, withDataRoaming=$withDataRoaming, withDestinationInstall=$withDestinationInstall, withUsageCheck=$withUsageCheck, withThrottle=$withThrottle, throttle=$throttle, requirements=$requirements, notes=$notes, isRefundable=$isRefundable, apnUsername=$apnUsername, apnPassword=$apnPassword, ipBreakout=$ipBreakout, withTopUp=$withTopUp, socials=$socials]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.packageId != null) {
      json[r'packageId'] = this.packageId;
    } else {
      json[r'packageId'] = null;
    }
    if (this.package != null) {
      json[r'package'] = this.package;
    } else {
      json[r'package'] = null;
    }
    if (this.plan != null) {
      json[r'plan'] = this.plan;
    } else {
      json[r'plan'] = null;
    }
    if (this.activation != null) {
      json[r'activation'] = this.activation;
    } else {
      json[r'activation'] = null;
    }
    if (this.day != null) {
      json[r'day'] = this.day;
    } else {
      json[r'day'] = null;
    }
    if (this.price != null) {
      json[r'price'] = this.price;
    } else {
      json[r'price'] = null;
    }
    if (this.isUnlimited != null) {
      json[r'isUnlimited'] = this.isUnlimited;
    } else {
      json[r'isUnlimited'] = null;
    }
    if (this.isAPNAutomatic != null) {
      json[r'isAPNAutomatic'] = this.isAPNAutomatic;
    } else {
      json[r'isAPNAutomatic'] = null;
    }
    if (this.apn != null) {
      json[r'apn'] = this.apn;
    } else {
      json[r'apn'] = null;
    }
    if (this.dataAmount != null) {
      json[r'dataAmount'] = this.dataAmount;
    } else {
      json[r'dataAmount'] = null;
    }
    if (this.dataUnit != null) {
      json[r'dataUnit'] = this.dataUnit;
    } else {
      json[r'dataUnit'] = null;
    }
    if (this.callType != null) {
      json[r'callType'] = this.callType;
    } else {
      json[r'callType'] = null;
    }
    if (this.callAmount != null) {
      json[r'callAmount'] = this.callAmount;
    } else {
      json[r'callAmount'] = null;
    }
    if (this.callUnit != null) {
      json[r'callUnit'] = this.callUnit;
    } else {
      json[r'callUnit'] = null;
    }
    if (this.smsType != null) {
      json[r'smsType'] = this.smsType;
    } else {
      json[r'smsType'] = null;
    }
    if (this.smsAmount != null) {
      json[r'smsAmount'] = this.smsAmount;
    } else {
      json[r'smsAmount'] = null;
    }
    if (this.smsUnit != null) {
      json[r'smsUnit'] = this.smsUnit;
    } else {
      json[r'smsUnit'] = null;
    }
    if (this.withSMS != null) {
      json[r'withSMS'] = this.withSMS;
    } else {
      json[r'withSMS'] = null;
    }
    if (this.withCall != null) {
      json[r'withCall'] = this.withCall;
    } else {
      json[r'withCall'] = null;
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
    if (this.withThrottle != null) {
      json[r'withThrottle'] = this.withThrottle;
    } else {
      json[r'withThrottle'] = null;
    }
    if (this.throttle != null) {
      json[r'throttle'] = this.throttle;
    } else {
      json[r'throttle'] = null;
    }
    if (this.requirements != null) {
      json[r'requirements'] = this.requirements;
    } else {
      json[r'requirements'] = null;
    }
      json[r'notes'] = this.notes;
    if (this.isRefundable != null) {
      json[r'isRefundable'] = this.isRefundable;
    } else {
      json[r'isRefundable'] = null;
    }
    if (this.apnUsername != null) {
      json[r'apnUsername'] = this.apnUsername;
    } else {
      json[r'apnUsername'] = null;
    }
    if (this.apnPassword != null) {
      json[r'apnPassword'] = this.apnPassword;
    } else {
      json[r'apnPassword'] = null;
    }
    if (this.ipBreakout != null) {
      json[r'ipBreakout'] = this.ipBreakout;
    } else {
      json[r'ipBreakout'] = null;
    }
    if (this.withTopUp != null) {
      json[r'withTopUp'] = this.withTopUp;
    } else {
      json[r'withTopUp'] = null;
    }
    if (this.socials != null) {
      json[r'socials'] = this.socials;
    } else {
      json[r'socials'] = null;
    }
    return json;
  }

  /// Returns a new [EsimPackage] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EsimPackage? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "EsimPackage[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "EsimPackage[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EsimPackage(
        packageId: mapValueOfType<String>(json, r'packageId'),
        package: mapValueOfType<String>(json, r'package'),
        plan: mapValueOfType<String>(json, r'plan'),
        activation: mapValueOfType<String>(json, r'activation'),
        day: json[r'day'] == null
            ? null
            : num.parse('${json[r'day']}'),
        price: json[r'price'] == null
            ? null
            : num.parse('${json[r'price']}'),
        isUnlimited: mapValueOfType<bool>(json, r'isUnlimited'),
        isAPNAutomatic: mapValueOfType<bool>(json, r'isAPNAutomatic'),
        apn: mapValueOfType<String>(json, r'apn'),
        dataAmount: json[r'dataAmount'] == null
            ? null
            : num.parse('${json[r'dataAmount']}'),
        dataUnit: mapValueOfType<String>(json, r'dataUnit'),
        callType: mapValueOfType<String>(json, r'callType'),
        callAmount: json[r'callAmount'] == null
            ? null
            : num.parse('${json[r'callAmount']}'),
        callUnit: mapValueOfType<String>(json, r'callUnit'),
        smsType: mapValueOfType<String>(json, r'smsType'),
        smsAmount: json[r'smsAmount'] == null
            ? null
            : num.parse('${json[r'smsAmount']}'),
        smsUnit: mapValueOfType<String>(json, r'smsUnit'),
        withSMS: mapValueOfType<bool>(json, r'withSMS'),
        withCall: mapValueOfType<bool>(json, r'withCall'),
        withHotspot: mapValueOfType<bool>(json, r'withHotspot'),
        withDataRoaming: mapValueOfType<bool>(json, r'withDataRoaming'),
        withDestinationInstall: mapValueOfType<bool>(json, r'withDestinationInstall'),
        withUsageCheck: mapValueOfType<bool>(json, r'withUsageCheck'),
        withThrottle: mapValueOfType<bool>(json, r'withThrottle'),
        throttle: Throttle.fromJson(json[r'throttle']),
        requirements: PackageRequirements.fromJson(json[r'requirements']),
        notes: json[r'notes'] is Iterable
            ? (json[r'notes'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        isRefundable: mapValueOfType<bool>(json, r'isRefundable'),
        apnUsername: mapValueOfType<String>(json, r'apnUsername'),
        apnPassword: mapValueOfType<String>(json, r'apnPassword'),
        ipBreakout: mapValueOfType<String>(json, r'ipBreakout'),
        withTopUp: mapValueOfType<bool>(json, r'withTopUp'),
        socials: EsimPackageSocials.fromJson(json[r'socials']),
      );
    }
    return null;
  }

  static List<EsimPackage> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EsimPackage>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EsimPackage.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EsimPackage> mapFromJson(dynamic json) {
    final map = <String, EsimPackage>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EsimPackage.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EsimPackage-objects as value to a dart map
  static Map<String, List<EsimPackage>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EsimPackage>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EsimPackage.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

