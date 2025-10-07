import 'package:e_commerce_by_ashif/presentation/home/widgets/brands_widget.dart';
import 'package:e_commerce_by_ashif/presentation/home/widgets/product_slider_widget.dart';
import 'package:e_commerce_by_ashif/presentation/home/widgets/products_widget.dart';

import 'package:e_commerce_by_ashif/presentation/product/cubit/brand_cubit.dart';
import 'package:e_commerce_by_ashif/presentation/product/cubit/product_cubit.dart';
import 'package:e_commerce_by_ashif/presentation/product/cubit/product_slider_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('EzShop'),
        actions: [
          IconButton(
            onPressed: () {
              // TODO: Add search functionality
            },
            icon: const Icon(Icons.search),
          ),
          IconButton(
            onPressed: () {
              // TODO: Add notifications
            },
            icon: const Icon(Icons.notifications_outlined),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          context.read<ProductCubit>().loadAllProducts();
          context.read<BrandCubit>().loadBrands();
          context.read<ProductSliderCubit>().loadSliders();
        },
        child: const SingleChildScrollView(
          physics: AlwaysScrollableScrollPhysics(),
          child: Column(
            children: [
              ProductSliderWidget(),
              BrandsWidget(),
              ProductsWidget(),
              SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}