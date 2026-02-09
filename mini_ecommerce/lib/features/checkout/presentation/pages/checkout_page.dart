import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/widgets/buttons/app_button.dart';
import '../../../../core/widgets/loaders/app_loader.dart';
import '../bloc/checkout_bloc.dart';
import '../bloc/checkout_event.dart';
import '../bloc/checkout_state.dart';

class CheckoutPage extends StatelessWidget {
  const CheckoutPage({
    required this.productIds,
    required this.total,
    super.key,
  });

  final List<String> productIds;
  final double total;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: BlocConsumer<CheckoutBloc, CheckoutState>(
        listener: (context, state) {
          if (state is CheckoutSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Order placed!')),
            );
            Navigator.of(context).pop();
          }
        },
        builder: (context, state) {
          if (state is CheckoutLoading) return const AppLoader();
          if (state is CheckoutError) {
            return Center(child: Text(state.message));
          }
          return Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                Text('Total: \$${total.toStringAsFixed(2)}'),
                const SizedBox(height: 24),
                AppButton(
                  label: 'Place Order',
                  onPressed: () => context.read<CheckoutBloc>().add(
                        CheckoutSubmitted(productIds, total),
                      ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
