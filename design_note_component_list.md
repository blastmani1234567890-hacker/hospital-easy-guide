# Hospital Easy Guide AI — Design Note & Component List

## 1. Color Tokens

| Token | Hex | Usage |
| :--- | :--- | :--- |
| `surface` | `#FFFFFF` | Primary page and table row background |
| `surface-secondary` | `#F7F8FA` | Secondary cards, table headers, spoken reply container |
| `outline` | `#E3E7EE` | 1px dividers and card borders |
| `on-surface` | `#0F1B2D` | Headings, primary labels, table titles |
| `on-surface-variant` | `#4A5568` | Body copy, metadata, secondary labels |
| `primary` | `#1F6FEB` | Primary buttons, active navigation, active floor 2px left edge (<5% screen area) |
| `secondary` | `#6D5BD0` | Secondary room badges and highlights |
| `error` | `#D92D20` | Fixed bottom emergency bar and 3px left border on overdue rows |

## 2. Typography & Scripts

- **UI Sans:** `Inter` paired with `Noto Sans Tamil`, `Noto Sans Devanagari`, `Noto Sans Telugu`, `Noto Sans Malayalam`, `Noto Sans Kannada`, `Noto Sans Bengali`, `Noto Sans Gujarati`, `Noto Sans Gurmukhi`, and `Noto Sans Arabic` (with `dir="rtl"` for Urdu).
- **Headings:** `28px` (mobile) to `36px` (desktop), semibold (`600`).
- **Body:** Minimum `16px`, line height `1.6` (`26px`).
- **Monospace:** `JetBrains Mono` (`tabular-nums`) for room numbers, bed codes, and medication times.
- **Icons:** `Lucide` (`1.5px` stroke width).

## 3. Spacing, Radius & Accessibility

- **Spacing Scale:** `4px` (`xs`), `8px` (`sm`), `16px` (`md`), `24px` (`lg`), `32px` (`xl`), `48px` (`2xl`).
- **Corner Radius:** `8px` (`rounded-lg`) across buttons, inputs, cards, and panels.
- **Touch Targets:** Minimum `44px` (`min-h-11` / `w-11 h-11`) on every interactive element, with visible focus rings.

## 4. Component List (React + Tailwind CSS Export)

1. `AppHeader` — Brand mark, primary navigation (`Guide`, `Medicine times`, `Bed checks`, `Voice check`), 11-language native dropdown switcher, and staff sign-in link.
2. `EmergencyBar` — Fixed bottom alert bar with `4px` `#D92D20` left edge (right edge in RTL).
3. `SafetyFooter` — Non-medical-advice disclaimer rendered on every screen.
4. `DepartmentSearchBar` — Search input (`16px`), microphone trigger (`44px`), and `Speak` primary button.
5. `SpokenReplyCard` — Room badge (`JetBrains Mono`), department title, transcript text, `Hear again`, `Stop voice`, `Normal`/`Slow` rate toggle, and `voiceMissing` fallback alert.
6. `DepartmentDirectory` — Numbered `01`–`06` list with floor and room codes.
7. `FloorBandsPanel` — Three horizontal floor bands with `2px` `#1F6FEB` left edge on the active floor.
8. `DueReminderBanner` — Top alert banner with `Mark given`, `Snooze` (`5`/`10`/`15` min), and `Dismiss` actions.
9. `MedicineTable` & `ReminderSlideOver` — Staff medication table (`3px` red left border on overdue rows) and slide-over form drawer.
10. `BedChecksPanel` & `BedChecksTable` — Ward/bed code form with 5-item care checklist and interval table.
11. `VoiceCheckTable` — Pronunciation-expanded phrase tester with `Play`, `Correct`, and `Flag` actions.
12. `StaffAuthSplit` — Split-screen Sign In / Sign Up form with plain ward access statement.
