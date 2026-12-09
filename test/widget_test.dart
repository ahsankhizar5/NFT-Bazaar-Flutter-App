import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nft_app/main.dart';
import 'package:nft_app/models/nft_item.dart';

void main() {
  group('NFT catalog model', () {
    test('loads all 17 bundled collectibles with valid metadata', () {
      final items = getAllNFTs();
      expect(items.length, 17);

      final names = items.map((e) => e.name).toSet();
      expect(names.length, 17);

      for (final item in items) {
        expect(item.id.isNotEmpty, isTrue);
        expect(item.name.isNotEmpty, isTrue);
        expect(item.creator.isNotEmpty, isTrue);
        expect(item.price, greaterThan(0));
        expect(item.image.startsWith('assets/nfts/'), isTrue);
      }
    });

    test('trending and top seller filters return non-empty subsets', () {
      final trending = getTrendingNFTs();
      final topSellers = getTopSellerNFTs();

      expect(trending, isNotEmpty);
      expect(topSellers, isNotEmpty);
      expect(trending.every((item) => item.isTrending), isTrue);
      expect(topSellers.every((item) => item.isTopSeller), isTrue);
    });
  });

  testWidgets('MyApp boots into MaterialApp with HomeScreen',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pump();

    expect(find.byType(MaterialApp), findsOneWidget);
    expect(find.byType(Scaffold), findsWidgets);
  });
}
