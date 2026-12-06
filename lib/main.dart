import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'config.dart';
import 'inject.dart';
import 'dart:collection';

void main() => runApp(const MaterialApp(home: GroupScreen()));

/// Facebook sets the `c_user` cookie only after a successful login.
Future<bool> _isLoggedIn() async =>
    await CookieManager.instance().getCookie(url: groupUrl, name: 'c_user') !=
    null;

/// Returns true if navigation to [url] is OK. Otherwise sends the user to the group.
Future<bool> _guard(InAppWebViewController c, WebUri? url) async {
  if (url == null) return true;
  final u = url.uriValue;

  if (isAllowed(u)) return true;
  if (isFacebook(u) && !await _isLoggedIn()) return true; // login phase

  debugPrint('BLOCKED: ${u.host}${u.path}');
  if (u.scheme.startsWith('http')) {
    c.loadUrl(urlRequest: URLRequest(url: groupUrl));
  }
  return false;
}

class GroupScreen extends StatelessWidget {
  const GroupScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: InAppWebView(
        initialUrlRequest: URLRequest(url: groupUrl),
        initialSettings: InAppWebViewSettings(
          domStorageEnabled: true,
          useShouldOverrideUrlLoading: true,
        ),
        shouldOverrideUrlLoading: (c, action) async =>
            await _guard(c, action.request.url)
            ? NavigationActionPolicy.ALLOW
            : NavigationActionPolicy.CANCEL,
        onUpdateVisitedHistory: (c, url, _) => _guard(c, url),
        initialUserScripts: UnmodifiableListView([hideUiScript]),
      ),
    ),
  );
}
