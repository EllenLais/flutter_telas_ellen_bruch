import 'package:flutter/material.dart';
import '../data/dummy_products.dart';
import '../widgets/product_card.dart';
import '../widgets/custom_button.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  String selectedPayment = 'pix';
  final List cartItems = [dummyProducts[0], dummyProducts[1]];

  double get total => cartItems.fold(0, (sum, item) => sum + item.price);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Checkout"),
        backgroundColor: Colors.deepOrange,
        leading: BackButton(),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text("Resumo do Pedido",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: cartItems.length,
                itemBuilder: (ctx, i) {
                  final item = cartItems[i];
                  return ProductCard(
                    product: item,
                    showPriceOnly: true,
                    onAdd: () {},
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text("Forma de pagamento",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
            Column(
              children: [
                RadioListTile(
                  value: 'pix',
                  groupValue: selectedPayment,
                  onChanged: (v) => setState(() => selectedPayment = v!),
                  title: const Text('Pix'),
                ),
                RadioListTile(
                  value: 'cartao',
                  groupValue: selectedPayment,
                  onChanged: (v) => setState(() => selectedPayment = v!),
                  title: const Text('Cartão de Crédito'),
                ),
                RadioListTile(
                  value: 'dinheiro',
                  groupValue: selectedPayment,
                  onChanged: (v) => setState(() => selectedPayment = v!),
                  title: const Text('Dinheiro'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            CustomButton(
              text: "Confirmar pedido",
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                      content: Text(
                          'Pedido confirmado! Forma de pagamento: $selectedPayment')),
                );
              },
              fullWidth: true,
            ),
            const SizedBox(height: 8),
            Text("Total: R\$ ${total.toStringAsFixed(2)}",
                style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepOrange)),
          ],
        ),
      ),
    );
  }
}
