// lib/features/shop/screens/ShopScreen.dart
import 'package:flutter/material.dart';
import '../../../core/theme/AppColors.dart';
import '../widgets/ProductRowCard.dart';

class ShopScreen extends StatelessWidget {
  const ShopScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              _buildHeader(),
              const SizedBox(height: 24),
              _buildProductsList(),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
 //////////////////////////////////////////////////////////////////////////////////////////////////////////// widgets methods ////////////////////////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            'All Products',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: AppColors.textDark,
            ),
          ),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.cardColor,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.dividerColor),
            ),
            child: const Icon(Icons.filter_alt_outlined, color: AppColors.textDark),
          ),
        ],
      ),
    );
  }

  Widget _buildProductsList() {
    final List<Map<String, String>> dummyData = [
      {'title': 'Pro Soccer Ball', 'subtitle': 'FIFA approved match ball', 'price': '\$29.99', 'image': 'assets/ball.webp'},
      {'title': 'Runner X1', 'subtitle': 'Lightweight running shoes', 'price': '\$89.99', 'image': 'assets/shoes.png'},
      {'title': 'Classic Jersey', 'subtitle': 'Breathable fabric', 'price': '\$45.00', 'image': 'assets/jersey.jpg'},
      {'title': 'Gym Duffle Bag', 'subtitle': 'Water-resistant with shoe...', 'price': '\$35.50', 'image': 'assets/bag.webp'},
      {'title': 'Pro Tennis Racket', 'subtitle': 'Carbon fiber frame', 'price': '\$120.00', 'image': 'assets/shoes.png'},
    ];

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 20),
      itemCount: dummyData.length,
      separatorBuilder: (context, index) => const SizedBox(height: 16),
      itemBuilder: (context, index) {
        final String productTitle = dummyData[index]['title'] ?? '';
        final String productSubtitle = dummyData[index]['subtitle'] ?? '';
        final String productPrice = dummyData[index]['price'] ?? '';
        final String productImage = dummyData[index]['image'] ?? '';

        return ProductRowCard(
          title: productTitle,
          subtitle: productSubtitle,
          price: productPrice,
          imagePath: productImage,
        );
      },
    );
  }
}