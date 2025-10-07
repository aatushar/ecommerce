

import 'package:e_commerce_by_ashif/data/remote_datasource/brand_remote_datasource.dart';
import 'package:e_commerce_by_ashif/domain/models/brand.dart';
import 'package:e_commerce_by_ashif/domain/repository/brand_repository.dart';

class BrandRepositoryImpl implements BrandRepository {
  BrandRepositoryImpl({required this.remoteDataSource});

  final BrandRemoteDataSource remoteDataSource;

  @override
  Future<List<Brand>> getBrands() {
    return remoteDataSource.fetchBrands();
  }
}

