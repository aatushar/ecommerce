

import 'package:e_commerce_by_ashif/domain/models/brand.dart';

abstract class BrandRepository {
  Future<List<Brand>> getBrands();
}
