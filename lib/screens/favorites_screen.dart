import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../colors.dart';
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
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: ProductCard(
                      productName: 'Favorite 1',
                      productPhoto: 'assets/nfts/first_nft.png',
                      ownerName: 'Creator',
                      profilePicture: 'assets/nfts/fourth_nft.png',
                      price: 3.5,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ProductCard(
                      productName: 'Favorite 2',
                      productPhoto: 'assets/nfts/third_nft.png',
                      ownerName: 'Artist',
                      profilePicture: 'assets/nfts/second_nft.png',
                      price: 5.2,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: ProductCard(
                      productName: 'Favorite 3',
                      productPhoto: 'assets/nfts/fifth_nft.png',
                      ownerName: 'Designer',
                      profilePicture: 'assets/nfts/sixth_nft.png',
                      price: 2.8,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ProductCard(
                      productName: 'Favorite 4',
                      productPhoto: 'assets/nfts/fourth_nft.png',
                      ownerName: 'Creator',
                      profilePicture: 'assets/nfts/first_nft.png',
                      price: 4.1,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
