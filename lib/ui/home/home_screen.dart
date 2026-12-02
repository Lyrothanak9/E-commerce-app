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
}