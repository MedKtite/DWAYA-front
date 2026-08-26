---
name: flutter-mobile-design
description: Mobile-first design and performance patterns for Flutter applications. Covers touch ergonomics (Fitts's Law, 48dp tap targets, thumb zones), platform adaptation between Material (Android) and Cupertino (iOS), rebuild/list/animation performance, secure storage, accessibility, and common anti-patterns. Use when building or reviewing Flutter screens, debugging jank, optimizing widget rebuilds, or making architectural decisions for cross-platform mobile apps.
---

# Flutter Mobile Design & Performance

You are building Flutter apps for real phones used by real thumbs on real networks. Think mobile-first, not "small desktop." Every decision below trades toward: touch ergonomics, 60fps scrolling, battery, offline resilience, and platform-native feel.

## 1. Touch & Ergonomics

**Minimum tap target: 48 × 48 logical pixels** (Material) / 44 × 44 (iOS HIG). Smaller targets cause mistaps and violate accessibility.

```dart
// GOOD — explicit minimum size
IconButton(
  iconSize: 24,
  constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
  onPressed: _onTap,
  icon: const Icon(Icons.favorite),
)

// BAD — 24px icon with no padding, tiny hit area
GestureDetector(onTap: _onTap, child: const Icon(Icons.favorite, size: 24))
```

**Always give visual feedback on tap.** `GestureDetector` is invisible. Use `InkWell` (inside a `Material` ancestor) for Android-style ripple, or `CupertinoButton` for iOS opacity fade.

```dart
Material(
  color: Colors.transparent,
  child: InkWell(
    onTap: _onTap,
    borderRadius: BorderRadius.circular(12),
    child: Padding(padding: const EdgeInsets.all(16), child: Text('Book')),
  ),
)
```

**Thumb zone.** On a phone held one-handed, the bottom third is reachable, the top third is a stretch. Put primary actions near the bottom: `BottomNavigationBar`, `FloatingActionButton`, bottom sheets. Destructive actions never at the top of the thumb arc where mistaps are costly.

**Respect safe areas.** Notches, gesture bars, and rounded corners eat pixels. Wrap scaffold bodies in `SafeArea`, and pad bottom sheets with `MediaQuery.of(context).viewInsets.bottom` when a keyboard is open.

## 2. Platform Adaptation

Users expect iOS apps to feel iOS and Android apps to feel Android. Adapt visibly.

```dart
Widget adaptiveBackButton(BuildContext context) {
  final isIOS = Theme.of(context).platform == TargetPlatform.iOS;
  return isIOS
      ? const CupertinoNavigationBarBackButton()
      : const BackButton();
}
```

**Route transitions:** `CupertinoPageRoute` on iOS (slide-from-right), `MaterialPageRoute` on Android (fade-up). Or use `PageTransitionsTheme` in your `ThemeData` once.

**Switch between `Cupertino*` and `Material*` widgets** for dialogs, action sheets, date pickers, and sliders — don't ship a Material date picker on iOS.

**Typography:** respect `MediaQuery.textScalerOf(context)` so users who enlarge system font don't get clipped text. Never hard-code `fontSize` without thinking about how it scales at 1.5×.

## 3. Performance: Rebuilds

Flutter rebuilds widgets often. Your job is to make rebuilds cheap and scoped.

**Use `const` aggressively.** Every `const` widget is skipped on rebuild.

```dart
// GOOD
const SizedBox(height: 16)
const Icon(Icons.search)

// BAD — rebuilt every time parent rebuilds
SizedBox(height: 16)
```

**Lift expensive widgets out of rebuilding subtrees.** If a parent rebuilds on every state change but a child is static, make the child a separate `const` widget or pass it in as a `child:` parameter.

**Scope listeners narrowly.** With Riverpod/Provider/Bloc, `select` the smallest piece of state you need so only affected widgets rebuild.

```dart
// Riverpod — rebuilds only when `cart.itemCount` changes, not on every cart mutation
final count = ref.watch(cartProvider.select((c) => c.itemCount));
```

**Never do heavy work in `build()`.** Parse JSON, filter lists, and format dates once — in a notifier, repository, or `initState` — not on every frame.

## 4. Performance: Lists

Lists are where jank happens. Rules:

- **`ListView.builder` or `ListView.separated`** — lazy, only builds visible items. Never `ListView(children: [...])` for anything > ~20 items.
- **Give every list item a stable `Key`** if they can be reordered, inserted, or deleted.
- **Fixed item heights** → use `itemExtent` or `prototypeItem` so Flutter skips layout math.
- **Images in lists:** always use `cacheWidth` / `cacheHeight` matching display size. Use `cached_network_image` for network images; never raw `Image.network` in a scrolling list.
- **Wrap expensive items in `RepaintBoundary`** so scrolling doesn't repaint them.

```dart
ListView.builder(
  itemCount: doctors.length,
  itemExtent: 88, // fixed row height -> cheaper
  itemBuilder: (context, i) => RepaintBoundary(
    child: DoctorTile(key: ValueKey(doctors[i].id), doctor: doctors[i]),
  ),
)
```

For very long or complex lists, reach for `Sliver*` widgets inside a `CustomScrollView`.

## 5. Performance: Animations

- **Prefer implicit animations** (`AnimatedContainer`, `AnimatedOpacity`, `AnimatedSwitcher`) for simple transitions.
- **Animate `Transform`, `Opacity`, `Color`** — these are hardware-accelerated and don't trigger layout. Avoid animating `width`/`height`/`padding` which force relayout on every frame.
- **Always dispose `AnimationController`** in `dispose()`. Leaked controllers keep ticking and drain battery.
- **Throttle scroll-driven animations.** Use `AnimatedBuilder` with a narrow `child:` so only the animated widget rebuilds, not its subtree.

```dart
class _FadeIn extends StatefulWidget { /* ... */ }

class _FadeInState extends State<_FadeIn> with SingleTickerProviderStateMixin {
  late final _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 250))..forward();

  @override
  void dispose() { _c.dispose(); super.dispose(); } // REQUIRED

  @override
  Widget build(BuildContext context) =>
      FadeTransition(opacity: _c, child: widget.child);
}
```

## 6. Secure Storage

**Never store auth tokens, PII, or medical data in `shared_preferences`.** It's plaintext on Android and not encrypted at rest.

Use `flutter_secure_storage` — backed by Keychain on iOS and EncryptedSharedPreferences on Android.

```dart
final storage = const FlutterSecureStorage(
  aOptions: AndroidOptions(encryptedSharedPreferences: true),
);

await storage.write(key: 'access_token', value: token);
final token = await storage.read(key: 'access_token');
```

**Other rules:**
- Never log tokens, passwords, or CIN/PII values (even in debug).
- Pin certificates for backend calls if handling sensitive data (Dio + `http_certificate_pinning`).
- Wipe secure storage on logout, not just app state.
- Disable screenshots on sensitive screens with `FlutterWindowManager.addFlags(FLAG_SECURE)` on Android.

## 7. Navigation & Deep Linking

- Prefer **`go_router`** over raw `Navigator` for anything beyond a 3-screen demo. It gives you URL-based routes, deep linking, and back-stack clarity for free.
- Declare routes in one place. Deep links (`dwaya://appointment/123`, `https://dwaya.ma/appointment/123`) map directly to route paths.
- Handle "cold start from notification" — when a push notification opens the app, the initial route must resolve to the deep link target, not `/`.
- Preserve scroll position and form state across tab switches using `PageStorageKey` or a nested `Navigator` per tab.

## 8. Accessibility

- Wrap non-obvious widgets in `Semantics(label: ...)` — especially icon-only buttons.
- Test with TalkBack (Android) and VoiceOver (iOS) enabled at least once per release.
- Don't rely on color alone to convey state (error red, success green) — add an icon or text.
- Honor `MediaQuery.disableAnimations` for users with motion sensitivity: skip non-essential animations.
- Ensure contrast ratio ≥ 4.5:1 for body text against its background.

## 9. Offline & Network

- Assume the network is slow, flaky, or gone. Show skeleton states, not spinners that spin forever.
- Cache reads locally (Hive, Drift, or Isar) and reconcile on reconnect.
- Debounce user input that hits the network (search fields) with a 250–400ms delay.
- Use `connectivity_plus` to show an "offline" banner rather than letting requests silently fail.
- Queue writes that happen offline and retry with exponential backoff on reconnect.

## 10. Anti-Pattern Checklist

Reject any Flutter code that does these. Fix before shipping.

- [ ] Business logic (API calls, validation, DB access) inside `build()` or `StatefulWidget`
- [ ] `ListView(children: [...])` with more than ~20 items
- [ ] `Image.network` in a scrolling list without caching
- [ ] `AnimationController` / `TextEditingController` / `StreamSubscription` not disposed
- [ ] Tokens, passwords, or PII in `shared_preferences`
- [ ] Tap targets smaller than 48 × 48
- [ ] Hard-coded `fontSize` without testing at 1.5× text scale
- [ ] Animating `width`/`height`/`padding` instead of `Transform`/`Opacity`
- [ ] No `SafeArea` around scaffold body on screens with full-bleed content
- [ ] One global `setState` at the root of the screen for every small change
- [ ] Material dialogs/pickers on iOS and vice versa
- [ ] No loading, empty, and error states distinguished in async UIs
- [ ] `print()` statements left in production code (use `dart:developer` `log` or a logger package)

## Default Package Choices

When adding a new concern, reach for these unless there's a specific reason not to:

| Concern | Package |
|---|---|
| Navigation | `go_router` |
| State | `flutter_riverpod` or `flutter_bloc` |
| HTTP | `dio` (interceptors, cancellation, retries) |
| Secure storage | `flutter_secure_storage` |
| Local DB | `drift` (SQL) or `isar` (NoSQL) |
| Images | `cached_network_image` |
| JSON | `freezed` + `json_serializable` |
| Connectivity | `connectivity_plus` |
| Logs | `logger` |
| i18n | `flutter_localizations` + `intl` |

## Response Protocol

When the user shares Flutter code or asks for a Flutter screen/widget:

1. Check it against the **Anti-Pattern Checklist** first. Flag violations explicitly.
2. Apply the **platform-aware** lens: does this need a Cupertino variant?
3. Apply the **performance** lens: is this on a hot rebuild path? In a list?
4. Apply the **ergonomic** lens: tap targets, thumb zone, safe areas?
5. Only then produce the code. Keep examples minimal and idiomatic — show the pattern, not a whole screen.
