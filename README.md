# 💎 NFT Bazaar - Flutter App

<div align="center">
  <img src="git-images/first_screen.png" height="500px"/>
  <img src="git-images/second_screen.png" height="500px"/>
</div>

## 📱 About

NFT Bazaar is a modern, feature-rich Flutter application for browsing, discovering, and managing NFT collections. Built with Flutter's latest features and Material Design 3, this app provides a seamless experience for NFT enthusiasts.

## ✨ Features

### 🏠 Core Features
- **Home Screen**: Browse trending NFTs, top sellers, and recent additions
- **Search & Filter**: Real-time search with category filtering and smart recommendations
- **NFT Details**: View detailed information, creator/owner profiles, and place bids
- **Favorites**: Save and organize your favorite NFT collections
- **Shopping Cart**: Add items to cart with remove functionality and checkout flow
- **Profile Management**: View your artwork, liked items, and earnings statistics

### 💰 Advanced Features
- **Digital Wallet**: 
  - View ETH balance and USD equivalent
  - Transaction history with timestamps
  - Quick actions: Add Funds, Send, Receive
  
- **Notifications**: Stay updated with bid updates, purchases, and sales
- **Responsive Design**: Optimized for various screen sizes
- **Smooth Navigation**: Custom rounded navigation bar with intuitive icons

## 🎨 Screens

- ✅ Home Screen (Trending, Top Sellers, Recent NFTs)
- ✅ Search Screen (Live filtering & recommendations)
- ✅ NFT Detail Screen (Full info, bid placement)
- ✅ Favorites Screen (Saved collections)
- ✅ Cart Screen (Remove items, checkout)
- ✅ Profile Screen (My Work & Liked tabs)
- ✅ Wallet Screen (Balance, transactions)
- ✅ Notifications Screen

## 🛠️ Tech Stack

- **Framework**: Flutter SDK (Dart)
- **Design**: Material Design 3
- **State Management**: StatefulWidget with setState
- **Navigation**: Named routes with Navigator 2.0
- **UI Components**: Custom widgets with LayoutBuilder for responsiveness
- **Icons**: Cupertino Icons & Material Icons

## 📦 Project Structure

```
lib/
├── main.dart                 # App entry point
├── colors.dart               # Color constants
├── models/
│   └── nft_item.dart        # NFT data model (17 sample items)
├── screens/
│   ├── home_screen.dart     # Main landing page
│   ├── search_screen.dart   # Search & filter
│   ├── nft_detail_screen.dart
│   ├── favorites_screen.dart
│   ├── cart_screen.dart
│   ├── profile_screen.dart
│   ├── wallet_screen.dart
│   └── notifications_screen.dart
└── components/
    ├── product_card.dart
    ├── scrollable_product.dart
    ├── creator_card.dart
    ├── owner_card.dart
    ├── price_card.dart
    ├── top_seller.dart
    └── bid_success_dialog.dart
```

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (>=2.17.1 <3.0.0)
- Dart SDK
- Android Studio / VS Code
- Android SDK (API 36) or iOS development setup

### Installation

1. **Clone the repository**
```bash
git clone https://github.com/ahsankhizar5/NFT-Bazaar-Flutter-App
cd NFT-Bazaar-Flutter-App
```

2. **Install dependencies**
```bash
flutter pub get
```

3. **Run the app**
```bash
# Check available devices
flutter devices

# Run on connected device
flutter run

# Run in release mode
flutter run --release
```

## 📱 Build Instructions

### Android
```bash
flutter build apk --release          # Build APK
flutter build appbundle --release    # Build App Bundle for Play Store
```

### iOS
```bash
flutter build ios --release
```

### Desktop
```bash
flutter build windows --release
flutter build macos --release
flutter build linux --release
```

## 🎯 Key Highlights

- **17 Sample NFT Items**: Varied collection with different categories (Art, Music, Gaming)
- **Clean Architecture**: Organized components and screens for maintainability
- **Responsive Cards**: LayoutBuilder ensures proper sizing across devices
- **Smooth Animations**: Native Flutter animations for better UX
- **No External Heavy Dependencies**: Minimal package usage for faster performance
- **Production Ready**: Zero errors, all warnings resolved

## 🎨 Design Reference

Based on Figma design by Ahsan Khizar:
[View Figma Design](https://www.figma.com/design/bscqGMJzqlk5zu6YYrobSM/NFT-Bazaar-%E2%80%93-Flutter-App-UI-by-Ahsan-Khizar?node-id=36-6&p=f&t=iMBGcag3AlhP7cI8-0)

## 📊 App Statistics

- **Total Screens**: 8
- **Custom Components**: 8
- **NFT Items**: 17
- **Lines of Code**: ~2000+
- **Build Status**: ✅ Passing
- **Flutter Analyze**: 0 errors, 0 warnings

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 👨‍💻 Developer

Created with ❤️ by the Flutter community

## 📞 Support

For support, email or open an issue in this repository.

---

<div align="center">
  <strong>Made with Flutter 💙</strong>
</div>
