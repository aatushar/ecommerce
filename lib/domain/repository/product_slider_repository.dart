

import 'package:e_commerce_by_ashif/domain/models/product_slider.dart';

abstract class ProductSliderRepository {
  Future<List<ProductSlider>> getProductSliders();
}
