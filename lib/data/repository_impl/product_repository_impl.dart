

import 'package:e_commerce_by_ashif/data/remote_datasource/product_remote_datasource.dart';
import 'package:e_commerce_by_ashif/domain/models/product.dart';
import 'package:e_commerce_by_ashif/domain/repository/product_repository.dart';

class ProductRepositoryImpl implements ProductRepository {
  ProductRepositoryImpl({required this.remoteDataSource});

  final ProductRemoteDataSource remoteDataSource;

  // @override
  // Future<List<Product>> getProducts() {
  //   return remoteDataSource.fetchProducts();
  // }

  @override
  Future<List<Product>> getProductsByBrand(int brandId) {
    return remoteDataSource.fetchProductsByBrand(brandId);
  }
}
