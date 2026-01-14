import 'package:flutter/material.dart';
import 'package:nft_app/colors.dart';
import 'package:nft_app/components/price_card.dart';

class TopSeller extends StatelessWidget {
  final String profilePicture;
  final String name;
  final double price;

  const TopSeller({
    super.key,
    required this.profilePicture,
    required this.name,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      child: Container(
        width: 260,
        height: 75,
        decoration: const BoxDecoration(
          color: whiteColor,
          borderRadius: BorderRadius.all(
            Radius.circular(10),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Stack(
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: CircleAvatar(
                  radius: 20,
                  backgroundImage: AssetImage(profilePicture),
                ),
              ),
              Align(
                alignment: Alignment.centerRight,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      name,
                      style: const TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 17,
                      ),
                    ),
                    PriceCard(priceETH: price),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
