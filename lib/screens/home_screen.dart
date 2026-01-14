import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:dot_navigation_bar/dot_navigation_bar.dart';
import '../colors.dart';
import '../components/product_card.dart';
import '../components/scrollable_product.dart';
import '../components/top_seller.dart';
import 'favorites_screen.dart';
import 'cart_screen.dart';
import 'profile_screen.dart';
import 'nft_detail_screen.dart';

bool isFavourite = true;

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  var _selectedTab = _SelectedTab.home;

  void _handleIndexChanged(int i) {
    setState(() {
      _selectedTab = _SelectedTab.values[i];
    });

    // Navigate to different screens
    switch (_selectedTab) {
      case _SelectedTab.home:
        // Already on home, do nothing
        break;
      case _SelectedTab.favorite:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const FavoritesScreen()),
        ).then((_) {
          setState(() {
            _selectedTab = _SelectedTab.home;
          });
        });
        break;
      case _SelectedTab.search:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const CartScreen()),
        ).then((_) {
          setState(() {
            _selectedTab = _SelectedTab.home;
          });
        });
        break;
      case _SelectedTab.person:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const ProfileScreen()),
        ).then((_) {
          setState(() {
            _selectedTab = _SelectedTab.home;
          });
        });
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        elevation: 0,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            InkWell(
              onTap: () => {
                print('Logo reacts'),
              },
              child: Container(
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.purple.shade700,
                            Colors.blue.shade500
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(
                        Icons.diamond,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      'NFT Bazaar',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            IconButton(
              onPressed: () => {},
              icon: const Icon(CupertinoIcons.bell),
              color: Colors.black,
              splashRadius: 20,
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding:
              const EdgeInsets.only(top: 20, bottom: 100, left: 16, right: 16),
          child: Column(
            children: [
              const Align(
                alignment: Alignment.topLeft,
                child: Text(
                  'Trending',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              SizedBox(
                height: 380,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.zero,
                  children: [
                    ScrollableProduct(
                      image: 'assets/nfts/first_nft.png',
                      itemName: 'Example',
                      creatorName: 'whoAmI',
                      ownerName: 'whoAmI',
                      price: 2.2,
                      isFavorite: false,
                    ),
                    const SizedBox(
                      width: 20,
                    ),
                    ScrollableProduct(
                      image: 'assets/nfts/second_nft.png',
                      itemName: 'Example',
                      creatorName: 'whoAmI',
                      ownerName: 'adadadadda',
                      price: 2.2,
                      isFavorite: false,
                    ),
                    const SizedBox(
                      width: 20,
                    ),
                    ScrollableProduct(
                      image: 'assets/nfts/third_nft.png',
                      itemName: 'Example',
                      creatorName: 'whoAmI',
                      ownerName: 'adadadadda',
                      price: 2.2,
                      isFavorite: false,
                    ),
                    const SizedBox(
                      width: 20,
                    ),
                    ScrollableProduct(
                      image: 'assets/nfts/fourth_nft.png',
                      itemName: 'Example',
                      creatorName: 'whoAmI',
                      ownerName: 'adadadadda',
                      price: 2.2,
                      isFavorite: false,
                    ),
                    const SizedBox(
                      width: 20,
                    ),
                    ScrollableProduct(
                      image: 'assets/nfts/fifth_nft.png',
                      itemName: 'Example',
                      creatorName: 'whoAmI',
                      ownerName: 'adadadadda',
                      price: 2.2,
                      isFavorite: false,
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 30,
              ),
              const Align(
                alignment: Alignment.topLeft,
                child: Text(
                  'Top Seller',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              Container(
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      color: greyColor.withOpacity(0.5),
                      spreadRadius: 2,
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                height: 75,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.zero,
                  children: [
                    TopSeller(
                      profilePicture: 'assets/nfts/first_nft.png',
                      name: 'universal-developer',
                      price: 100,
                    ),
                    const SizedBox(
                      width: 20,
                    ),
                    TopSeller(
                      profilePicture: 'assets/nfts/second_nft.png',
                      name: 'who am I',
                      price: 500,
                    ),
                    const SizedBox(
                      width: 20,
                    ),
                    TopSeller(
                      profilePicture: 'assets/nfts/third_nft.png',
                      name: 'mememememe',
                      price: 12.2,
                    ),
                    const SizedBox(
                      width: 20,
                    ),
                    TopSeller(
                      profilePicture: 'assets/nfts/sixth_nft.png',
                      name: 'HuHuHuHuHu',
                      price: 6.2,
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              const Align(
                alignment: Alignment.topLeft,
                child: Text(
                  'Recent',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: ProductCard(
                          productName: 'someone',
                          productPhoto: 'assets/nfts/first_nft.png',
                          ownerName: 'someone',
                          profilePicture: 'assets/nfts/fourth_nft.png',
                          price: 2.2,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: ProductCard(
                          productName: 'someone',
                          productPhoto: 'assets/nfts/second_nft.png',
                          ownerName: 'someone',
                          profilePicture: 'assets/nfts/third_nft.png',
                          price: 2.2,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: ProductCard(
                          productName: 'someone',
                          productPhoto: 'assets/nfts/fifth_nft.png',
                          ownerName: 'someone',
                          profilePicture: 'assets/nfts/sixth_nft.png',
                          price: 2.2,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: ProductCard(
                          productName: 'someone',
                          productPhoto: 'assets/nfts/third_nft.png',
                          ownerName: 'someone',
                          profilePicture: 'assets/nfts/second_nft.png',
                          price: 2.2,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: ProductCard(
                          productName: 'someone',
                          productPhoto: 'assets/nfts/fourth_nft.png',
                          ownerName: 'someone',
                          profilePicture: 'assets/nfts/second_nft.png',
                          price: 2.2,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: ProductCard(
                          productName: 'someone',
                          productPhoto: 'assets/nfts/second_nft.png',
                          ownerName: 'someone',
                          profilePicture: 'assets/nfts/second_nft.png',
                          price: 2.2,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: ProductCard(
                          productName: 'someone',
                          productPhoto: 'assets/nfts/first_nft.png',
                          ownerName: 'someone',
                          profilePicture: 'assets/nfts/fourth_nft.png',
                          price: 2.2,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: ProductCard(
                          productName: 'someone',
                          productPhoto: 'assets/nfts/sixth_nft.png',
                          ownerName: 'someone',
                          profilePicture: 'assets/nfts/third_nft.png',
                          price: 2.2,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(20),
        child: Container(
          height: 70,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(35),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 15,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              IconButton(
                onPressed: () {
                  setState(() {
                    _selectedTab = _SelectedTab.home;
                  });
                },
                icon: Icon(
                  Icons.home_outlined,
                  size: 28,
                  color: _selectedTab == _SelectedTab.home
                      ? Colors.blue.shade700
                      : Colors.grey.shade400,
                ),
              ),
              IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const FavoritesScreen()),
                  ).then((_) {
                    setState(() {
                      _selectedTab = _SelectedTab.home;
                    });
                  });
                },
                icon: Icon(
                  CupertinoIcons.square_grid_2x2,
                  size: 28,
                  color: _selectedTab == _SelectedTab.favorite
                      ? Colors.blue.shade700
                      : Colors.grey.shade400,
                ),
              ),
              IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const CartScreen()),
                  ).then((_) {
                    setState(() {
                      _selectedTab = _SelectedTab.home;
                    });
                  });
                },
                icon: Icon(
                  CupertinoIcons.cart,
                  size: 28,
                  color: _selectedTab == _SelectedTab.search
                      ? Colors.blue.shade700
                      : Colors.grey.shade400,
                ),
              ),
              IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const ProfileScreen()),
                  ).then((_) {
                    setState(() {
                      _selectedTab = _SelectedTab.home;
                    });
                  });
                },
                icon: Icon(
                  Icons.person_outline,
                  size: 28,
                  color: _selectedTab == _SelectedTab.person
                      ? Colors.blue.shade700
                      : Colors.grey.shade400,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

enum _SelectedTab { home, favorite, search, person }
