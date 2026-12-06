import 'dart:convert';

String decodeDbText(String raw) {
  if (raw.startsWith('[') && raw.endsWith(']')) {
    try {
      final decoded = jsonDecode(raw);
      if (decoded is List) {
        return decoded.whereType<String>().join(', ');
      }
    } catch (_) {}
  }
  return raw;
}

Map<String, dynamic> decodeDbMap(String raw) {
  if (raw.isEmpty || raw == '{}') return {};
  try {
    final decoded = jsonDecode(raw);
    if (decoded is Map<String, dynamic>) return decoded;
    if (decoded is Map) return Map<String, dynamic>.from(decoded);
  } catch (_) {}
  return {};
}

List<String> decodeDbStringList(String raw) {
  try {
    final decoded = jsonDecode(raw);
    if (decoded is List) {
      return decoded.whereType<String>().toList();
    }
  } catch (_) {}
  return [];
}
