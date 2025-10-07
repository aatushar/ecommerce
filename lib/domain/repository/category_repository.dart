

import 'package:e_commerce_by_ashif/domain/models/category.dart';

abstract class CategoryRepository {
  Future<List<Category>> getCategories();
}
