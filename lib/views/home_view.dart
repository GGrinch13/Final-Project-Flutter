import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';
import '../view_models/product_cubit.dart';
import '../view_models/product_state.dart';
import 'product_card.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView>
    with SingleTickerProviderStateMixin {
  late AnimationController _refreshController;

  @override
  void initState() {
    super.initState();
    // Explicit ანიმაციის კონტროლერი (მოთხოვნა 5)
    _refreshController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );
  }

  @override
  void dispose() {
    _refreshController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('მაღაზია'),
        actions: [
          // Explicit ანიმაცია დასარეფრეშებელ ღილაკზე
          RotationTransition(
            turns: _refreshController,
            child: IconButton(
              icon: const Icon(Icons.refresh),
              onPressed: () {
                _refreshController.forward(from: 0); // ვატრიალებთ ღილაკს
                context
                    .read<ProductCubit>()
                    .fetchProducts(); // ვარეფრეშებთ დატას
              },
            ),
          ),
        ],
      ),
      body: BlocBuilder<ProductCubit, ProductState>(
        builder: (context, state) {
          if (state is ProductLoading) {
            // Lottie ანიმაცია (მოთხოვნა 5) - Loading-ის დროს
            return Center(
              child: Lottie.network(
                'https://raw.githubusercontent.com/xvrh/lottie-flutter/master/example/assets/Mobilo/A.json',
                width: 150,
              ),
            );
          } else if (state is ProductError) {
            return Center(child: Text('ერორი: ${state.message}'));
          } else if (state is ProductLoaded) {
            // Responsive Design: LayoutBuilder (მოთხოვნა 1)
            return LayoutBuilder(
              builder: (context, constraints) {
                // თუ ეკრანი დიდია (ტაბლეტი/PC), 4 სვეტი. თუ მობილურია - 2.
                int columns = constraints.maxWidth > 600 ? 4 : 2;

                return GridView.builder(
                  padding: const EdgeInsets.all(10),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: columns,
                    childAspectRatio: 0.65,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                  ),
                  itemCount: state.products.length,
                  itemBuilder: (context, index) {
                    return ProductCard(product: state.products[index]);
                  },
                );
              },
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
