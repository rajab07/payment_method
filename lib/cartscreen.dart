import 'package:flutter/material.dart';
import 'package:payment/provider/cart_provider.dart';
import 'package:payment/models.dart';
import 'package:payment/services/stripe_service.dart';
import 'package:provider/provider.dart';

class Cartscreen extends StatelessWidget {
  const Cartscreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    final items = cart.items;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Shopping Cart"),
        centerTitle: true,
      ),
      body: items.isEmpty
          ? const Center(child: Text("Your cart is empty!"))
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: items.length,
                    itemBuilder: (_, index) {
                      final item = items[index];
                      return ListTile(
                        title: Text(item.product.name),
                        subtitle:
                            Text("\$${item.product.price.toStringAsFixed(2)}"),
                        trailing: Text("x${item.quantity}"),
                      );
                    },
                  ),
                ),

                // ----------------------
                // CHECKOUT SECTION
                // ----------------------
                Container(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          "Total: \$${cart.totalPrice.toStringAsFixed(2)}",
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      SizedBox(
                        width: 160,
                        child: ElevatedButton.icon(
                          onPressed: () async {
                            await StripeService.instance.makePayment();
                          },
                          icon: const Icon(Icons.payment),
                          label: const Text("Checkout"),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
