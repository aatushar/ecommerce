

import 'package:e_commerce_by_ashif/data/remote_datasource/product_remote_slider_datasource.dart';
import 'package:e_commerce_by_ashif/domain/models/product_slider.dart';
import 'package:e_commerce_by_ashif/domain/repository/product_slider_repository.dart';

class ProductSliderRepositoryImpl implements ProductSliderRepository {
  ProductSliderRepositoryImpl({required this.remoteDataSource});

  final ProductSliderRemoteDataSource remoteDataSource;

  @override
  Future<List<ProductSlider>> getProductSliders() {
    return remoteDataSource.fetchProductSliders();
  }
}
