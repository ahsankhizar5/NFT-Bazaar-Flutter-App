import 'package:flutter/material.dart';
import 'package:nft_app/components/fixed_info_product_card.dart';
import '../screens/nft_detail_screen.dart';

class ScrollableProduct extends StatelessWidget {
  final String image;
  final String itemName;
  final String creatorName;
  final String ownerName;
  final double price;
  final bool isFavorite;

  const ScrollableProduct({
    super.key,
    required this.image,
    required this.itemName,
    required this.creatorName,
    required this.ownerName,
    required this.price,
    required this.isFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => NFTDetailScreen(
              image: image,
              itemName: itemName,
              creatorName: creatorName,
              ownerName: ownerName,
              price: price,
            ),
          ),
        );
      },
      child: SizedBox(
        width: 250,
        child: Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(30.0),
              child: Image(
                image: AssetImage(image),
                height: 280,
                width: 250,
                fit: BoxFit.cover,
              ),
            ),
            Positioned(
              top: 200,
              right: 0,
              child: FixedInfoProductCard(
                  image: image,
                  itemName: itemName,
                  creatorName: creatorName,
                  ownerName: ownerName,
                  price: price,
                  isFavorite: isFavorite),
            ),
          ],
        ),
      ),
    );
  }
}
