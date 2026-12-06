import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import './secrets.dart';


final groupUrl = WebUri('https://www.facebook.com/groups/$groupId');


/// Paths allowed once logged in. Login pages are handled separately.
const _allowedPaths = [
  '/groups/$groupId',
  '/checkpoint',
  '/two_step_verification',
];

bool isFacebook(Uri u) =>
    u.host == 'facebook.com' || u.host.endsWith('.facebook.com');

bool isAllowed(Uri u) =>
    isFacebook(u) &&
    _allowedPaths.any((p) => u.path == p || u.path.startsWith('$p/'));

/// Hide the top-bar strip that contains an element with this aria-label.
const hideByLabel = ['Search'];

/// Hide the bottom strip that contains an element with exactly this text.
const hideByText = ['Open app'];