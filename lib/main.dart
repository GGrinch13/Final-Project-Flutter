import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'services/api_service.dart';
import 'view_models/product_cubit.dart';
import 'views/home_view.dart';
import 'firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'views/login_view.dart';

void main() async {
  // ეს ორი ხაზი აუცილებელია Firebase-ის ინიციალიზაციისთვის
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => ProductCubit(ApiService())..fetchProducts(),
        ),
      ],
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: LoginView(),
      ),
    );
  }
}
