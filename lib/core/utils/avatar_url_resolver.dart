import 'package:sparko/core/di/injection_container.dart';
import 'package:sparko/core/network/auth_token_storage.dart';
import 'package:sparko/core/utils/constants.dart';

String? resolveAvatarUrl(String? avatarUrl) {
  final url = avatarUrl?.trim();
  if (url == null || url.isEmpty) {
    return null;
  }
  if (url.startsWith('http')) {
    return url;
  }
  return '${AppConstants.baseUrl}${url.startsWith('/') ? '' : '/'}$url';
}

Map<String, String>? buildAvatarHeaders(String? avatarUrl) {
  final resolvedUrl = resolveAvatarUrl(avatarUrl);
  if (resolvedUrl == null) {
    return null;
  }

  final imageHost = Uri.tryParse(resolvedUrl)?.host;
  final apiHost = Uri.tryParse(AppConstants.baseUrl)?.host;
  if (imageHost == null || apiHost == null || imageHost != apiHost) {
    return null;
  }

  final token = sl<AuthTokenStorage>().accessToken?.trim();
  if (token == null || token.isEmpty) {
    return null;
  }

  return <String, String>{'Authorization': 'Bearer $token'};
}
