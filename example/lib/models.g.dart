// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Address _$AddressFromJson(Map<String, dynamic> json) =>
    Address(city: safeString(json['city']), zip: safeInt(json['zip']));

Map<String, dynamic> _$AddressToJson(Address instance) => <String, dynamic>{
  'city': instance.city,
  'zip': instance.zip,
};

User _$UserFromJson(Map<String, dynamic> json) => User(
  id: safeInt(json['id']),
  count: (safeInt(json['count']) ?? failParse(json['count'], 'int')),
  level: safeInt(json['level']) ?? 99,
  name: (safeString(json['name']) ?? failParse(json['name'], 'String')),
  tag: safeString(json['tag']) ?? '',
  scores: (json['scores'] is List
      ? [for (final e in (json['scores'] as List)) safeInt(e)]
      : null),
  home: (json['home'] is Map
      ? Address.fromJson(asStringMap(json['home']))
      : null),
);

Map<String, dynamic> _$UserToJson(User instance) => <String, dynamic>{
  'id': instance.id,
  'count': instance.count,
  'level': instance.level,
  'name': instance.name,
  'tag': instance.tag,
  'scores': instance.scores,
  'home': instance.home,
};

Team _$TeamFromJson(Map<String, dynamic> json) => Team(
  counts: (json['counts'] is List
      ? [
          for (final e in (json['counts'] as List))
            (safeInt(e) ?? failParse(e, 'int')),
        ]
      : <int>[]),
  members: (json['members'] is List
      ? [
          for (final e in (json['members'] as List))
            (e is Map ? Address.fromJson(asStringMap(e)) : null),
        ]
      : <Address?>[]),
  lead: (json['lead'] is Map
      ? Address.fromJson(asStringMap(json['lead']))
      : failParse(json['lead'], 'Address')),
);

Map<String, dynamic> _$TeamToJson(Team instance) => <String, dynamic>{
  'counts': instance.counts,
  'members': instance.members,
  'lead': instance.lead,
};
