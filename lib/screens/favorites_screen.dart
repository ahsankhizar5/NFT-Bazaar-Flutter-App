import 'package:flutter/material.dart';
import '../colors.dart';
import '../models/nft_item.dart';
import '../components/product_card.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        elevation: 0,
        title: const Text(
          'My Favorites',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding:
              const EdgeInsets.only(left: 20, right: 20, top: 20, bottom: 20),
          child: GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 0.65,
            ),
            itemCount: getAllNFTs().where((nft) => nft.isFavorite).length,
            itemBuilder: (context, index) {
              final favoriteNFTs =
                  getAllNFTs().where((nft) => nft.isFavorite).toList();
              final nft = favoriteNFTs[index];
              return ProductCard(
                productName: nft.name,
                productPhoto: nft.image,
                ownerName: nft.owner,
                profilePicture: nft.ownerImage,
                price: nft.price,
              );
            },
          ),
        ),
      ),
    );
  }
}
