//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class InsurancePolicy {
  /// Returns a new [InsurancePolicy] instance.
  InsurancePolicy({
    this.policyId,
    this.orderId,
    this.packageId,
    this.package,
    this.countryName,
    this.type,
    this.status,
    this.startDate,
    this.endDate,
    this.insurerName,
    this.requirements,
    this.coverage,
    this.policy,
    this.createdAt,
    this.updatedAt,
    this.expiredAt,
  });

  /// The ID of the policy.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? policyId;

  /// The ID of the order the policy was reserved through.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? orderId;

  /// The ID of the insurance package.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? packageId;

  /// The display name of the package.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? package;

  /// The country the policy is associated with.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? countryName;

  /// The service type. Always `insurance`.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? type;

  /// Policy status: `NEW`, `PENDING`, `ISSUED`, `ACTIVE`, `EXPIRED`, `CANCELLED`, `REQUIRE_ACTION` or `UNKNOWN`.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? status;

  /// The coverage start date, `DD/MM/YYYY`.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? startDate;

  /// The coverage end date, `DD/MM/YYYY`.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? endDate;

  /// The insured traveller's full name.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? insurerName;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  InsuranceRequirements? requirements;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  InsurancePolicyCoverage? coverage;

  InsurancePolicyDocument? policy;

  /// The Unix timestamp of when the policy was reserved.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  num? createdAt;

  /// The Unix timestamp of when the policy was last updated.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  num? updatedAt;

  /// The Unix timestamp of when coverage expires, or `-1` if not applicable. `-1` when not set.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  num? expiredAt;

  @override
  bool operator ==(Object other) => identical(this, other) || other is InsurancePolicy &&
    other.policyId == policyId &&
    other.orderId == orderId &&
    other.packageId == packageId &&
    other.package == package &&
    other.countryName == countryName &&
    other.type == type &&
    other.status == status &&
    other.startDate == startDate &&
    other.endDate == endDate &&
    other.insurerName == insurerName &&
    other.requirements == requirements &&
    other.coverage == coverage &&
    other.policy == policy &&
    other.createdAt == createdAt &&
    other.updatedAt == updatedAt &&
    other.expiredAt == expiredAt;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (policyId == null ? 0 : policyId!.hashCode) +
    (orderId == null ? 0 : orderId!.hashCode) +
    (packageId == null ? 0 : packageId!.hashCode) +
    (package == null ? 0 : package!.hashCode) +
    (countryName == null ? 0 : countryName!.hashCode) +
    (type == null ? 0 : type!.hashCode) +
    (status == null ? 0 : status!.hashCode) +
    (startDate == null ? 0 : startDate!.hashCode) +
    (endDate == null ? 0 : endDate!.hashCode) +
    (insurerName == null ? 0 : insurerName!.hashCode) +
    (requirements == null ? 0 : requirements!.hashCode) +
    (coverage == null ? 0 : coverage!.hashCode) +
    (policy == null ? 0 : policy!.hashCode) +
    (createdAt == null ? 0 : createdAt!.hashCode) +
    (updatedAt == null ? 0 : updatedAt!.hashCode) +
    (expiredAt == null ? 0 : expiredAt!.hashCode);

  @override
  String toString() => 'InsurancePolicy[policyId=$policyId, orderId=$orderId, packageId=$packageId, package=$package, countryName=$countryName, type=$type, status=$status, startDate=$startDate, endDate=$endDate, insurerName=$insurerName, requirements=$requirements, coverage=$coverage, policy=$policy, createdAt=$createdAt, updatedAt=$updatedAt, expiredAt=$expiredAt]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.policyId != null) {
      json[r'policyId'] = this.policyId;
    } else {
      json[r'policyId'] = null;
    }
    if (this.orderId != null) {
      json[r'orderId'] = this.orderId;
    } else {
      json[r'orderId'] = null;
    }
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
    if (this.countryName != null) {
      json[r'countryName'] = this.countryName;
    } else {
      json[r'countryName'] = null;
    }
    if (this.type != null) {
      json[r'type'] = this.type;
    } else {
      json[r'type'] = null;
    }
    if (this.status != null) {
      json[r'status'] = this.status;
    } else {
      json[r'status'] = null;
    }
    if (this.startDate != null) {
      json[r'startDate'] = this.startDate;
    } else {
      json[r'startDate'] = null;
    }
    if (this.endDate != null) {
      json[r'endDate'] = this.endDate;
    } else {
      json[r'endDate'] = null;
    }
    if (this.insurerName != null) {
      json[r'insurerName'] = this.insurerName;
    } else {
      json[r'insurerName'] = null;
    }
    if (this.requirements != null) {
      json[r'requirements'] = this.requirements;
    } else {
      json[r'requirements'] = null;
    }
    if (this.coverage != null) {
      json[r'coverage'] = this.coverage;
    } else {
      json[r'coverage'] = null;
    }
    if (this.policy != null) {
      json[r'policy'] = this.policy;
    } else {
      json[r'policy'] = null;
    }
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
    return json;
  }

  /// Returns a new [InsurancePolicy] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static InsurancePolicy? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "InsurancePolicy[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "InsurancePolicy[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return InsurancePolicy(
        policyId: mapValueOfType<String>(json, r'policyId'),
        orderId: mapValueOfType<String>(json, r'orderId'),
        packageId: mapValueOfType<String>(json, r'packageId'),
        package: mapValueOfType<String>(json, r'package'),
        countryName: mapValueOfType<String>(json, r'countryName'),
        type: mapValueOfType<String>(json, r'type'),
        status: mapValueOfType<String>(json, r'status'),
        startDate: mapValueOfType<String>(json, r'startDate'),
        endDate: mapValueOfType<String>(json, r'endDate'),
        insurerName: mapValueOfType<String>(json, r'insurerName'),
        requirements: InsuranceRequirements.fromJson(json[r'requirements']),
        coverage: InsurancePolicyCoverage.fromJson(json[r'coverage']),
        policy: InsurancePolicyDocument.fromJson(json[r'policy']),
        createdAt: num.parse('${json[r'createdAt']}'),
        updatedAt: num.parse('${json[r'updatedAt']}'),
        expiredAt: num.parse('${json[r'expiredAt']}'),
      );
    }
    return null;
  }

  static List<InsurancePolicy> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <InsurancePolicy>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = InsurancePolicy.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, InsurancePolicy> mapFromJson(dynamic json) {
    final map = <String, InsurancePolicy>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = InsurancePolicy.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of InsurancePolicy-objects as value to a dart map
  static Map<String, List<InsurancePolicy>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<InsurancePolicy>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = InsurancePolicy.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

