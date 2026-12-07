import 'package:e_commerce_app/models/product_model.dart';
import 'package:e_commerce_app/repositories/product_repository.dart';
import 'package:e_commerce_app/ui/home/widgets/section_header.dart';
import 'package:flutter/material.dart';

import '../../widgets/product_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ProductRepository _repo = ProductRepository();
  List<Products> _featured = [];
  List<Products> _allProducts = [];

  Products? get _bannerProduct =>
      _allProducts.where((p) => p.hasDiscount).firstOrNull ??
      _featured.firstOrNull;

  @override
  void initState() {
    super.initState();
    _loadHome();
  }

  Future<void> _loadHome() async {
    final featured  = await _repo.getFeatured();
    final all = await _repo.getAllProducts();
    if (!mounted) {
      return;
    }
    setState(() {
      _featured = featured;
      _allProducts = all;
    });
  }

  List<String> get _categories {
    final categories = _allProducts.map((Products) => Products.category).toSet();
    return categories.toList()..sort();
  }

  IconData _categoryIcon(String category) {
    return switch (category) {
      'Shoes' => Icons.directions_run,
      'Clothing' => Icons.checkroom,
      'Watches' => Icons.watch,
      'Bags' => Icons.backpack,
      'Electronics' => Icons.headphones,
      'Accessories' => Icons.diamond,
      'Beauty' => Icons.spa,
      'Home' => Icons.home,
      'Sports' => Icons.fitness_center,
      _ => Icons.category,
    };
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.fromLTRB(16,14, 16, 14),
          children: [
            _buildHeader(),
            SizedBox(height: 16,),
            _buildSearchBar(context),
            SizedBox(height: 20,),
            _buildBanner(context, product: _bannerProduct),
            SizedBox(height: 20,),
            _buildCategories(),
            SizedBox(height: 20,),
            _buildFeaturedSection(),
          ],
        ),
        )
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        const CircleAvatar(
          radius: 24,
          backgroundImage: AssetImage('assets/images/image_profile.jpg'),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Welcome back", style: TextStyle(fontSize: 12)),
              Text(
                "NIMTo DevStack",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
        _roundIcon(Icons.notifications_none_rounded),
      ],
    );
  }

  Widget _roundIcon(IconData icon) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: Colors.grey.shade800),
    );
  }

  Widget _buildSearchBar(BuildContext context) {
    return Material(
      color: Colors.grey.shade100,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(16),
        child: Container(
          height: 52,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Row(
            children: [
              const Icon(Icons.search, color: Colors.grey),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Search products, brands, categories',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: Colors.grey.shade600),
                ),
              ),
              const SizedBox(width: 10),
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  Icons.tune,
                  color: Theme.of(context).primaryColor,
                  size: 19,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFeaturedSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: 'Featured',
          onSeeAll: () {},
        ),
        const SizedBox(height: 12),
        if (_featured.isEmpty)
          const SizedBox(
            height: 255,
            child: Center(child: CircularProgressIndicator()),
          )
        else
          SizedBox(
            height: 255,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _featured.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                return ProductCard(
                  product: _featured[index],
                  onTap: () {},
                );
              },
            ),
          ),
      ],
    );
  }

  Widget _buildCategories() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Categories",
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 42,
          child: ListView.separated(
            separatorBuilder: (_, index) {
              return const SizedBox(width: 10);
            },
            scrollDirection: Axis.horizontal,
            itemCount: _categories.length,
            itemBuilder: (context, index) {
              return ActionChip(
                onPressed: () {},
                avatar: Icon(
                  _categoryIcon(_categories[index]),
                  color: Theme.of(context).primaryColor,
                  size: 18,
                ),
                label: Text(
                  _categories.elementAt(index),
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                backgroundColor: Colors.grey.shade100,
                side: BorderSide.none,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildBanner(BuildContext context, {required Products? product}) {
    final primaryColor = Theme.of(context).primaryColor;
    final gradientEndColor = Color.lerp(primaryColor, const Color.fromARGB(255, 3, 78, 241), 0.35)!;

    return GestureDetector(
      onTap: () {},
      child: Container(
        decoration: BoxDecoration(
          color: primaryColor,
          borderRadius: BorderRadius.circular(22),
          boxShadow: [
            BoxShadow(
              color: primaryColor.withValues(alpha: 0.25),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(22),
          child: Stack(
            children: [
              // Diagonal Base Gradient
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        primaryColor,
                        gradientEndColor,
                      ],
                    ),
                  ),
                ),
              ),

              // Top-right decorative circle
              Positioned(
                top: -36,
                right: 22,
                child: Container(
                  width: 110,
                  height: 110,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withValues(alpha: 0.10),
                  ),
                ),
              ),

              // Bottom-left decorative circle
              Positioned(
                bottom: -48,
                left: 48,
                child: Container(
                  width: 110,
                  height: 110,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withValues(alpha: 0.20),
                  ),
                ),
              ),

              // Scrim Overlay
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        const Color.fromARGB(155, 2, 6, 238).withValues(alpha: 0.04),
                        const Color.fromARGB(123, 1, 21, 238).withValues(alpha: 0.18),
                      ],
                    ),
                  ),
                ),
              ),

              // Foreground Content
              ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 180),
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.20),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: const Text(
                                'Limited Time Deal',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              'Discover New Arrivals',
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              'Up to 50% OFF selected items',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 12,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                'Shop Now',
                                style: TextStyle(
                                  color: primaryColor,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),

                      // Product Image Slot inside Banner
                      SizedBox(
                        width: 140,
                        height: 140,
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          padding: const EdgeInsets.all(4),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: _buildBannerProductImage(product),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBannerProductImage(Products? product) {
    final imagePath = product?.image.trim() ?? '';
    if (imagePath.isEmpty) {
      return const Center(
        child: Icon(Icons.local_offer_outlined, color: Colors.white70, size: 40),
      );
    }

    final isNetwork = imagePath.startsWith('http');

    if (isNetwork) {
      return Image.network(
        imagePath,
        fit: BoxFit.cover,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return Center(
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: Colors.white.withValues(alpha: 0.8),
            ),
          );
        },
        errorBuilder: (_, _, _) => const Center(
          child: Icon(Icons.image_not_supported_outlined, color: Colors.white70, size: 36),
        ),
      );
    }

    return Image.asset(
      imagePath,
      fit: BoxFit.cover,
      errorBuilder: (_, _, _) => const Center(
        child: Icon(Icons.image_not_supported_outlined, color: Colors.white70, size: 36),
      ),
    );
  }
}