# Food

**Find food fast. Log with one tap. Understand what you ate.**

Food is a local-first calorie and nutrition tracker for iOS and Android, built with Flutter. Browse 300+ Indian staples with real photos, log meals in seconds, and get daily insights on macros, sugar, satiety, digestion, and estimated body impact — all stored on your device.

Inspired by the speed and card-heavy layout of Zepto and Blinkit, with a dark UI and orange accent (`#FF5A1F`).

---

## Screenshots

| Home | Search | Plan |
|:---:|:---:|:---:|
| ![Home screen](docs/screenshots/home.png) | ![Search screen](docs/screenshots/search.png) | ![Plan screen](docs/screenshots/plan.png) |

| Food detail | Insights & alternatives | Edit log | Add custom food |
|:---:|:---:|:---:|:---:|
| ![Food detail](docs/screenshots/food-detail.png) | ![Food detail insights](docs/screenshots/food-detail-insights.png) | ![Edit log](docs/screenshots/edit-log.png) | ![Add food](docs/screenshots/add-food.png) |

---

## Features

### Home
- Swipeable **macro cards** — calories, protein, fat, carbs for today
- **Eat mindfully** carousel — daily-rotating tips on portions, pairings, and organ benefits
- Horizontal food rows: **Recent**, **Quick add**, **High protein**, and more
- Tap `+` on any card to log instantly; tap the card for full detail

### Search
- Two-column **grid** of foods with real images
- Filter chips: All, High protein, Low carb, Veg, and more
- One-tap logging from the grid
- `+` in the app bar opens **Add custom food**

### Plan
- **Date strip** — view and edit any past or future day
- Daily macro totals, **sugar in teaspoons** (with spoon icons), and **body impact** silhouette
- Meal timeline (Breakfast · Lunch · Dinner · Snacks) with reorder, edit, and delete
- Digestion gaps, satiety, and vitamin aggregates between meals

### Food detail
- Portion stepper with live macro recalculation
- Sugar spoons, satiety ring, vitamins & minerals
- **Better alternatives** — similar foods with stronger protein, satiety, or sugar profiles
- Log to today or the date you came from

### Custom foods
- Add your own items with optional gallery or camera photo
- Stored locally in Drift alongside the seed catalog

---

## Tech stack

| Layer | Choice |
|-------|--------|
| Framework | Flutter 3.x (iOS + Android) |
| State | [Provider](https://pub.dev/packages/provider) |
| Persistence | [Drift](https://drift.simonbinder.eu/) (SQLite) |
| Seed catalog | `assets/data/foods.json` → Drift on first launch |
| Images | Bundled assets + local files for custom foods |

All data stays on-device. No account, no cloud sync in v1.

---

## Getting started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) `>= 3.5.3`
- Xcode (iOS) or Android Studio / SDK (Android)

### Install & run

```bash
git clone <repo-url>
cd food
flutter pub get
flutter run
```

### Regenerate Drift code

Only needed after changing database tables in `lib/data/database/`:

```bash
dart run build_runner build --delete-conflicting-outputs
```

### Run tests

```bash
flutter test
```

---

## Project structure

```
lib/
├── app.dart                 # App bootstrap + providers
├── config/                  # Home section definitions
├── core/                    # Nutrition utils, education content, insights
├── data/
│   ├── database/            # Drift tables + generated code
│   ├── models/
│   ├── repositories/
│   └── services/            # Seed, images
├── features/
│   ├── home/
│   ├── search/
│   ├── plan/
│   ├── food_detail/
│   ├── add_food/
│   └── shell/               # Bottom nav shell
├── providers/
├── theme/
└── widgets/                 # Shared UI (macro cards, food image, etc.)

assets/
├── data/foods.json          # Seed catalog (~311 foods)
├── images/foods/            # Real food photos
└── logo/
```

---

## How it works

1. **First launch** — `SeedService` reads `foods.json` and inserts foods into Drift. Bundled images resolve via the `FoodImage` widget.
2. **Logging** — Each tap creates a `LogEntry` row (food ID, portion, meal, date, sort order). Totals are computed on read.
3. **Custom foods** — Saved with `isCustom: true`; optional photo copied to app documents.
4. **Insights** — Sugar spoons, satiety, digestion timeline, and body impact are **estimates for awareness**, not medical advice.

Default daily goals (until Settings ships): **2000 kcal · 150g protein · 65g fat · 250g carbs**.

---

## Documentation

Product requirements, architecture, and build phases live in [`docs/IMPLEMENTATION_PLAN.md`](docs/IMPLEMENTATION_PLAN.md). Read it before adding features.

---

## Roadmap (v2+)

- Cloud sync
- Barcode scan / AI food recognition
- Fuzzy search aliases
- Full Settings screen (goals, units)
- Medical-grade accuracy

---

## License

Private project — not published to pub.dev (`publish_to: 'none'`).
