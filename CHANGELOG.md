# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [78c5b94] - 2026-12-31 15:29:00 IST

- **Progression**: `67d50d9` --> `c588841` --> `78c5b94`
- **Old Commit Hash**: `c588841`
- **New Commit Hash**: `78c5b94`
- **Timestamp (IST)**: `2026-12-31 15:29:00 IST`
- **Commit Message**: `test(core): add integration tests for nav, search, bookmarks, quizzes, and storage; wrap bookmark filters`

### Progression Summary
Added `demo/test/features_integration_test.dart` with 8 focused unit and widget integration tests covering `LocalStorageService` error/corrupt-type handling, store sanitization/persistence (`BookmarkStore`, `QuizScoreStore`, `ProgressStore`, `AppSettingsStore`), search ranking/multi-token/filter queries, Quick Access and Home search navigation, Bookmarks empty-category filtering and per-item removal, and Quiz `0/5` → `5/5` full retry plus `Best`/`Last` score chips.
Fixed a UX layout issue caught by the new tests in `demo/lib/screens/bookmarks_screen.dart` by switching the `All` / `Rights` / `Guides` filter chips from a horizontal `SingleChildScrollView` row to `Wrap` so `Guides (0)` stays visible and tappable on phone screens without scrolling.
Cleaned up a redundant `.trim()` call in `demo/lib/services/app_settings_store.dart`.
Verified `flutter analyze` (0 issues) and `flutter test` (**30/30 passed**).

### Keylogger Report
The active log `setup/keylogger/Windows/logs/2026-12-31__15-00-00.log` grew from 1,388 bytes to 1,665 bytes during this step.
No secret keywords were detected in the log scan, and raw `.log` files remain uncommitted.
Earlier logs remain untouched and uncommitted.

---

## [67d50d9] - 2026-12-31 15:24:30 IST

- **Progression**: `62494fd` --> `a3f852a` --> `67d50d9`
- **Old Commit Hash**: `a3f852a`
- **New Commit Hash**: `67d50d9`
- **Timestamp (IST)**: `2026-12-31 15:24:30 IST`
- **Commit Message**: `feat(responsive): adapt all screens across phone and tablet sizes and fix badge overflows`

### Progression Summary
Added `demo/lib/widgets/responsive_container.dart` (`ResponsiveContainer`, `maxWidth: 760`) and wrapped the main app shell and all pushed sub-screens so tablets and landscape screens stay cleanly centered without over-stretching while phones use full width.
Updated `demo/lib/screens/home_screen.dart` Quick Access grid to adapt dynamically between 2 and 4 columns with text-scale-aware card heights, and wrapped the app bar title in `Expanded` with ellipsis truncation in `demo/lib/app.dart`.
Replaced fixed `Spacer()` badge rows across all 9 hero/card header screens (`Home`, `Guides`, `GuideDetail`, `OnlineSafety`, `ReturnPolicy`, `WarrantyGuide`, `AdvertisingGuide`, `OfficialResources`, and `QuizPlay`) with overflow-safe `spaceBetween` + `Flexible`/`Expanded` layouts with ellipsis truncation, eliminating the 14px overflow on compact `320×640` phones with larger text enabled.
Added multi-size responsive tests (`320×640` large text + `840×600` tablet) in `demo/test/widget_test.dart`; `flutter analyze` reported 0 issues and `flutter test` passed (22/22).

### Keylogger Report
The active log `setup/keylogger/Windows/logs/2026-12-31__15-00-00.log` grew from 830 bytes to 1,388 bytes during this step.
No secret keywords were detected in the log scan, and raw `.log` files remain uncommitted.
Earlier logs remain untouched and uncommitted.

---

## [62494fd] - 2026-12-31 15:09:30 IST

- **Progression**: `0a9fecc` --> `0615680` --> `62494fd`
- **Old Commit Hash**: `0615680`
- **New Commit Hash**: `62494fd`
- **Timestamp (IST)**: `2026-12-31 15:09:30 IST`
- **Commit Message**: `feat(errors): handle loading, searching, and saving errors with indicators and retry`

### Progression Summary
Added `demo/lib/widgets/state_feedback.dart` (`LoadingStateCard` and overflow-safe `ErrorStateCard` with `Wrap` action buttons) for consistent loading indicators and error recovery across the app.
Added `demo/lib/screens/bootstrap_screen.dart` wired in `demo/lib/main.dart` to show a loading indicator while restoring local data and offer **Retry** / **Continue** options on startup failure.
Updated `demo/lib/screens/search_screen.dart` with guarded index loading, loading indicator, **Search Unavailable** error state, and **Retry Search**.
Added persistence status return values to `BookmarkStore`, `ProgressStore`, and `AppSettingsStore`, plus inline saving indicators and red **Retry** snackbars in `BookmarkIconButton`, `CompleteGuideCard`, and `ProfileScreen`; `flutter analyze` reported 0 issues and `flutter test` passed (21/21).

### Keylogger Report
The active log `setup/keylogger/Windows/logs/2026-12-31__15-00-00.log` grew from 279 bytes to 830 bytes during this step.
No secret keywords were detected in the log scan, and raw `.log` files remain uncommitted.
Earlier logs remain untouched and uncommitted.

---

## [0a9fecc] - 2026-12-31 15:05:00 IST

- **Progression**: `d947b51` --> `62689fb` --> `0a9fecc`
- **Old Commit Hash**: `62689fb`
- **New Commit Hash**: `0a9fecc`
- **Timestamp (IST)**: `2026-12-31 15:05:00 IST`
- **Commit Message**: `feat(storage): add safe local storage wrapper with validation and error recovery`

### Progression Summary
Added `demo/lib/services/local_storage_service.dart` (`LocalStorageService`) wrapping `SharedPreferences` with safe read/write/remove calls, error tracking (`lastError` / `hasError`), and input sanitization so corrupted or unavailable storage never crashes the app.
Refactored `BookmarkStore`, `QuizScoreStore`, `ProgressStore`, and `AppSettingsStore` to use `LocalStorageService` and validate restored values (filtering blank IDs, unknown guide IDs, negative scores, and oversized display names).
Added `demo/lib/widgets/storage_error_banner.dart` (`StorageErrorBanner` with `Retry` and `Dismiss`) to `ProfileScreen` and `BookmarksScreen` (both populated and empty states).
Added restore sanitization and failure/retry tests in `demo/test/widget_test.dart`; `flutter analyze` reported 0 issues and `flutter test` passed (20/20).

### Keylogger Report
The active log `setup/keylogger/Windows/logs/2026-12-31__15-00-00.log` grew from 52 bytes to 279 bytes during this step.
No secret keywords were detected in the log scan, and raw `.log` files remain uncommitted.
Earlier logs remain untouched and uncommitted.

---

## [d947b51] - 2026-12-31 15:01:30 IST

- **Progression**: `fa335fc` --> `8f794b9` --> `d947b51`
- **Old Commit Hash**: `8f794b9`
- **New Commit Hash**: `d947b51`
- **Timestamp (IST)**: `2026-12-31 15:01:30 IST`
- **Commit Message**: `feat(profile): add minimal local profile, app settings, and privacy controls`

### Progression Summary
Added `demo/lib/services/app_settings_store.dart` (`AppSettingsStore`) persisting minimal, non-sensitive local preferences via `SharedPreferences`: optional display name (max 30 chars, defaults to `Guest User`), `Larger Reading Text`, and `Show Home Tips`.
Wired `AppSettingsStore` into `demo/lib/main.dart` (live text scaling via `MediaQuery.textScaler`) and `demo/lib/screens/home_screen.dart` (toggleable Consumer Tip card).
Enhanced `demo/lib/screens/profile_screen.dart` with an edit display name dialog (`_DisplayNameDialog` with safe controller disposal), **App Settings** switches, a **Minimal & Secure by Design** privacy notice, and a confirmed **Clear All Local Data** action wiping all local stores.
Updated test reset helpers in stores to avoid spurious cross-test rebuilds and added Profile settings/privacy tests in `demo/test/widget_test.dart`; `flutter analyze` reported 0 issues and `flutter test` passed (19/19).

### Keylogger Report
A new active log `setup/keylogger/Windows/logs/2026-12-31__15-00-00.log` (52 bytes) was created during this step.
No secret keywords were detected in the log scan, and raw `.log` files remain uncommitted.
Earlier logs remain untouched and uncommitted.

---

## [fa335fc] - 2026-12-31 14:56:30 IST

- **Progression**: `40e0005` --> `c422f0d` --> `fa335fc`
- **Old Commit Hash**: `c422f0d`
- **New Commit Hash**: `fa335fc`
- **Timestamp (IST)**: `2026-12-31 14:56:30 IST`
- **Commit Message**: `feat(progress): track completed guides and quiz scores locally with restore`

### Progression Summary
Added `demo/lib/services/progress_store.dart` (`ProgressStore`) to persist completed guide IDs locally via `SharedPreferences` and added `clearAll` to `QuizScoreStore`.
Added `demo/lib/widgets/complete_guide_button.dart` (`CompleteGuideCard`) to `GuideDetailScreen`, `OnlineSafetyScreen`, `ReturnPolicyScreen`, `WarrantyGuideScreen`, `AdvertisingGuideScreen`, and `OfficialResourcesScreen` so users can mark guides completed or undo.
Updated `demo/lib/screens/profile_screen.dart` with a live **Learning Progress** dashboard (overall percentage bar, Guides/Quizzes/Saved stats, per-quiz best scores, and `Reset Learning Progress`) and wired `ProgressStore.instance.load()` in `demo/lib/main.dart`.
Added persistence and reset tests in `demo/test/widget_test.dart`; `flutter analyze` reported 0 issues and `flutter test` passed (18/18).

### Keylogger Report
The active log `setup/keylogger/Windows/logs/2026-12-31__14-07-49.log` grew from 1,861 bytes to 2,290 bytes during this step.
No secret keywords were detected in the log scan, and raw `.log` files remain uncommitted.
Earlier logs remain untouched and uncommitted.

---

## [40e0005] - 2026-12-31 14:49:00 IST

- **Progression**: `b363d9f` --> `b2f829e` --> `40e0005`
- **Old Commit Hash**: `b2f829e`
- **New Commit Hash**: `40e0005`
- **Timestamp (IST)**: `2026-12-31 14:49:00 IST`
- **Commit Message**: `feat(quiz): add score breakdown, incorrect answer explanations, retry missed, and saved scores`

### Progression Summary
Added `demo/lib/services/quiz_score_store.dart` (`QuizScoreStore`) to persist best and latest quiz scores locally via `SharedPreferences`, loaded at startup in `demo/lib/main.dart`.
Enhanced `demo/lib/screens/quiz_play_screen.dart` with Correct / Incorrect / Score breakdown cards, `All` / `Incorrect` review filter chips, explicit `Your answer:` vs `Correct answer:` lines, highlighted explanation boxes, `Retry Incorrect (N)` mode, and `Retry Quiz`.
Updated `demo/lib/screens/quiz_screen.dart` to reactively display persisted `Best` and `Last` score chips and switch the action button to `Retry` after completion.
Updated `demo/test/widget_test.dart` to verify incorrect filtering, `Retry Incorrect (1)`, and persisted score reloads; `flutter analyze` reported 0 issues and `flutter test` passed (17/17).

### Keylogger Report
The active log `setup/keylogger/Windows/logs/2026-12-31__14-07-49.log` grew from 1,790 bytes to 1,861 bytes during this step.
No secret keywords were detected in the log scan, and raw `.log` files remain uncommitted.
Earlier logs remain untouched and uncommitted.

---

## [b363d9f] - 2026-12-31 14:43:00 IST

- **Progression**: `d0be20f` --> `0e6d776` --> `b363d9f`
- **Old Commit Hash**: `0e6d776`
- **New Commit Hash**: `b363d9f`
- **Timestamp (IST)**: `2026-12-31 14:43:00 IST`
- **Commit Message**: `feat(quiz): add multiple-choice quizzes with instant feedback and final scores`

### Progression Summary
Added `demo/lib/models/quiz_content.dart` containing 3 multiple-choice quiz sets (15 questions total): Consumer Rights Basics, Consumer Responsibilities, and Digital Safety & Redressal (including verified Indian helplines `1915` and `1930`).
Added `demo/lib/screens/quiz_play_screen.dart` featuring a progress bar, live score badge, instant answer highlighting (`Correct!` / `Not quite right`) with plain-language explanations, final score summary (`X/Y` and percentage), question-by-question answer review, and `Retake Quiz`.
Updated `demo/lib/screens/quiz_screen.dart` to launch quizzes, display best scores per quiz, and wrap metadata chips cleanly without horizontal overflow.
Added end-to-end quiz gameplay tests in `demo/test/widget_test.dart`; `flutter analyze` reported 0 issues and `flutter test` passed (17/17).

### Keylogger Report
The active log `setup/keylogger/Windows/logs/2026-12-31__14-07-49.log` grew from 1,515 bytes to 1,790 bytes during this step.
No secret keywords were detected in the log scan, and raw `.log` files remain uncommitted.
Earlier logs remain untouched and uncommitted.

---

## [d0be20f] - 2026-12-31 14:38:30 IST

- **Progression**: `e6b7088` --> `c34d5cf` --> `d0be20f`
- **Old Commit Hash**: `c34d5cf`
- **New Commit Hash**: `d0be20f`
- **Timestamp (IST)**: `2026-12-31 14:38:30 IST`
- **Commit Message**: `feat(bookmarks): persist bookmarked rights and guides locally`

### Progression Summary
Added `shared_preferences` (`^2.5.3`, resolved `2.5.6`) to `demo/pubspec.yaml` and created `demo/lib/services/bookmark_store.dart` (`BookmarkStore`) to save and load bookmarked rights and guides locally on device.
Added `demo/lib/widgets/bookmark_button.dart` (`BookmarkIconButton`) to the app bar of `RightDetailScreen`, `GuideDetailScreen`, `OnlineSafetyScreen`, `ReturnPolicyScreen`, `WarrantyGuideScreen`, `AdvertisingGuideScreen`, and `OfficialResourcesScreen`.
Upgraded `demo/lib/screens/bookmarks_screen.dart` to show saved rights and guides separately with `All` / `Rights` / `Guides` filter chips, tap-to-open navigation, individual remove buttons, `Clear all`, and a clean empty state.
Updated `demo/lib/main.dart` to load bookmarks at startup and added persistence reload tests in `demo/test/widget_test.dart`; `flutter analyze` reported 0 issues and `flutter test` passed (16/16).

### Keylogger Report
The active log `setup/keylogger/Windows/logs/2026-12-31__14-07-49.log` grew from 1,175 bytes to 1,515 bytes during this step.
No secret keywords were detected in the log scan, and raw `.log` files remain uncommitted.
Earlier logs remain untouched and uncommitted.

---

## [e6b7088] - 2026-12-31 14:34:30 IST

- **Progression**: `23c36eb` --> `39e592d` --> `e6b7088`
- **Old Commit Hash**: `39e592d`
- **New Commit Hash**: `e6b7088`
- **Timestamp (IST)**: `2026-12-31 14:34:30 IST`
- **Commit Message**: `feat(search): add unified search for rights, legal topics, guides, and examples`

### Progression Summary
Added `demo/lib/models/search_entry.dart` building an offline ranked search index across consumer rights, categories, responsibilities, legal/safety topics (online shopping safety, refunds/returns, warranties, false ads/hidden charges, official Indian resources), guides, and real-life examples.
Added `demo/lib/screens/search_screen.dart` with an autofocused search field, type filter chips (`All`, `Rights`, `Legal Topics`, `Guides`, `Examples`), suggested keywords, direct navigation to every matching screen or detail sheet, and a clear **No results found** empty state with a `Clear Search` action.
Updated `demo/lib/app.dart` with a Search icon button in the app bar across all tabs and added a quick search bar card on `demo/lib/screens/home_screen.dart`.
Updated `demo/test/widget_test.dart` to verify searching by topic and helpline keyword (`warranty`, `1915`), the empty state message, and clearing search; `flutter analyze` reported 0 issues and `flutter test` passed (15/15).

### Keylogger Report
The active log `setup/keylogger/Windows/logs/2026-12-31__14-07-49.log` grew from 947 bytes to 1,175 bytes during this step.
No secret keywords were detected in the log scan, and raw `.log` files remain uncommitted.
Earlier logs remain untouched and uncommitted.

---

## [23c36eb] - 2026-12-31 14:31:30 IST

- **Progression**: `29b3cde` --> `c722ecc` --> `23c36eb`
- **Old Commit Hash**: `c722ecc`
- **New Commit Hash**: `23c36eb`
- **Timestamp (IST)**: `2026-12-31 14:31:30 IST`
- **Commit Message**: `feat(resources): add verified Indian consumer complaint portals and legal info disclaimer`

### Progression Summary
Added `demo/lib/models/official_resources.dart` with verified official Indian consumer complaint portals and helpline contacts: National Consumer Helpline (`https://consumerhelpline.gov.in`, `1915`, `1800-11-4000`, WhatsApp/SMS `+91 8800001915`), e-Jagriti (`https://e-jagriti.gov.in`), Department of Consumer Affairs & CCPA (`https://consumeraffairs.gov.in`), National Cyber Crime Reporting Portal (`https://cybercrime.gov.in`, `1930`), and RBI CMS (`https://cms.rbi.org.in`, `14448`, `crpc@rbi.org.in`).
Added `demo/lib/screens/official_resources_screen.dart` featuring a prominent **Legal Information vs. Legal Advice** distinction card, verified badges, copy-to-clipboard actions for every URL and contact detail, timings, and a `.gov.in` / `.org.in` verification tip.
Updated `demo/lib/screens/guides_screen.dart` to link an **Official Indian Complaint Resources** card directly to `OfficialResourcesScreen`.
Updated `demo/test/widget_test.dart` to verify official URLs, helpline numbers, and the legal information vs. legal advice distinction; `flutter analyze` reported 0 issues and `flutter test` passed (14/14).

### Keylogger Report
The active log `setup/keylogger/Windows/logs/2026-12-31__14-07-49.log` grew from 713 bytes to 947 bytes during this step.
No secret keywords were detected in the log scan, and raw `.log` files remain uncommitted.
Earlier logs remain untouched and uncommitted.

---

## [29b3cde] - 2026-12-31 14:28:00 IST

- **Progression**: `5eecfbf` --> `7c45a83` --> `29b3cde`
- **Old Commit Hash**: `7c45a83`
- **New Commit Hash**: `29b3cde`
- **Timestamp (IST)**: `2026-12-31 14:28:00 IST`
- **Commit Message**: `feat(advertising): add false advertising, misleading claims, and hidden charges guide`

### Progression Summary
Added `demo/lib/models/advertising_content.dart` covering False Advertising, Misleading Claims, and Hidden Charges with plain-language summaries, realistic examples, and red flags, plus 5 general steps for reporting suspected violations, a 4-item evidence checklist, and a jurisdiction note.
Added `demo/lib/screens/advertising_guide_screen.dart` featuring an emerald hero header, note banner, rounded topic cards with Watch For lists, numbered reporting steps, and an interactive **Reporting Evidence Checklist**.
Updated `demo/lib/screens/guides_screen.dart` to link a **False Ads & Hidden Charges** card directly to `AdvertisingGuideScreen`.
Updated `demo/test/widget_test.dart` to verify all three topics, reporting steps, and interactive checklist toggling; `flutter analyze` reported 0 issues and `flutter test` passed (13/13).

### Keylogger Report
The active log `setup/keylogger/Windows/logs/2026-12-31__14-07-49.log` grew from 248 bytes to 713 bytes during this step.
No secret keywords were detected in the log scan, and raw `.log` files remain uncommitted.
Earlier logs remain untouched and uncommitted.

---

## [5eecfbf] - 2026-12-31 14:10:00 IST

- **Progression**: `eb13347` --> `1e0b1db` --> `5eecfbf`
- **Old Commit Hash**: `1e0b1db`
- **New Commit Hash**: `5eecfbf`
- **Timestamp (IST)**: `2026-12-31 14:10:00 IST`
- **Commit Message**: `feat(warranties): add product warranties, periods, proof of purchase, and claim procedure guide`

### Progression Summary
Added `demo/lib/models/warranty_content.dart` covering What Is a Product Warranty, Warranty Periods, and Proof of Purchase with examples and key points, a real-life mixer grinder claim scenario, 5 step-by-step claim procedure steps, a 4-item checklist, and a coverage terms note.
Added `demo/lib/screens/warranty_guide_screen.dart` featuring an emerald hero header, coverage note banner, rounded topic cards, highlighted real-life claim example card, numbered claim procedure steps, and an interactive **Warranty Claim Checklist**.
Updated `demo/lib/screens/guides_screen.dart` to link a **Product Warranties & Claims** card directly to `WarrantyGuideScreen`.
Updated `demo/test/widget_test.dart` to verify all warranty sections, the claim example, claim steps, and interactive checklist toggling; `flutter analyze` reported 0 issues and `flutter test` passed (12/12).

### Keylogger Report
A new active log `setup/keylogger/Windows/logs/2026-12-31__14-07-49.log` (248 bytes) was created during this step.
No secret keywords were detected in the log scan, and raw `.log` files remain uncommitted.
Earlier logs remain untouched and uncommitted.

---

## [eb13347] - 2026-12-31 13:49:30 IST

- **Progression**: `d3e422d` --> `6d9cfb3` --> `eb13347`
- **Old Commit Hash**: `6d9cfb3`
- **New Commit Hash**: `eb13347`
- **Timestamp (IST)**: `2026-12-31 13:49:30 IST`
- **Commit Message**: `feat(policies): add refunds, replacements, and returns guide with disclaimer`

### Progression Summary
Added `demo/lib/models/return_policy_content.dart` covering Returns, Replacements, and Refunds with clear summaries, when-it-applies descriptions, simple examples, key points, a 4-item claim checklist, and a clear disclaimer explaining that outcomes depend on applicable consumer protection laws, local regulations, product type, and seller terms.
Added `demo/lib/screens/return_policy_screen.dart` featuring an emerald hero header, a prominent **Important Note** disclaimer box, an **At a Glance** comparison card, detailed rounded policy cards, and an interactive **Before You Request** checklist.
Updated `demo/lib/screens/guides_screen.dart` to link a **Refunds, Replacements & Returns** card directly to `ReturnPolicyScreen`.
Updated `demo/test/widget_test.dart` to verify all three policies, the disclaimer, and interactive checklist toggling; `flutter analyze` reported 0 issues and `flutter test` passed (11/11).

### Keylogger Report
The active log `setup/keylogger/Windows/logs/2026-12-31__13-04-34.log` grew from 1,559 bytes to 2,310 bytes during this step.
No secret keywords were detected in the log scan, and raw `.log` files remain uncommitted.
Earlier logs remain untouched and uncommitted.

---

## [d3e422d] - 2026-12-31 13:32:00 IST

- **Progression**: `62d21bb` --> `8f4d86c` --> `d3e422d`
- **Old Commit Hash**: `8f4d86c`
- **New Commit Hash**: `d3e422d`
- **Timestamp (IST)**: `2026-12-31 13:32:00 IST`
- **Commit Message**: `feat(safety): add online shopping safety, suspicious sellers, misleading offers, and digital payment tips`

### Progression Summary
Added `demo/lib/models/online_safety_tip.dart` covering four structured safety sections: Safe Online Shopping, Spotting Suspicious Sellers, Recognizing Misleading Offers, and Digital Payment Protection, each with a real-life example and actionable tips, plus a 5-item Before-You-Pay Safety Checklist.
Added `demo/lib/screens/online_safety_screen.dart` displaying the emerald header card, safety topic cards with highlighted example boxes, and an interactive checklist tracking completion count.
Updated `demo/lib/screens/guides_screen.dart` with a dedicated **Digital Safety** card linking to `OnlineSafetyScreen`.
Updated `demo/test/widget_test.dart` to verify all four safety topics and interactive checklist toggling; `flutter analyze` reported 0 issues and `flutter test` passed (10/10).

### Keylogger Report
The active log `setup/keylogger/Windows/logs/2026-12-31__13-04-34.log` remains at 1,559 bytes with no secret keywords detected.
Raw `.log` files remain uncommitted, and earlier logs remain untouched.

---

## [62d21bb] - 2026-12-31 13:26:00 IST

- **Progression**: `9a28584` --> `7867a88` --> `62d21bb`
- **Old Commit Hash**: `7867a88`
- **New Commit Hash**: `62d21bb`
- **Timestamp (IST)**: `2026-12-31 13:26:00 IST`
- **Commit Message**: `feat(guides): add step-by-step complaint guide with evidence checklist`

### Progression Summary
Added `demo/lib/models/guide_content.dart` containing step-by-step guides led by the 6-step **How to Raise a Consumer Complaint** guide (collect bills, gather evidence, check return/warranty terms, contact the seller in writing, escalate to grievance desk, file a formal complaint) plus companion guides for returning defective products and spotting hidden fees.
Added `demo/lib/screens/guide_detail_screen.dart` displaying numbered step cards with soft-emerald tips and an interactive **Evidence & Readiness Checklist** (`CheckboxListTile`) tracking completion progress.
Updated `demo/lib/screens/guides_screen.dart` to feature the complaint guide hero card and list companion guides, and linked `demo/lib/screens/home_screen.dart` Useful Guides directly to `GuideDetailScreen`.
Updated `demo/test/widget_test.dart` to verify the step-by-step complaint guide and checklist toggling; `flutter analyze` reported 0 issues and `flutter test` passed (9/9).

### Keylogger Report
The active log `setup/keylogger/Windows/logs/2026-12-31__13-04-34.log` grew from 1,275 bytes to 1,559 bytes during this step.
No secret keywords were detected in the log scan, and raw `.log` files remain uncommitted.
Earlier logs remain untouched and uncommitted.

---

## [9a28584] - 2026-12-31 13:23:00 IST

- **Progression**: `6c25107` --> `2bbd2c3` --> `9a28584`
- **Old Commit Hash**: `2bbd2c3`
- **New Commit Hash**: `9a28584`
- **Timestamp (IST)**: `2026-12-31 13:23:00 IST`
- **Commit Message**: `feat(responsibilities): add consumer responsibilities with examples and return policy awareness`

### Progression Summary
Added `demo/lib/models/consumer_responsibility.dart` covering five practical consumer responsibilities: Check Bills & Receipts, Read Product Labels, Return Policy Awareness, Shop Safely & Compare Honestly, and Keep Proof & Act Responsibly, each with a summary, why it matters, a simple example, and a 3-item checklist.
Updated `demo/lib/screens/rights_screen.dart` with a Consumer Responsibilities card list showing each example and a scrollable modal bottom sheet (`maxHeight` 85% with a pinned `Got it` button) displaying the full checklist.
Updated `demo/test/widget_test.dart` to verify checking bills, product labels, return policy awareness, and the checklist sheet open/close flow; `flutter analyze` reported 0 issues and `flutter test` passed (8/8).

### Keylogger Report
The active log `setup/keylogger/Windows/logs/2026-12-31__13-04-34.log` grew from 793 bytes to 1,275 bytes during this step.
No secret keywords were detected in the log scan, and raw `.log` files remain uncommitted.
Earlier logs remain untouched and uncommitted.

---

## [6c25107] - 2026-12-31 13:16:00 IST

- **Progression**: `57e5eb6` --> `b1e8173` --> `6c25107`
- **Old Commit Hash**: `b1e8173`
- **New Commit Hash**: `6c25107`
- **Timestamp (IST)**: `2026-12-31 13:16:00 IST`
- **Commit Message**: `feat(examples): add real-life examples for defective products, billing errors, and consumer problems`

### Progression Summary
Added `demo/lib/models/real_life_example.dart` defining `ExampleCategory`, `RealLifeExample`, and 6 scenarios covering Defective Products (overheating charger, damaged appliance), Billing Errors (double charge, unexpected fees), and Consumer Problems (undelivered online order, fake prize OTP scam).
Updated `demo/lib/screens/rights_screen.dart` with category filter chips, explanation boxes linking each situation to its relevant consumer rights, tappable right chips opening `RightDetailScreen`, and a scrollable `What to do` bottom sheet.
Updated `demo/test/widget_test.dart` to verify example display, category filtering, and the `What to do` steps sheet; `flutter analyze` reported 0 issues and `flutter test` passed (7/7).

### Keylogger Report
The active log `setup/keylogger/Windows/logs/2026-12-31__13-04-34.log` grew slightly from 779 bytes to 793 bytes during this step.
No secret keywords were detected in the log scan, and raw `.log` files remain uncommitted.
Earlier logs remain untouched and uncommitted.

---

## [57e5eb6] - 2026-12-31 13:12:30 IST

- **Progression**: `37e2ae7` --> `2b7cd31` --> `57e5eb6`
- **Old Commit Hash**: `2b7cd31`
- **New Commit Hash**: `57e5eb6`
- **Timestamp (IST)**: `2026-12-31 13:12:30 IST`
- **Commit Message**: `feat(rights): add plain-language explanations with real-life examples and practical uses`

### Progression Summary
Added `demo/lib/models/consumer_right.dart` defining `ConsumerRight` and covering six foundational consumer rights (Safety, Information, Choose, Be Heard, Redressal, and Consumer Education) with plain-language meaning, importance, a relatable real-life example, and numbered practical applications.
Added `demo/lib/screens/right_detail_screen.dart` displaying each right's Meaning, Why It Matters, Real-Life Example, and Practical Applications in rounded emerald, white, and soft-tint cards with overflow-safe headers.
Updated `demo/lib/screens/rights_screen.dart` and `demo/lib/screens/home_screen.dart` so tapping any consumer right card opens its full explanation screen.
Updated `demo/test/widget_test.dart` to verify all six rights and navigation into `RightDetailScreen` from both Rights and Home screens; `flutter analyze` reported 0 issues and `flutter test` passed (6/6).

### Keylogger Report
A newer active log `setup/keylogger/Windows/logs/2026-12-31__13-04-34.log` (779 bytes) was created during this session.
No secret keywords were detected in the log scan, and raw `.log` files remain uncommitted.
Earlier logs (`2026-12-31__11-50-54.log` and `2026-12-31__12-00-08.log`) remain untouched and uncommitted.

---

## [37e2ae7] - 2026-12-31 13:05:30 IST

- **Progression**: `d2b3ec1` --> `69ff18d` --> `37e2ae7`
- **Old Commit Hash**: `69ff18d`
- **New Commit Hash**: `37e2ae7`
- **Timestamp (IST)**: `2026-12-31 13:05:30 IST`
- **Commit Message**: `feat(categories): add product purchase, online shopping, and services categories`

### Progression Summary
Added `demo/lib/models/right_category.dart` defining `RightCategory` and the three categories: Product Purchase, Online Shopping, and Services, each with an icon, short description, and key protections.
Updated `demo/lib/screens/rights_screen.dart` to display the three categories with a scrollable modal bottom sheet showing key protections, plus Core Consumer Rights below.
Updated `demo/lib/screens/home_screen.dart` to showcase the three categories in a dedicated Categories section linking to the Rights tab.
Updated `demo/test/widget_test.dart` to verify categories on both Home and Rights screens and the detail sheet open/close flow; `flutter analyze` reported 0 issues and `flutter test` passed (4/4).

### Keylogger Report
The active log `setup/keylogger/Windows/logs/2026-12-31__12-00-08.log` grew from 2,343 bytes to 2,515 bytes during this step.
No secret keywords were detected in the log scan, and raw `.log` files remain uncommitted.
The earlier log `2026-12-31__11-50-54.log` remains unchanged from the initial session.

---

## [d2b3ec1] - 2026-12-31 12:52:00 IST

- **Progression**: `6e21ed0` --> `33e2987` --> `d2b3ec1`
- **Old Commit Hash**: `33e2987`
- **New Commit Hash**: `d2b3ec1`
- **Timestamp (IST)**: `2026-12-31 12:52:00 IST`
- **Commit Message**: `feat(home): add welcoming consumer rights, guides, and quick-access cards`

### Progression Summary
Updated `demo/lib/screens/home_screen.dart` with a welcoming emerald hero banner and an `Explore Rights` button that navigates straight to the Rights tab.
Added a 2x2 quick-access card grid for Rights, Guides, Quiz, and Bookmarks with simple Material icons.
Added Popular Consumer Rights cards (Safety, Information, Choose, Redressal), Useful Guides cards with read-time chips, and a soft emerald Consumer Tip card, each using rounded borders and consistent spacing.
Updated `demo/test/widget_test.dart` to verify all new Home sections and hero CTA navigation; `flutter analyze` reported 0 issues and `flutter test` passed (3/3).

### Keylogger Report
The active log `setup/keylogger/Windows/logs/2026-12-31__12-00-08.log` grew from 2,214 bytes to 2,343 bytes during this step.
No secret keywords were detected in the log scan, and raw `.log` files remain uncommitted.
The earlier log `2026-12-31__11-50-54.log` remains unchanged from the initial session.

---

## [6e21ed0] - 2026-12-31 12:48:30 IST

- **Progression**: `217c828` --> `ac41a02` --> `6e21ed0`
- **Old Commit Hash**: `ac41a02`
- **New Commit Hash**: `6e21ed0`
- **Timestamp (IST)**: `2026-12-31 12:48:30 IST`
- **Commit Message**: `feat(nav): add bottom navigation bar with 6 screens`

### Progression Summary
Added a fixed `BottomNavigationBar` in `demo/lib/app.dart` with clear icons and labels for Home, Rights, Guides, Quiz, Bookmarks, and Profile.
Created six dedicated, theme-consistent screens under `demo/lib/screens/` preserving tab state via `IndexedStack` and wired quick-access navigation actions on Home and Bookmarks.
Styled `bottomNavigationBarTheme` in `demo/lib/theme/app_theme.dart` using emerald green (`#059669`) for selected items and muted grey (`#6B7280`) for unselected items on a white surface.
Updated `demo/test/widget_test.dart` to verify tab switching across all 6 screens at mobile resolution; `flutter analyze` reported 0 issues and `flutter test` passed (2/2).

### Keylogger Report
The active log `setup/keylogger/Windows/logs/2026-12-31__12-00-08.log` grew from 2,069 bytes to 2,214 bytes during this step.
No secret keywords were detected in the log scan, and raw `.log` files remain uncommitted.
The earlier log `2026-12-31__11-50-54.log` remains unchanged from the initial session.

---

## [217c828] - 2026-12-31 12:43:00 IST

- **Progression**: `b64d5b9` --> `7e77ea4` --> `217c828`
- **Old Commit Hash**: `3e4f083`
- **New Commit Hash**: `217c828`
- **Timestamp (IST)**: `2026-12-31 12:43:00 IST`
- **Commit Message**: `feat(theme): add modern emerald green, white, and light grey theme`

### Progression Summary
Added `demo/lib/theme/app_theme.dart` with design tokens (`AppColors`, `AppSpacing`, `AppRadii`) and a Material 3 light theme using emerald green (`#059669`), white (`#FFFFFF`), and light grey (`#F3F4F6`).
Updated `demo/lib/main.dart` with rounded cards, readable typography, consistent spacing, simple Material icons, palette swatches, a quick counter card, and UI component previews.
Updated `demo/test/widget_test.dart` to verify the emerald green theme colors, rendered sections, and counter increment/reset behavior.
Verified `flutter pub get`, `flutter analyze` (0 issues), and `flutter test` (2/2 passed).

### Keylogger Report
The active log `setup/keylogger/Windows/logs/2026-12-31__12-00-08.log` grew from 1,897 bytes to 2,069 bytes during this step.
No secret keywords were detected in the log scan, and raw `.log` files remain uncommitted.
The earlier log `2026-12-31__11-50-54.log` remains unchanged from the initial session.

---

## [b64d5b9] - 2026-12-31 12:38:30 IST

- **Progression**: `9942621` --> `b64d5b9`
- **Old Commit Hash**: `9942621`
- **New Commit Hash**: `b64d5b9`
- **Timestamp (IST)**: `2026-12-31 12:38:30 IST`
- **Commit Message**: `feat(demo): add new Flutter Android app named demo`

### Progression Summary
Created a new Flutter Android application named `demo` (`com.example.demo`) using Flutter 3.50.4 and Dart 3.14.4.
Added 27 project files under `demo/` including `pubspec.yaml`, `lib/main.dart`, `test/widget_test.dart`, and Android Gradle configuration (`compileSdk`/`targetSdk` 36, `minSdk` 24, Java 17).
Kept the existing `Source-Code/` template untouched and excluded build artifacts and `android/local.properties` from version control.
Verified `flutter analyze` (0 issues) and `flutter test` (1/1 passed); `flutter build apk --debug` was canceled while running Gradle 9.5.0 before completing.

### Keylogger Report
Two session logs exist in `setup/keylogger/Windows/logs/`: `2026-12-31__11-50-54.log` and `2026-12-31__12-00-08.log` (1.9 KB, actively locked by the keylogger process).
The newest log records typing the prompt to create a new Flutter mobile app named `demo` with Dart and Android configuration, followed by the request to commit and push everything to GitHub.
No secret keywords were detected in the log scan, and raw `.log` files remain uncommitted.
The earlier log matches the initial VS Code session asking to push the repository and inspect project dependencies.

---

## [a2b4a70] - 2026-12-10 23:51:22 IST

- **Progression**: `a46535e` --> `57bde24` --> `a2b4a70`
- **Old Commit Hash**: `a46535e`
- **New Commit Hash**: `a2b4a70`
- **Timestamp (IST)**: `2026-12-10 23:51:22 IST`
- **Commit Message**: `chore(template): single-copy agent layout and 5-step build prompt`

### Progression Summary
Removed the duplicate root .agents/, keylogger/ and .opencode/commands copies so setup/ is the single home for the agent.
Added a root opencode.json that registers the nested skill, loads setup/AGENTS.md and defines /commit from setup/COMMIT_COMMAND.md.
Renamed the app folder SRC/ to Source-Code/ and rewrote PROMPT.md as a five-step build plan with commit checkpoints, screenshots, APK and AAB output.
Deleted the 53.63 MB apk/app-release.apk artifact and repointed setup docs, SKILL.md and update_changelog.py to setup/ paths.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-10__22-20-26.log (6.8 KB) covers this session in VS Code on application-02.
It records the OpenCode chat asking which files matter, the request to stop duplicating the agent, and the SRC to Source-Code rename.
It also shows edits to PROMPT.md, README.md and COMMIT_COMMAND.md, plus typing /commit.
A newer log, 2026-12-10__23-00-00.log, is empty, and no root keylogger/ logs exist because that folder was removed.

---

## [a46535e] - 2026-12-10 22:34:40 IST

- **Progression**: `None (Initial Commit)` --> `a46535e`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `a46535e`
- **Timestamp (IST)**: `2026-12-10 22:34:40 IST`
- **Commit Message**: `first commit on the opencode`

### Progression Summary
Added the commit-progression-changelog-builder skill and the /commit slash command.
Documented the mandatory two-commit changelog workflow in AGENTS.md and PROMPT.md.
Promoted the keylogger to keylogger/ with logs/.gitkeep tracked and binaries/logs ignored.
Captured the initial project template (docs, assets, APK) in the repository's first commit.

### Keylogger Report
keylogger/Windows/logs/ contains only .gitkeep; no promoted-keylogger .log exists for this session.
The active keylogger is klog_main.exe (pid 11636) running from setup/keylogger/Windows/, writing to setup logs.
Its newest log, 2026-12-10__22-20-26.log, records the VS Code edits and git add/commit typing behind this commit.
No root-path keylog matched this commit; start the promoted keylogger/Windows copy to populate that folder.

---
