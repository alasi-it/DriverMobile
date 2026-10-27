import 'dart:convert';

class JwtHelper {
  static Map<String, dynamic>? decodePayload(String? token) {
    if (token == null || token.isEmpty) return null;
    final parts = token.split('.');
    if (parts.length != 3) return null;
    try {
      final payload = utf8.decode(
        base64Url.decode(base64Url.normalize(parts[1])),
      );
      final decoded = jsonDecode(payload);
      return decoded is Map<String, dynamic> ? decoded : null;
    } catch (_) {
      return null;
    }
  }

  static bool hasRole(String? token, String role) {
    final claim = decodePayload(token)?['role'];
    if (claim is String) return claim == role;
    if (claim is List) return claim.contains(role);
    return false;
  }

  /// The claim arrives as a string ("true"/"false").
  static bool isFirstLogin(String? token) {
    final claim = decodePayload(token)?['isFirstLogin'];
    return claim == true || claim?.toString().toLowerCase() == 'true';
  }
}
