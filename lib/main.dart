import 'package:e_commerce_by_ashif/core/network/api_client.dart';
import 'package:e_commerce_by_ashif/data/remote_datasource/brand_remote_datasource.dart';
import 'package:e_commerce_by_ashif/data/remote_datasource/product_remote_datasource.dart';
import 'package:e_commerce_by_ashif/data/remote_datasource/product_remote_slider_datasource.dart';
import 'package:e_commerce_by_ashif/data/repository_impl/brand_repository_impl.dart';
import 'package:e_commerce_by_ashif/data/repository_impl/product_repository_impl.dart';
import 'package:e_commerce_by_ashif/data/repository_impl/product_slider_repository_impl.dart';
import 'package:e_commerce_by_ashif/domain/repository/brand_repository.dart';
import 'package:e_commerce_by_ashif/domain/repository/product_repository.dart';
import 'package:e_commerce_by_ashif/domain/repository/product_slider_repository.dart';
import 'package:e_commerce_by_ashif/presentation/home/pages/home_page.dart';
import 'package:e_commerce_by_ashif/presentation/product/cubit/brand_cubit.dart';
import 'package:e_commerce_by_ashif/presentation/product/cubit/product_cubit.dart';
import 'package:e_commerce_by_ashif/presentation/product/cubit/product_slider_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Initialize API client for the new ecommerce API
    final apiClient = ApiClient(
      baseUrl: 'https://ecommerce-api.codesilicon.com',
    );

    // Initialize data sources
    final brandRemoteDataSource = BrandRemoteDataSource(apiClient: apiClient);
    final productSliderRemoteDataSource = ProductSliderRemoteDataSource(
      apiClient: apiClient,
    );
    final productRemoteDataSource = ProductRemoteDataSource(
      apiClient: apiClient,
    );

    // Initialize repositories
    final brandRepository = BrandRepositoryImpl(
      remoteDataSource: brandRemoteDataSource,
    );
    final productSliderRepository = ProductSliderRepositoryImpl(
      remoteDataSource: productSliderRemoteDataSource,
    );
    final productRepository = ProductRepositoryImpl(
      remoteDataSource: productRemoteDataSource,
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Ecommerce App',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF6750A4),
        appBarTheme: const AppBarTheme(centerTitle: true, elevation: 0),
        cardTheme: CardTheme(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        chipTheme: ChipThemeData(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      ),
      home: MainNavigationPage(
        brandRepository: brandRepository,
        productSliderRepository: productSliderRepository,
        productRepository: productRepository,
      ),
    );
  }
}

class MainNavigationPage extends StatefulWidget {
  const MainNavigationPage({
    super.key,
    required this.brandRepository,
    required this.productSliderRepository,
    required this.productRepository,
  });

  final BrandRepository brandRepository;
  final ProductSliderRepository productSliderRepository;
  final ProductRepository productRepository;

  @override
  State<MainNavigationPage> createState() => _MainNavigationPageState();
}

class _MainNavigationPageState extends State<MainNavigationPage> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => BrandCubit(
            repository: widget.brandRepository,
          )..loadBrands(),
        ),
        BlocProvider(
          create: (context) => ProductSliderCubit(
            repository: widget.productSliderRepository,
          )..loadSliders(),
        ),
        BlocProvider(
          create: (context) => ProductCubit(
            repository: widget.productRepository,
          )..loadAllProducts(),
        ),
      ],
      child: Scaffold(
        body: IndexedStack(
          index: _selectedIndex,
          children: [
            const HomePage(),
            _buildPlaceholderPage('Categories'),
            _buildPlaceholderPage('Cart'),
            _buildPlaceholderPage('Profile'),
          ],
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _selectedIndex,
          onDestinationSelected: (index) {
            setState(() {
              _selectedIndex = index;
            });
          },
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.category_outlined),
              selectedIcon: Icon(Icons.category),
              label: 'Categories',
            ),
            NavigationDestination(
              icon: Icon(Icons.shopping_cart_outlined),
              selectedIcon: Icon(Icons.shopping_cart),
              label: 'Cart',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline),
              selectedIcon: Icon(Icons.person),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPlaceholderPage(String title) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.construction,
            size: 64,
            color: Theme.of(context).colorScheme.primary,
          ),
          const SizedBox(height: 16),
          Text(
            '$title Page',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 8),
          Text(
            'Coming Soon',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}