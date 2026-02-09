import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../core/theme/app_theme.dart';
import '../injection_container.dart';
import '../features/cart/presentation/bloc/cart_bloc.dart';
import '../features/cart/presentation/bloc/cart_event.dart';
import '../features/product/presentation/bloc/product_bloc.dart';
import '../features/product/presentation/bloc/product_event.dart';
import 'widgets/main_shell.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<CartBloc>(
          create: (_) => sl<CartBloc>()..add(const CartLoadRequested()),
        ),
        BlocProvider<ProductBloc>(
          create: (_) => sl<ProductBloc>()..add(const ProductLoadRequested()),
        ),
      ],
      child: MaterialApp(
        title: 'Zeymur Store',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: ThemeMode.system,
        home: const MainShell(),
      ),
    );
  }
}
