import 'dart:convert';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'config.dart';

/// Runs before the page renders and keeps hiding UI strips as Facebook re-renders.
final hideUiScript = UserScript(
  injectionTime: UserScriptInjectionTime.AT_DOCUMENT_START,
  source: 'const LABELS=${jsonEncode(hideByLabel)}, TEXTS=${jsonEncode(hideByText)};'
      '$_hideJs',
);

// Raw string (r'''): Dart won't try to interpret anything inside it.
const _hideJs = r'''
  // Climb from el to the highest parent that is a full-width, short strip.
  const strip = el => {
    let best = null;
    for (let e = el; e && e !== document.body; e = e.parentElement) {
      const r = e.getBoundingClientRect();
      if (r.height > 120) break;
      if (r.width >= innerWidth * 0.9) best = e;
    }
    return best;
  };
  const hide = el => el && el.style.setProperty('display', 'none', 'important');

  const run = () => {
    LABELS.forEach(l => document.querySelectorAll('[aria-label="' + l + '"]').forEach(e => {
      if (e.getBoundingClientRect().top < 100) hide(strip(e));
    }));
    document.querySelectorAll('body *').forEach(e => {
      if (e.childElementCount === 0 && TEXTS.includes(e.textContent.trim()) &&
          e.getBoundingClientRect().top > innerHeight * 0.5) hide(strip(e));
    });
  };

  let t;
  new MutationObserver(() => { clearTimeout(t); t = setTimeout(run, 50); })
    .observe(document.documentElement, { childList: true, subtree: true });
''';