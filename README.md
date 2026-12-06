# GroupOnly

A Flutter app that opens **one** Facebook group inside a locked WebView. Everything else on Facebook (feed, Marketplace, profiles) is blocked.

> Unofficial personal project. Not affiliated with or endorsed by Meta. Use it only for groups you are a member of.

## How it works

- **Navigation lock:** only URLs under your group are allowed. Anything else sends you back to the group.
- **Login phase:** until you're logged in, Facebook pages are allowed so login, 2FA and checkpoints work.
- **UI hiding:** a script injected before the page renders hides the top bar and the "Open app" banner.

Built with [`flutter_inappwebview`](https://pub.dev/packages/flutter_inappwebview).

## Setup

1. Install dependencies:
   ```bash
   flutter pub get
   ```
2. Create `lib/secrets.dart` (it is git-ignored):
   ```dart
   const groupId = 'YOUR_GROUP_ID';
   ```
   See `lib/secrets.example.dart` for the template.
3. Run:
   ```bash
   flutter run
   ```

### Build fails on `proguard-android.txt`?

`flutter_inappwebview_android` 1.1.3 breaks on Android Gradle Plugin 9. In the plugin's `android/build.gradle` (inside your pub cache), change:

```groovy
getDefaultProguardFile('proguard-android.txt')
```
to
```groovy
getDefaultProguardFile('proguard-android-optimize.txt')
```

## Limitations

- This is a client-side focus tool, **not a security boundary**. Facebook is still reachable in any browser.
- Hiding rules depend on Facebook's markup and English UI labels, so they may need updating.

## License

MIT