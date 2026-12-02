import '../data/dummy_products.dart';
import '../models/product_model.dart';

class ProductRepository {
  Future<List<Products>> getFeatured() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return dummyProducts.where((p) => p.isFeatured).toList();
  }

  Future<List<Products>> getAllProducts() async {
    await Future.delayed(const Duration(microseconds: 300));
    return dummyProducts;
  }
}