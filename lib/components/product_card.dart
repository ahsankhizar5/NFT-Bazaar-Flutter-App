import 'package:flutter/material.dart';
import 'package:nft_app/components/product_info_card.dart';
import '../screens/nft_detail_screen.dart';

class ProductCard extends StatelessWidget {
  final String productName;
  final String productPhoto;
  final String ownerName;
  final String profilePicture;
  final double price;

  const ProductCard({
    super.key,
    required this.productName,
    required this.productPhoto,
    required this.ownerName,
    required this.profilePicture,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => NFTDetailScreen(
              image: productPhoto,
              itemName: productName,
              creatorName: 'Creator',
              ownerName: ownerName,
              price: price,
            ),
          ),
        );
      },
      child: LayoutBuilder(
        builder: (context, constraints) {
          double cardWidth = constraints.maxWidth;
          return SizedBox(
            height: 270,
            width: cardWidth,
            child: Stack(
              children: [
                Positioned(
                  top: 120,
                  child: SizedBox(
                    width: cardWidth,
                    child: ProductInfoCard(
                        productName: productName,
                        ownerName: ownerName,
                        profilePicture: profilePicture,
                        price: price),
                  ),
                ),
                ClipRRect(
                  borderRadius: BorderRadius.circular(30.0),
                  child: Image(
                    image: AssetImage(productPhoto),
                    height: 160,
                    width: cardWidth,
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
