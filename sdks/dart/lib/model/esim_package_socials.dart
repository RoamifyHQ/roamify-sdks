//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of roamify.api;

class EsimPackageSocials {
  /// Returns a new [EsimPackageSocials] instance.
  EsimPackageSocials({
    this.tikTok,
    this.facebook,
    this.x,
    this.snapchat,
    this.google,
    this.telegram,
    this.chatgpt,
    this.gemini,
    this.claude,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  SocialAppAvailability? tikTok;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  SocialAppAvailability? facebook;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  SocialAppAvailability? x;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  SocialAppAvailability? snapchat;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  SocialAppAvailability? google;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  SocialAppAvailability? telegram;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  SocialAppAvailability? chatgpt;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  SocialAppAvailability? gemini;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  SocialAppAvailability? claude;

  @override
  bool operator ==(Object other) => identical(this, other) || other is EsimPackageSocials &&
    other.tikTok == tikTok &&
    other.facebook == facebook &&
    other.x == x &&
    other.snapchat == snapchat &&
    other.google == google &&
    other.telegram == telegram &&
    other.chatgpt == chatgpt &&
    other.gemini == gemini &&
    other.claude == claude;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (tikTok == null ? 0 : tikTok!.hashCode) +
    (facebook == null ? 0 : facebook!.hashCode) +
    (x == null ? 0 : x!.hashCode) +
    (snapchat == null ? 0 : snapchat!.hashCode) +
    (google == null ? 0 : google!.hashCode) +
    (telegram == null ? 0 : telegram!.hashCode) +
    (chatgpt == null ? 0 : chatgpt!.hashCode) +
    (gemini == null ? 0 : gemini!.hashCode) +
    (claude == null ? 0 : claude!.hashCode);

  @override
  String toString() => 'EsimPackageSocials[tikTok=$tikTok, facebook=$facebook, x=$x, snapchat=$snapchat, google=$google, telegram=$telegram, chatgpt=$chatgpt, gemini=$gemini, claude=$claude]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.tikTok != null) {
      json[r'tikTok'] = this.tikTok;
    } else {
      json[r'tikTok'] = null;
    }
    if (this.facebook != null) {
      json[r'facebook'] = this.facebook;
    } else {
      json[r'facebook'] = null;
    }
    if (this.x != null) {
      json[r'x'] = this.x;
    } else {
      json[r'x'] = null;
    }
    if (this.snapchat != null) {
      json[r'snapchat'] = this.snapchat;
    } else {
      json[r'snapchat'] = null;
    }
    if (this.google != null) {
      json[r'google'] = this.google;
    } else {
      json[r'google'] = null;
    }
    if (this.telegram != null) {
      json[r'telegram'] = this.telegram;
    } else {
      json[r'telegram'] = null;
    }
    if (this.chatgpt != null) {
      json[r'chatgpt'] = this.chatgpt;
    } else {
      json[r'chatgpt'] = null;
    }
    if (this.gemini != null) {
      json[r'gemini'] = this.gemini;
    } else {
      json[r'gemini'] = null;
    }
    if (this.claude != null) {
      json[r'claude'] = this.claude;
    } else {
      json[r'claude'] = null;
    }
    return json;
  }

  /// Returns a new [EsimPackageSocials] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EsimPackageSocials? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "EsimPackageSocials[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "EsimPackageSocials[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EsimPackageSocials(
        tikTok: SocialAppAvailability.fromJson(json[r'tikTok']),
        facebook: SocialAppAvailability.fromJson(json[r'facebook']),
        x: SocialAppAvailability.fromJson(json[r'x']),
        snapchat: SocialAppAvailability.fromJson(json[r'snapchat']),
        google: SocialAppAvailability.fromJson(json[r'google']),
        telegram: SocialAppAvailability.fromJson(json[r'telegram']),
        chatgpt: SocialAppAvailability.fromJson(json[r'chatgpt']),
        gemini: SocialAppAvailability.fromJson(json[r'gemini']),
        claude: SocialAppAvailability.fromJson(json[r'claude']),
      );
    }
    return null;
  }

  static List<EsimPackageSocials> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EsimPackageSocials>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EsimPackageSocials.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EsimPackageSocials> mapFromJson(dynamic json) {
    final map = <String, EsimPackageSocials>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EsimPackageSocials.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EsimPackageSocials-objects as value to a dart map
  static Map<String, List<EsimPackageSocials>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EsimPackageSocials>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EsimPackageSocials.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

