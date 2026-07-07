/// Runtime side: the tolerant parsers the generated code calls.
/// Import this in your model files (it also re-exports `json_annotation`).
library;

export 'package:json_annotation/json_annotation.dart';

int? safeInt(Object? v) {
  if (v == null) return null;
  if (v is int) return v;
  if (v is num) return v.toInt();
  if (v is bool) return v ? 1 : 0;
  final s = v.toString().trim();
  return int.tryParse(s) ?? num.tryParse(s)?.toInt();
}

double? safeDouble(Object? v) {
  if (v == null) return null;
  if (v is double) return v;
  if (v is num) return v.toDouble();
  if (v is bool) return v ? 1 : 0;
  return double.tryParse(v.toString().trim());
}

num? safeNum(Object? v) {
  if (v == null) return null;
  if (v is num) return v;
  if (v is bool) return v ? 1 : 0;
  return num.tryParse(v.toString().trim());
}

String? safeString(Object? v) => v?.toString();

bool? safeBool(Object? v) {
  if (v == null) return null;
  if (v is bool) return v;
  if (v is num) return v != 0;
  switch (v.toString().trim().toLowerCase()) {
    case 'true':
    case '1':
    case 'yes':
      return true;
    case 'false':
    case '0':
    case 'no':
      return false;
    default:
      return null;
  }
}

DateTime? safeDateTime(Object? v) {
  if (v == null) return null;
  if (v is DateTime) return v;
  if (v is num) return DateTime.fromMillisecondsSinceEpoch(v.toInt());
  return DateTime.tryParse(v.toString().trim());
}

/// Coerces a decoded JSON object into `Map<String, dynamic>`. Callers guard
/// with `is Map` first; this keeps the `as`/copy out of the generated code.
Map<String, dynamic> asStringMap(Object? v) => Map<String, dynamic>.from(v as Map);

/// Thrown for a non-nullable field whose value is missing/unparseable and that
/// has no `@JsonKey(defaultValue:)`. Fail-fast instead of silently inventing a
/// value. The generated code calls this in the `?? failParse(...)` position.
Never failParse(Object? raw, String type) => throw FormatException(
      'safe_json_serializable: cannot parse required $type from: $raw',
    );
