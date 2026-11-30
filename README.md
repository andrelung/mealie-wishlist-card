<p align="center"><img src="images/icon.png" width="128" alt="Mealie Wishlist icon"></p>

# Mealie Wishlist Card

A Home Assistant dashboard card for [Mealie](https://mealie.io). It shows your meal plan for the next days and puts a big **"Wish a meal"** button into every empty slot. Anyone in the household can tap it, pick a recipe and it lands in the Mealie meal plan – no sub-menus.

<p align="center">
  <img src="images/card.png" width="520" alt="Mealie Wishlist card: meal plan for the next days with 'wish a meal' buttons in empty slots">
</p>

## Features

- Meal plan for today and the next days – the number of days is configurable, the list simply continues downwards
- Any combination of meal types as columns (breakfast, lunch, dinner, side, dessert, snack, drink)
- Empty slot → one tap on **"Wish a meal"** opens the recipe picker
- Picker sections, configurable and in any order:
  - search with autocomplete
  - **pinned options**: recipes from chosen Mealie categories/tags or by name, plus options without a recipe (e.g. "Leftovers", "Cook from the pantry") that are added as meal plan notes
  - favourites (recipes with a rating at or above a threshold, shuffled)
  - most cooked (counted from your meal plan history)
  - not cooked in a while (meal plan history and Mealie's "last made")
  - random recipes
- Search: add the typed name as a meal (meal plan note without recipe) or jump to *Create recipe* in Mealie
- Tap a recipe and it is wished – an optional confirmation can be switched on
- Tap on a planned recipe: details (image, description; times, servings and ingredients behind a *Details* toggle) with *Open in Mealie*, *Swap meal* and *Remove from plan* – each action can be disabled, or the tap can open Mealie / the picker directly / do nothing
- Header (title, subtitle, icon) freely configurable, each part can be hidden
- German and English, follows the Home Assistant language
- Visual editor
- Uses only the official Home Assistant Mealie integration – no Mealie token in your dashboard

<p align="center">
  <img src="images/picker.png" width="420" alt="Recipe picker with search, favourites, most cooked, not cooked in a while and random">
  <img src="images/details.png" width="420" alt="Details of a planned recipe with actions">
</p>

## Bonus: Next meal tile

The same file also provides `custom:mealie-next-meal-card` – a small tile in the style of the Home Assistant button card for your start page. It shows the next planned meal (e.g. *Today, Dinner: Gnocchi*) and opens your meal plan dashboard on tap.

<p align="center">
  <img src="images/next-meal.png" width="300" alt="Next meal tile with icon: Meal plan, Today · Gnocchi with spinach">
  <img src="images/next-meal-image.png" width="300" alt="Next meal tile with the recipe image instead of the icon (show_image)">
</p>

```yaml
type: custom:mealie-next-meal-card
config_entry_id: 01ABCDEF...
navigation_path: /mealie-wishlist
meals: [lunch, dinner]      # optional, empty = all
```

Options: `name`, `icon`, `color`, `days` (look ahead, default 7), `show_image` + `url` (recipe image instead of icon), `meal_times` (when a meal counts as over; defaults breakfast 10:30, lunch 14:30, snack 17:00, dinner 21:00).

## Requirements

- Home Assistant 2026.9 or newer with the [Mealie integration](https://www.home-assistant.io/integrations/mealie/) set up
- Mealie 3.2 or newer (requirement of the integration)

## Installation

### HACS

1. In HACS, search for **Mealie Wishlist** and download it. HACS registers the dashboard resource for you.
2. Reload your browser.

### Manual

Copy `dist/mealie-wishlist-card.js` to `config/www/` and add `/local/mealie-wishlist-card.js` as a *JavaScript module* under Settings → Dashboards → ⋮ → Resources.

## Configuration

Add the card via the dashboard editor ("Mealie Wishlist") or in YAML:

```yaml
type: custom:mealie-wishlist-card
config_entry_id: 01ABCDEF...          # your Mealie integration (picked in the visual editor)
title: Mealie Wishlist
subtitle: What would you like to eat?
days: 7
meals: [breakfast, lunch, dinner]
wish_label: Wish a meal
picker: [search, favorites_random, most_cooked, not_cooked_lately, random]
url: https://mealie.example.com        # for images and "Open in Mealie"
```

| Option | Default | Description |
|---|---|---|
| `config_entry_id` | – | **Required.** Mealie integration entry |
| `show_header` | `true` | Show the header row |
| `title` / `subtitle` | translated | Header texts; `""` hides one |
| `icon` | `mdi:silverware-fork-knife` | Header icon; `""` hides it |
| `days` | `3` | Number of days starting today (1–31) |
| `meals` | `[dinner]` | Meal types shown as columns |
| `wish_label` | translated | Text of the wish button |
| `picker` | all | Picker sections and their order: `search`, `pinned`, `favorites_random`, `most_cooked`, `not_cooked_lately`, `random` |
| `picker_items` | `4` | Recipes per section (not for search and pinned) |
| `pinned_title` | translated | Heading of the pinned section |
| `pinned_category_ids` | `[]` | IDs of Mealie categories whose recipes are always pinned (picked from a list in the editor) |
| `pinned_tag_ids` | `[]` | IDs of Mealie tags whose recipes are always pinned (picked from a list) |
| `pinned_recipe_ids` | `[]` | IDs of single recipes that are always pinned (picked from a list) |
| `pinned_notes` | `[]` | Pinned options without a recipe; added as meal plan notes |
| `pinned_exclude_elsewhere` | `true` | Hide pinned recipes from the other sections |
| `history_days` | `180` | Days of meal plan history used for the statistics |
| `favorites_min_rating` | `4` | A recipe counts as favourite from this rating |
| `confirm_wish` | `false` | Ask before saving a wish |
| `autofocus_search` | `true` | Focus the search field when the picker opens (type right away; opens the on-screen keyboard on tablets) |
| `recipe_tap_action` | `details` | Tap on a planned recipe: `details`, `mealie`, `change`, `none` |
| `allow_open_mealie` | `true` | Show *Open in Mealie* in the details (needs `url`) |
| `allow_change` | `true` | Allow swapping a planned recipe |
| `allow_remove` | `true` | Allow removing a planned recipe |
| `show_images` | `true` | Show recipe images (needs `url`) |
| `url` | – | Mealie URL, reachable from the device showing the dashboard |
| `mealie_group_slug` | `home` | Group part of recipe links |
| `language` | HA language | `de` or `en` |
| `max_width` | – | Optional maximum width of the **whole card**, e.g. `900px` (the card is centred) |
| `tile_min_height` | `64` | Minimum height of **each slot** (recipe tile or wish button) in px |
| `allow_free_text` | `true` | Search: always offer to add the typed name as a meal (below the results) |
| `allow_create_recipe` | `true` | Search: always offer the link to Mealie's *Create recipe* form (needs `url`) |

Theme variables: `--mealie-wishlist-accent` (defaults to `--primary-color`), `--mealie-wishlist-text-backdrop` (opacity of the text strip over recipe images, default `70%`), `--mealie-wishlist-max-width` (defaults to a width that fits the number of meal columns; the card is centred). In a narrow column the meals wrap below each day with a small label.

**Width:** the card fills the space it gets. In a *sections* view set it in the card's *Layout* tab (grid columns) and widen the section if needed; alternatively use `max_width` or a *panel* view.

## Notes

- "Most cooked" counts how often a recipe was on the meal plan in the last `history_days` days, not how often it was really cooked: the Home Assistant integration does not expose Mealie's recipe timeline ("I made this"). Mealie itself treats planned meals the same way – a daily task marks every recipe on today's meal plan as made and sets its "last made" date. "Not cooked in a while" uses the meal plan and Mealie's "last made" date.
- Home Assistant's `mealie.get_recipes` returns at most 100 recipes; with more recipes the search additionally asks Mealie, the other sections use the first 100.
- The Home Assistant integration cannot create recipes. "Add as a meal" therefore creates a meal plan *note* with that name; the *Create recipe* link opens Mealie's own form (needs `url`).
- Favourites are based on the recipe rating, because the Home Assistant integration does not expose Mealie's per-user favourites.

## License

MIT
