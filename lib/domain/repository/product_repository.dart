

import 'package:e_commerce_by_ashif/domain/models/product.dart';

abstract class ProductRepository {
  // Future<List<Product>> getProducts();
  Future<List<Product>> getProductsByBrand(int brandId);
}
