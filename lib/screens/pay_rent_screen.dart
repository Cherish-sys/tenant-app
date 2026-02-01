import 'package:flutter/material.dart';

class PayRentScreen extends StatefulWidget {
  const PayRentScreen({super.key});

  @override
  State<PayRentScreen> createState() => _PayRentScreenState();
}

class _PayRentScreenState extends State<PayRentScreen> {
  final TextEditingController phoneController =
      TextEditingController(text: "07");
  final TextEditingController amountController =
      TextEditingController(text: "12000");

  bool isLoading = false;

  void initiatePayment() async {
    setState(() {
      isLoading = true;
    });

    // TODO: Call backend MPesa API here

    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      isLoading = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("MPesa prompt sent to your phone"),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Pay Rent")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: phoneController,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: "MPesa Phone Number",
                prefixIcon: Icon(Icons.phone),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: amountController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Amount (KES)",
                prefixIcon: Icon(Icons.money),
              ),
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: isLoading ? null : initiatePayment,
                child: isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text("Pay via MPesa"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
