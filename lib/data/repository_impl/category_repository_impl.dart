

import 'package:e_commerce_by_ashif/data/remote_datasource/category_remote_data_source.dart';
import 'package:e_commerce_by_ashif/domain/models/category.dart';
import 'package:e_commerce_by_ashif/domain/repository/category_repository.dart';

class CategoryRepositoryImpl implements CategoryRepository {
  CategoryRepositoryImpl({required this.remoteDataSource});

  final CategoryRemoteDataSource remoteDataSource;

  @override
  Future<List<Category>> getCategories() {
    return remoteDataSource.fetchCategories();
  }
}
