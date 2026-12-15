//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class EsimLink {
  /// Returns a new [EsimLink] instance.
  EsimLink({
    this.iccid,
    this.esimId,
    this.link,
    this.whatsappLink,
    this.key,
    this.accessCode,
    this.createdAt,
    this.updatedAt,
  });

  String? iccid;

  String? esimId;

  /// The eSIMs Link URL to share with your customer.
  String? link;

  /// A WhatsApp message URL containing the link and access code.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? whatsappLink;

  String? key;

  /// Access code the customer needs to open the link.
  String? accessCode;

  /// Unix timestamp (seconds since epoch).
  num? createdAt;

  /// Unix timestamp (seconds since epoch).
  num? updatedAt;

  @override
  bool operator ==(Object other) => identical(this, other) || other is EsimLink &&
    other.iccid == iccid &&
    other.esimId == esimId &&
    other.link == link &&
    other.whatsappLink == whatsappLink &&
    other.key == key &&
    other.accessCode == accessCode &&
    other.createdAt == createdAt &&
    other.updatedAt == updatedAt;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (iccid == null ? 0 : iccid!.hashCode) +
    (esimId == null ? 0 : esimId!.hashCode) +
    (link == null ? 0 : link!.hashCode) +
    (whatsappLink == null ? 0 : whatsappLink!.hashCode) +
    (key == null ? 0 : key!.hashCode) +
    (accessCode == null ? 0 : accessCode!.hashCode) +
    (createdAt == null ? 0 : createdAt!.hashCode) +
    (updatedAt == null ? 0 : updatedAt!.hashCode);

  @override
  String toString() => 'EsimLink[iccid=$iccid, esimId=$esimId, link=$link, whatsappLink=$whatsappLink, key=$key, accessCode=$accessCode, createdAt=$createdAt, updatedAt=$updatedAt]';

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
    if (this.link != null) {
      json[r'link'] = this.link;
    } else {
      json[r'link'] = null;
    }
    if (this.whatsappLink != null) {
      json[r'whatsappLink'] = this.whatsappLink;
    } else {
      json[r'whatsappLink'] = null;
    }
    if (this.key != null) {
      json[r'key'] = this.key;
    } else {
      json[r'key'] = null;
    }
    if (this.accessCode != null) {
      json[r'accessCode'] = this.accessCode;
    } else {
      json[r'accessCode'] = null;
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
    return json;
  }

  /// Returns a new [EsimLink] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EsimLink? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "EsimLink[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "EsimLink[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EsimLink(
        iccid: mapValueOfType<String>(json, r'iccid'),
        esimId: mapValueOfType<String>(json, r'esimId'),
        link: mapValueOfType<String>(json, r'link'),
        whatsappLink: mapValueOfType<String>(json, r'whatsappLink'),
        key: mapValueOfType<String>(json, r'key'),
        accessCode: mapValueOfType<String>(json, r'accessCode'),
        createdAt: json[r'createdAt'] == null
            ? null
            : num.parse('${json[r'createdAt']}'),
        updatedAt: json[r'updatedAt'] == null
            ? null
            : num.parse('${json[r'updatedAt']}'),
      );
    }
    return null;
  }

  static List<EsimLink> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EsimLink>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EsimLink.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EsimLink> mapFromJson(dynamic json) {
    final map = <String, EsimLink>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EsimLink.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EsimLink-objects as value to a dart map
  static Map<String, List<EsimLink>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EsimLink>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EsimLink.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

