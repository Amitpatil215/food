# Food — Implementation Plan

> **Source of truth** for product requirements, architecture, and build phases.  
> Always read and follow this document when implementing features in this repo.

**Last updated:** 2025-06-24  
**Platform:** Flutter (iOS + Android)  
**Stack:** Provider · Drift · JSON seed · bundled + local images

---

## Table of contents

1. [Product goal](#1-product-goal)
2. [Decisions log](#2-decisions-log)
3. [Design system](#3-design-system)
4. [Navigation](#4-navigation)
5. [Screens](#5-screens)
6. [Add custom food screen](#6-add-custom-food-screen)
7. [Enriched insights](#7-enriched-insights)
8. [Data architecture](#8-data-architecture)
9. [JSON seed format](#9-json-seed-format)
10. [Provider layer](#10-provider-layer)
11. [File structure](#11-file-structure)
12. [Build phases](#12-build-phases)
13. [Interaction matrix](#13-interaction-matrix)
14. [Edge cases](#14-edge-cases)
15. [Acceptance criteria](#15-acceptance-criteria)
16. [V1 scope](#16-v1-scope)
17. [Copy & tone](#17-copy--tone)

---

## 1. Product goal

Help users **find food fast**, **log with one tap**, and **understand what they ate** — macros, micros, sugar, satiety, digestion, and estimated body impact — day by day, including past and future dates.

**Experience reference:** Zepto / Blinkit — dark, fast, card-heavy, orange urgency.

**Storage:** Local-only. Seed catalog from JSON on first install; user can add custom foods. All logs persist in Drift.

---

## 2. Decisions log

| Topic | Decision |
|-------|----------|
| App name | **Food** |
| State management | **Provider** |
| Local persistence | **Drift** (SQLite) |
| Seed catalog | `assets/data/foods.json` → inserted into Drift on first install |
| Seed images | Bundled under `assets/images/foods/` |
| Custom food images | Gallery or camera via `image_picker`, **optional** |
| Custom food storage | Local file in app documents + row in Drift (`isCustom: true`) |
| Logo | Generated — orange `#FF5A1F` on dark `#0F0F0F`, food/calorie vibe |
| Default macro goals | 2000 kcal · 150g protein · 65g fat · 250g carbs (until Settings exists) |
| Seed food count | ~15–30 Indian staples (see [Seed food list](#seed-food-list)) |

---

## 3. Design system

### Colors

| Token | Hex | Use |
|-------|-----|-----|
| Background | `#0F0F0F` | Scaffold |
| Card surface | `#1A1A1A` | Cards, tiles |
| Brand accent | `#FF5A1F` | CTAs, active nav, kcal, surplus |
| Kcal | `#FF5A1F` | Macro — calories |
| Protein | `#3B82F6` | Macro — protein |
| Fat | `#F59E0B` | Macro — fat |
| Carbs | `#22C55E` | Macro — carbs |
| Text primary | `#FFFFFF` | Headings, values |
| Text secondary | `#9CA3AF` | Subtitles, hints |

### Typography & components

- Font: system default (Roboto / SF Pro) or Inter if added later
- Card radius: `12`
- Grid search: 2 columns (`GridView.count(crossAxisCount: 2)`)
- Macro strip: `PageView` with swipe + dot indicator
- Motion: 200ms ease on taps; bottom sheets for edit; `SnackBar` toast on quick-add

### Flutter widgets (preferred)

| UI pattern | Widget |
|------------|--------|
| Macro swipe | `PageView` |
| Search results | `GridView.count` (not list) |
| Home sections | Horizontal `ListView` |
| Meal reorder | `ReorderableListView` |
| Body silhouette | `CustomPainter` or `flutter_svg` |
| Food image | `FoodImage` widget (resolves asset vs local path) |

---

## 4. Navigation

```
BottomNav: [ Home | Search | Plan ]
```

| Tab | Role |
|-----|------|
| **Home** | Today at a glance + browse food sections |
| **Search** | Find & add food (2-col grid) |
| **Plan** | Day-wise log, edit, enriched insights |

### Deep links (in-app)

| From | To |
|------|-----|
| Home macro tap | Plan tab, today selected |
| Home search bar tap | Search tab, keyboard focused |
| Food card body tap | Food Detail |
| Food `+` button | Log with default portion, toast (no detail page) |
| Plan meal `+` | Search → log to that meal + selected date |
| Search app bar `+` | Add Custom Food screen |

---

## 5. Screens

### 5.1 Home

```
┌─────────────────────────────────┐
│ [Logo] Food                     │
├─────────────────────────────────┤
│ [Kcal] [Protein] [Fat] [Carbs]  │  ← PageView, swipe L/R
├─────────────────────────────────┤
│ 🔍 Search food...               │  ← tap → Search tab
├─────────────────────────────────┤
│ Recent             See all →    │  ← hidden until first log
│ ┌────┐ ┌────┐ ┌────┐ ...       │
│ Quick add          See all →    │
│ ┌────┐ ┌────┐ ┌────┐ ┌────┐    │  ← horizontal scroll
│ │img │ │img │ │img │ │... │    │  real food images
│ └────┘ └────┘ └────┘ └────┘    │
│ High protein                    │
│ ┌────┐ ┌────┐ ...               │
└─────────────────────────────────┘
```

| Element | Requirement |
|---------|-------------|
| App bar | App logo + "Food" title |
| Macro strip | 4 cards in `PageView`: value/goal, progress bar, semantic color. Swipe syncs dots. |
| Macro tap | Navigate to Plan, today selected |
| Search bar | Fake input (not editable on Home). Tap → Search + autofocus |
| Food sections | Config-driven section labels + food ID lists; **Recent** is dynamic from last 10 logged foods |
| Food card | **Real image**, name, kcal, portion + protein line, orange `+` bottom-right |
| Card body tap | Food Detail |
| `+` tap | Log to today, default portion, toast |

**Sections (v1):** Recent (last 10 logged, dynamic), Quick add, High protein, Low cal, Veg.

---

### 5.2 Search

```
┌─────────────────────────────────┐
│ [+]  🔍 Paneer...               │  [+] → Add Custom Food
│ [All] [High protein] [Low carb] [Veg] [Recent]
│ 12 results                      │
│ ┌──────────┐ ┌──────────┐      │
│ │  image   │ │  image   │      │  2-col GridView
│ │ Paneer.. │ │ Jeera..  │      │
│ │ 320 kcal │ │ 180 kcal │      │
│ │ 200g•18p │ │ 150g•4p  │      │
│ │        + │ │        + │      │
│ └──────────┘ └──────────┘      │
└─────────────────────────────────┘
```

| Element | Requirement |
|---------|-------------|
| Layout | **2-column grid tiles** (not list) |
| Search | Filter Drift `food_items` by name (case-insensitive) |
| Filter chips | Stackable: All, High protein, Low carb, Veg, Recent (last 10 logged) |
| Tile body tap | Food Detail |
| `+` tap | Log today, default portion, toast |
| Empty state | "No results" + clear filters CTA |

---

### 5.3 Plan / History

```
┌─────────────────────────────────┐
│ Mon Tue Wed Thu Fri Sat Sun     │  infinite date strip
├─────────────────────────────────┤
│ 1240kcal  68p  52f  95c         │  daily macro tiles
├─────────────────────────────────┤
│ Breakfast                    +  │
│  Scrambled eggs  180 kcal  ✎ ≡  │
│  Chapati         120 kcal  ✎ ≡  │
│ ── 8:30 AM · Digesting ──────── │
│ Lunch                        +  │
│  Paneer butter.. 320 kcal  ✎ ≡  │
│ ── Body impact ──────────────── │
│ ── Satiety today ────────────── │
│ ── Sugar: 4.5 tsp ───────────── │
│ ── Vitamins aggregate ───────── │
│ Dinner                       +  │
│ Snacks                       +  │
└─────────────────────────────────┘
```

| Element | Requirement |
|---------|-------------|
| Date strip | Infinite past + future. Today = orange highlight. **Future days editable** |
| Daily macros | Sum of `log_entries` for selected date |
| Meal sections | Breakfast, Lunch, Dinner, Snacks |
| Meal header `+` | Search → log to that meal + date |
| Food row | Name, portion, kcal. **✎** edit portion. **≡** drag reorder. Swipe/long-press → delete |
| Row tap | Food Detail (with date + meal context) |
| Edit sheet | Portion stepper (min 10g, snap 50/100/150/200), meal reassignment |
| Empty meal | "Nothing logged. Tap + to add." |

---

### 5.4 Food Detail

```
┌─────────────────────────────────┐
│         [food image]            │
│   Paneer butter masala          │
│   [High protein] [Veg]          │
│ ┌────┬────┬────┬────┐           │
│ │kcal│ pro│ fat│carb│           │  live recalc on portion
│ └────┴────┴────┴────┘           │
│ Portion:  [ − ]  200g  [ + ]    │
│ Sugar: 6g = 1.5 tsp  🥄🥄○      │
│ Satiety: ████████░░  ~2.5h      │
│ Vitamins & minerals             │
│  Vit A  540 IU  Eyes/skin  ██   │
│ Sodium, Cholesterol, Fibre      │
│ [ Log to today / Log to Wed 18 ]│
└─────────────────────────────────┘
```

| Element | Requirement |
|---------|-------------|
| Hero | Real image (asset or local), name, category badges |
| Macro row | 4 tiles; scale with portion in real time |
| Portion stepper | Min 10g. Snap: 50, 100, 150, 200 |
| Sugar | Grams + tsp (`g / 4`) + spoon visualizer |
| Satiety | Per-food bar + minutes + one-line reason |
| Micros | Vitamins with % RDA + body-function label |
| Log CTA | "Log to today" or "Log to [date]" when opened from Plan |

---

## 6. Add custom food screen

Reachable from Search app bar `+`. Same screen used for edit when `foodId` is passed.

### Fields

| Field | Required | Notes |
|-------|----------|-------|
| Name | Yes | Text input |
| Image | No | Gallery or camera; saved to `app_documents/food_images/{uuid}.jpg` |
| kcal / protein / fat / carbs per 100g | Yes | Numeric |
| Sugar, sodium, calcium, iron, fibre | No | Defaults to 0 |
| Default portion (g) | Yes | Default 100 |
| Tags | No | Chips: Veg, High protein, Low carb |
| Satiety score / minutes | No | Sensible defaults derived or 0 |

### Behavior

| Action | Result |
|--------|--------|
| Save (new) | `INSERT` into `food_items` with `isCustom: true`, `imageSource: local` |
| Save (edit) | `UPDATE` existing custom food only |
| Delete | Allowed only for custom foods; warn if log entries exist |
| After save | Pop back; food appears in Search grid immediately |

**Rule:** Seed foods (`isCustom: false`) are **read-only** — never editable or deletable from this screen.

---

## 7. Enriched insights

Embedded in Plan scroll (Phase 7b — after core logging works). Subtle, educational, not alarming.

### 7.1 Digestion timeline (between meals)

- Per log entry using `loggedAt`
- Shows: time eaten → phase → plain-English meaning → predicted next hunger
- Dot colors: green = active, amber = winding down, gray = done
- **Formula (v1, local):** `elapsed = now - loggedAt`; phase from elapsed + `glycemicProfile` + protein/fat ratio. No API.

### 7.2 Body impact (daily)

- Silhouette SVG with amber belly highlight scaling with calorie surplus
- `estFatStoredG = max(0, surplusKcal) / 9`
- Verdict: Deficit / Maintaining / Slight surplus / Surplus
- Linear gauge: deficit ← → surplus

### 7.3 Satiety aggregate (daily)

- Bar + "Full ~Xh more" from logged foods' `satietyMinutes` with time decay
- One-line note on protein + fiber + fat

### 7.4 Sugar spoons (daily + per food)

- `tsp = sugarGrams / 4`
- Filled/empty spoon icons
- WHO context: 6 tsp/day limit

### 7.5 Vitamins & minerals

- **Per food (Detail):** name, amount, % RDA bar, body-function label
- **Daily aggregate (Plan):** summed totals with same row format
- **Body map (optional):** annotated SVG — belly, heart, bones, brain — data-driven highlights

### Disclaimer

Footer on enriched cards: *"Estimates for awareness, not medical advice."*

---

## 8. Data architecture

```mermaid
flowchart TB
  subgraph ui [UI Layer]
    Home --> Providers
    Search --> Providers
    Plan --> Providers
    FoodDetail --> Providers
    AddFood --> Providers
  end

  subgraph state [Provider Layer]
    FoodProvider
    LogProvider
    DateProvider
    SettingsProvider
  end

  subgraph data [Data Layer]
    FoodRepo --> DriftDB
    LogRepo --> DriftDB
    SeedService --> JSON["assets/data/foods.json"]
    SeedService --> DriftDB
    ImageService --> AppDocs["app documents/"]
  end

  Providers --> FoodRepo
  Providers --> LogRepo
  AddFood --> ImageService
```

### 8.1 Drift table: `food_items`

| Column | Type | Notes |
|--------|------|-------|
| `id` | TEXT PK | UUID or slug from JSON |
| `name` | TEXT | |
| `image_path` | TEXT | Asset path OR local file path |
| `image_source` | TEXT | `asset` \| `local` |
| `is_custom` | BOOL | `false` = seeded, `true` = user-created |
| `tags` | TEXT | JSON array |
| `kcal_per_100g` | REAL | |
| `protein_per_100g` | REAL | |
| `fat_per_100g` | REAL | |
| `carbs_per_100g` | REAL | |
| `sugar_g` | REAL | per 100g |
| `sodium_mg` | REAL | |
| `calcium_mg` | REAL | |
| `iron_mg` | REAL | |
| `fibre_g` | REAL | |
| `vitamins` | TEXT | JSON map |
| `default_portion_g` | REAL | |
| `satiety_score` | REAL | 0–1 |
| `satiety_minutes` | INT | |
| `glycemic_profile` | TEXT | `low` \| `medium` \| `high` |
| `created_at` | DATETIME | |

### 8.2 Drift table: `log_entries`

| Column | Type | Notes |
|--------|------|-------|
| `id` | TEXT PK | UUID |
| `food_item_id` | TEXT FK | → `food_items.id` |
| `date` | TEXT | `yyyy-MM-dd` |
| `meal_type` | TEXT | breakfast \| lunch \| dinner \| snacks |
| `portion_grams` | REAL | min 10 |
| `logged_at` | DATETIME | exact eat time (digestion) |
| `sort_order` | INT | reorder within meal |

### 8.3 Drift table: `app_meta`

| Column | Type | Notes |
|--------|------|-------|
| `key` | TEXT PK | e.g. `seed_version` |
| `value` | TEXT | e.g. `1` |

### 8.4 Seed vs custom rules

| | Seed (JSON) | User custom |
|--|-------------|-------------|
| Source | `assets/data/foods.json` | Add Food screen |
| Image | Bundled asset | Gallery/camera → local file |
| Editable | No | Yes |
| Deletable | No | Yes (guard if logged) |
| `is_custom` | `false` | `true` |
| Re-seed on app update | Insert new IDs only | Never modified |

### 8.5 Seed flow

```
App start
  → open Drift DB
  → if seed_version missing OR seed_version < JSON version:
       read assets/data/foods.json
       for each food: INSERT IF NOT EXISTS (by id)
       write seed_version = N
  → custom foods (is_custom=true) never touched
```

### 8.6 User prefs (SharedPreferences)

- Daily goals: kcal, protein, fat, carbs
- RDA reference values for % bars

### 8.7 Derived (computed, not stored)

- Daily macros, sugar tsp, satiety aggregate, body impact, digestion phase, vitamin totals

### Seed food list

Initial ~15 staples (expand to 30):

paneer butter masala, jeera rice, chapati, dal, scrambled eggs, chicken curry, idli, dosa, biryani, salad, banana, yogurt, oats, paratha, samosa

---

## 9. JSON seed format

`assets/data/foods.json`:

```json
{
  "version": 1,
  "foods": [
    {
      "id": "paneer-butter-masala",
      "name": "Paneer butter masala",
      "imageAsset": "assets/images/foods/paneer_butter_masala.jpg",
      "tags": ["veg", "high_protein"],
      "kcalPer100g": 320,
      "proteinPer100g": 18,
      "fatPer100g": 22,
      "carbsPer100g": 12,
      "sugarG": 3,
      "sodiumMg": 580,
      "calciumMg": 180,
      "ironMg": 2.1,
      "fibreG": 1.8,
      "vitamins": { "vitA": 540, "vitB12": 0.4, "vitD": 12 },
      "defaultPortionG": 200,
      "satietyScore": 0.72,
      "satietyMinutes": 150,
      "glycemicProfile": "medium"
    }
  ]
}
```

---

## 10. Provider layer

| Provider | Responsibility |
|----------|----------------|
| `FoodProvider` | All foods, search/filter, CRUD for custom foods |
| `LogProvider` | Logs by date, add/edit/delete/reorder |
| `DateProvider` | Selected date on Plan screen |
| `SettingsProvider` | Daily macro goals |

| Repository | Key methods |
|------------|-------------|
| `FoodRepository` | `getAll`, `search`, `getById`, `insertCustom`, `updateCustom`, `deleteCustom` |
| `LogRepository` | `getByDate`, `add`, `updatePortion`, `updateMeal`, `reorder`, `delete` |
| `SeedService` | `seedIfNeeded()` |
| `ImageService` | Save picked image → `app_documents/food_images/{uuid}.jpg` |

### Dependencies (`pubspec.yaml`)

```yaml
dependencies:
  provider:
  drift:
  drift_flutter:
  sqlite3_flutter_libs:
  path_provider:
  image_picker:
  intl:
  uuid:

dev_dependencies:
  drift_dev:
  build_runner:
```

---

## 11. File structure

```
lib/
├── main.dart
├── app.dart
├── theme/
│   └── app_theme.dart
├── data/
│   ├── database/
│   │   ├── app_database.dart
│   │   └── tables/
│   ├── models/
│   │   ├── food_item.dart
│   │   └── log_entry.dart
│   ├── repositories/
│   │   ├── food_repository.dart
│   │   └── log_repository.dart
│   └── services/
│       ├── seed_service.dart
│       └── image_service.dart
├── providers/
│   ├── food_provider.dart
│   ├── log_provider.dart
│   ├── date_provider.dart
│   └── settings_provider.dart
├── config/
│   └── home_sections.dart      # section label → food IDs
├── features/
│   ├── home/
│   ├── search/
│   ├── plan/
│   ├── food_detail/
│   └── add_food/
└── widgets/
    ├── food_image.dart
    ├── macro_card.dart
    ├── food_grid_tile.dart
    ├── filter_chip_row.dart
    ├── portion_stepper.dart
    ├── sugar_spoon_row.dart
    ├── satiety_bar.dart
    ├── digestion_card.dart
    ├── body_impact_card.dart
    └── vitamin_row.dart

assets/
├── data/
│   └── foods.json
├── images/
│   └── foods/                  # real food photos
└── logo/
    ├── app_icon.png
    └── wordmark.png

docs/
└── IMPLEMENTATION_PLAN.md      # this file
```

**Constraints:** Keep source files under 200 lines; split modules if needed. ESLint equivalent: `flutter_lints`, max 300 lines per file.

---

## 12. Build phases

Execute in order. Mark phase complete in PR/commit message.

| Phase | Name | Deliverable |
|-------|------|-------------|
| **1** | Foundation | ✅ Deps, theme, logo, 3-tab shell, empty providers |
| **2** | Drift + seed | ✅ Tables, JSON seed, images, `seedIfNeeded()` |
| **3** | Providers/repos | ✅ Full data layer, filters, log CRUD, unit tests |
| **4** | Shared widgets | ✅ Macro, portion, sugar, satiety, digestion, body, vitamin widgets |
| **9** | Add custom food | ✅ Form screen, image picker, CRUD, Search nav |
| **5** | Home | ✅ Macro swipe, search shortcut, section rows |
| **6** | Search | ✅ Grid, filters, quick-add |
| **8** | Food detail | ✅ Portion, sugar, satiety, vitamins, log CTA |
| **7a** | Plan core | ✅ Date strip, meals, edit/reorder/delete/add, Plan→Search context |
| **7b** | Plan enrichments | ✅ Digestion, body impact, satiety, sugar, vitamins |
| **10** | Polish | ✅ Launcher icons, empty states, skeletons, disclaimers |

> **Note:** Add Food (phase 9) runs before Home/Search so seed + custom foods can be verified end-to-end early.

---

## 13. Interaction matrix

| Action | Result |
|--------|--------|
| Home macro swipe | Cycle macro cards |
| Home macro tap | Plan → today |
| Home search tap | Search tab, focus input |
| Home food `+` | Log today, toast |
| Home food card | Food Detail |
| Search `+` (app bar) | Add Custom Food |
| Search tile `+` | Log today, toast |
| Search tile body | Food Detail |
| Plan date tap | Load that day's logs |
| Plan meal `+` | Search → log to meal + date |
| Plan row ✎ | Edit portion sheet |
| Plan row ≡ | Reorder within meal |
| Plan row tap | Food Detail (date context) |
| Detail log | Save `LogEntry`, pop |
| Add food save | Insert/update custom food, pop |

---

## 14. Edge cases

| Case | Behavior |
|------|----------|
| Same food logged twice | Two separate `log_entries` rows |
| Portion = 0 | Blocked; floor 10g |
| Future date | Fully editable |
| Past date | Fully editable |
| No logs on day | Empty states + zero macros |
| Delete custom food with logs | Warn user; block or cascade per implementation choice |
| Delete last item in meal | Show empty state |
| Detail from Plan | CTA: "Log to [date]" |
| Seed re-run on update | Only inserts new food IDs; never overwrites custom or existing seed rows |
| Missing custom image | Show placeholder with food initial/icon |

---

## 15. Acceptance criteria

1. Swiping macro cards on Home does not navigate; tapping opens Plan on today.
2. Search shows **grid tiles**, not a list.
3. `+` on any screen logs food without opening Detail.
4. Plan shows correct totals when switching to any past/future date.
5. Reorder persists after app restart (`sort_order` in DB).
6. Portion edit updates kcal on row immediately.
7. Sugar shows `Xg = Y tsp` with spoon icons on Detail and Plan aggregate.
8. Body impact belly highlight grows with calorie surplus.
9. Digestion card appears between meals with eat time and hunger estimate.
10. All log data survives app kill.
11. JSON seed runs once; foods visible with **real images**.
12. User can add custom food with optional gallery/camera image.
13. Custom foods appear in Search grid; seed foods are not editable.
14. App logo visible in app bar / launcher.

---

## 16. V1 scope

### In

- 3 tabs, dark Zepto-style UI, app logo
- JSON seed → Drift on install (~15–30 foods, real images)
- User custom foods (Add Food screen)
- Local DB for all logs
- Grid search, horizontal home sections
- Plan: edit, reorder, add/remove, past/future
- Food detail: portion, sugar spoons, satiety, vitamins
- Plan enrichments: digestion, body impact, satiety, sugar, vitamin aggregate

### Out (v2+)

- Cloud sync
- Barcode scan / AI food recognition
- Fuzzy search aliases
- Full Settings screen (goals stubbed via SharedPreferences)
- Medical-grade accuracy

---

## 17. Copy & tone

- Digestion: educational ("Protein breaking down in stomach")
- Body impact: neutral ("Slight surplus"), not shaming
- Disclaimers on enriched cards: *"Estimates for awareness, not medical advice."*

---

## Changelog

| Date | Change |
|------|--------|
| 2025-06-24 | Phase 8 complete: Food detail with portion, sugar, satiety, vitamins, log |
| 2025-06-24 | Phase 5 complete: Home macro strip, search bar, food sections |
| 2025-06-24 | Phase 4 complete: shared insight widgets + nutrition utils |
| 2025-06-24 | Phase 2 complete: Drift DB, JSON seed, 15 foods, Search preview grid |
| 2025-06-24 | Phase 1 complete: theme, logo, nav shell, Provider scaffold |
| 2025-06-24 | Initial plan: Provider, Drift, JSON seed, custom foods, real images, logo |
