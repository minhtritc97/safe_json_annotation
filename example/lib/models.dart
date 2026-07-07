import 'package:safe_json_annotation/safe_json_annotation.dart'; // JsonSerializable + safe* helpers

part 'models.g.dart';

@JsonSerializable()
class Address {
  final String? city;
  final int? zip;
  Address({this.city, this.zip});
  factory Address.fromJson(Map<String, dynamic> json) => _$AddressFromJson(json);
  Map<String, dynamic> toJson() => _$AddressToJson(this);
}

@JsonSerializable()
class User {
  final int? id; // nullable -> null on bad data
  final int count; // non-null, no default -> fail-fast (throw)
  @JsonKey(defaultValue: 99)
  final int level; // non-null WITH default -> falls back to 99
  final String name; // non-null, no default -> fail-fast
  @JsonKey(defaultValue: '')
  final String tag; // non-null WITH default -> falls back to ''
  final List<int?>? scores; // nullable list
  final Address? home; // nested

  User({
    this.id,
    required this.count,
    this.level = 0,
    required this.name,
    this.tag = '',
    this.scores,
    this.home,
  });

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
  Map<String, dynamic> toJson() => _$UserToJson(this);
}
