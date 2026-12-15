//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class TopUpPackage {
  /// Returns a new [TopUpPackage] instance.
  TopUpPackage({
    this.packageId,
    this.package,
    this.plan,
    this.activation,
    this.day,
    this.price,
    this.withHotspot,
    this.withDataRoaming,
    this.withDestinationInstall,
    this.withUsageCheck,
    this.apn,
    this.data,
    this.call,
    this.sms,
    this.notes = const [],
    this.withTopUp,
    this.requirements,
  });

  /// Use it as `packageId` on `POST /api/esim/order/topup`.
  String? packageId;

  String? package;

  String? plan;

  String? activation;

  num? day;

  num? price;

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
  Apn? apn;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  TopUpPackageData? data;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  TopUpPackageCall? call;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  TopUpPackageSms? sms;

  List<String> notes;

  bool? withTopUp;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  PackageRequirements? requirements;

  @override
  bool operator ==(Object other) => identical(this, other) || other is TopUpPackage &&
    other.packageId == packageId &&
    other.package == package &&
    other.plan == plan &&
    other.activation == activation &&
    other.day == day &&
    other.price == price &&
    other.withHotspot == withHotspot &&
    other.withDataRoaming == withDataRoaming &&
    other.withDestinationInstall == withDestinationInstall &&
    other.withUsageCheck == withUsageCheck &&
    other.apn == apn &&
    other.data == data &&
    other.call == call &&
    other.sms == sms &&
    _deepEquality.equals(other.notes, notes) &&
    other.withTopUp == withTopUp &&
    other.requirements == requirements;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (packageId == null ? 0 : packageId!.hashCode) +
    (package == null ? 0 : package!.hashCode) +
    (plan == null ? 0 : plan!.hashCode) +
    (activation == null ? 0 : activation!.hashCode) +
    (day == null ? 0 : day!.hashCode) +
    (price == null ? 0 : price!.hashCode) +
    (withHotspot == null ? 0 : withHotspot!.hashCode) +
    (withDataRoaming == null ? 0 : withDataRoaming!.hashCode) +
    (withDestinationInstall == null ? 0 : withDestinationInstall!.hashCode) +
    (withUsageCheck == null ? 0 : withUsageCheck!.hashCode) +
    (apn == null ? 0 : apn!.hashCode) +
    (data == null ? 0 : data!.hashCode) +
    (call == null ? 0 : call!.hashCode) +
    (sms == null ? 0 : sms!.hashCode) +
    (notes.hashCode) +
    (withTopUp == null ? 0 : withTopUp!.hashCode) +
    (requirements == null ? 0 : requirements!.hashCode);

  @override
  String toString() => 'TopUpPackage[packageId=$packageId, package=$package, plan=$plan, activation=$activation, day=$day, price=$price, withHotspot=$withHotspot, withDataRoaming=$withDataRoaming, withDestinationInstall=$withDestinationInstall, withUsageCheck=$withUsageCheck, apn=$apn, data=$data, call=$call, sms=$sms, notes=$notes, withTopUp=$withTopUp, requirements=$requirements]';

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
    if (this.withTopUp != null) {
      json[r'withTopUp'] = this.withTopUp;
    } else {
      json[r'withTopUp'] = null;
    }
    if (this.requirements != null) {
      json[r'requirements'] = this.requirements;
    } else {
      json[r'requirements'] = null;
    }
    return json;
  }

  /// Returns a new [TopUpPackage] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static TopUpPackage? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "TopUpPackage[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "TopUpPackage[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return TopUpPackage(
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
        withHotspot: mapValueOfType<bool>(json, r'withHotspot'),
        withDataRoaming: mapValueOfType<bool>(json, r'withDataRoaming'),
        withDestinationInstall: mapValueOfType<bool>(json, r'withDestinationInstall'),
        withUsageCheck: mapValueOfType<bool>(json, r'withUsageCheck'),
        apn: Apn.fromJson(json[r'apn']),
        data: TopUpPackageData.fromJson(json[r'data']),
        call: TopUpPackageCall.fromJson(json[r'call']),
        sms: TopUpPackageSms.fromJson(json[r'sms']),
        notes: json[r'notes'] is Iterable
            ? (json[r'notes'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        withTopUp: mapValueOfType<bool>(json, r'withTopUp'),
        requirements: PackageRequirements.fromJson(json[r'requirements']),
      );
    }
    return null;
  }

  static List<TopUpPackage> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <TopUpPackage>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = TopUpPackage.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, TopUpPackage> mapFromJson(dynamic json) {
    final map = <String, TopUpPackage>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = TopUpPackage.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of TopUpPackage-objects as value to a dart map
  static Map<String, List<TopUpPackage>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<TopUpPackage>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = TopUpPackage.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

