# NFT Bazaar (Flutter Material 3 App)

**Interactive Browser Preview:** [ahsankhizar5.github.io/NFT-Bazaar-Flutter-App](https://ahsankhizar5.github.io/NFT-Bazaar-Flutter-App/)

![NFT Bazaar Prism Gallery Preview](git-images/prism-hero.png)

I've built **NFT Bazaar** in **Flutter (Dart)** using **Material Design 3** (`useMaterial3: true`), `LayoutBuilder` responsive constraints, and zero heavy state-management dependencies. If you don't want to install Android Studio or Xcode just to inspect my mobile UI work, you can open the live browser preview above. You'll be able to tap through the Home feed, Search filters, NFT Detail bid modal, Shopping Cart, and ETH Wallet using the exact 6 PNG artworks bundled in `assets/nfts/`.

## Why I Built It This Way

Most Flutter marketplace templates pull in ten packages before they've rendered a single card, so they break as soon as Dart updates. I wanted a clean Figma-to-Flutter reference that stays lean, doesn't overflow on compact phones, and runs offline without waiting on Web3 RPC keys. You'll find **20 Dart files** (`2,849` lines of code) split into models, screens, and modular widgets that you can read in one sitting.

## What Is Inside `lib/`

- **8 Working Screens (`lib/screens/`):**
  - `home_screen.dart`: Trending carousel, Top Sellers strip, Recent 2-column grid, and rounded bottom bar (`dot_navigation_bar`).
  - `search_screen.dart`: Live keyword search with category filtering across all 17 items.
  - `nft_detail_screen.dart`: Full collectible view with creator/owner badges, favorite toggle, and bid confirmation via `BidSuccessDialog`.
  - `favorites_screen.dart`: Saved items board.
  - `cart_screen.dart`: Cart item removal, ETH subtotal calculation, and checkout confirmation.
  - `profile_screen.dart`: Tabbed collector profile (`My Work` and `Liked`).
  - `wallet_screen.dart`: Violet-to-blue ETH balance card (`254.85 ETH`), balance actions, and timestamped transaction rows.
  - `notifications_screen.dart`: Activity log for bids and sales.
- **9 Reusable UI Widgets (`lib/components/`):** `ProductCard`, `ScrollableProduct`, `ProductInfoCard`, `FixedInfoProductCard`, `CreatorCard`, `OwnerCard`, `PriceCard`, `TopSeller`, and `BidSuccessDialog`.
- **17 Local Collectibles (`lib/models/nft_item.dart`):** Deterministic sample catalog across 11 art categories so the app boots immediately and won't fail when you aren't connected to a testnet.

## Tech Stack & Design System

| Layer | Implementation |
| :--- | :--- |
| Framework | Flutter SDK (Dart `>=2.17.1 <3.0.0`), Material Design 3 |
| Navigation & State | `StatefulWidget` (`setState`) + Flutter `Navigator` |
| Packages | `cupertino_icons`, `dot_navigation_bar` |
| Color Tokens (`lib/colors.dart`) | `#FAFAFA` surface, `#3D0679` -> `#8839E3` royal violet gradient, `#00E9FF` -> `#00CCF5` cyan accent |
| Figma Source | [NFT Bazaar Figma UI by Ahsan Khizar](https://www.figma.com/design/bscqGMJzqlk5zu6YYrobSM/NFT-Bazaar-%E2%80%93-Flutter-App-UI-by-Ahsan-Khizar?node-id=36-6&p=f&t=iMBGcag3AlhP7cI8-0) |

## Run Locally

1. Clone my repo and install Flutter dependencies:

```bash
git clone https://github.com/ahsankhizar5/NFT-Bazaar-Flutter-App.git
cd NFT-Bazaar-Flutter-App
flutter pub get
```

2. Run the catalog and widget tests so you know everything passes on your machine:

```bash
flutter test
```

3. Launch on your connected phone or emulator:

```bash
flutter devices
flutter run
```

4. Build an Android release bundle when you're ready to test on hardware:

```bash
flutter build apk --release
flutter build appbundle --release
```

## Project Structure

```text
NFT-Bazaar-Flutter-App/
├── assets/
│   ├── logo.png
│   └── nfts/                  # 6 bundled PNG artworks
├── docs/                      # Live interactive GitHub Pages preview
├── lib/
│   ├── main.dart              # Material 3 entry point
│   ├── colors.dart            # Brand color & gradient tokens
│   ├── models/nft_item.dart   # 17 NFT items + trending/top-seller helpers
│   ├── screens/               # 8 interactive marketplace screens
│   └── components/            # 9 modular Flutter widgets
└── test/widget_test.dart      # Catalog unit tests + MyApp smoke test
```

## License & Author

Released under the [MIT License](LICENSE). If you're wiring this starter to a live backend or Web3 API, you don't have to rewrite the UI; swap out `lib/models/nft_item.dart` and keep the widget layer intact.

Built by **Ahsan Khizar** | [Portfolio (ahsankhizar.me)](https://ahsankhizar.me) | [LinkedIn](https://www.linkedin.com/in/ahsankhizar5/) | [GitHub](https://github.com/ahsankhizar5)
