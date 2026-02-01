import 'package:flutter/material.dart';
import 'pay_rent_screen.dart';


class TenantDashboard extends StatelessWidget {
  const TenantDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tenant Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {},
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Tenant Info Card
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListTile(
                leading: const Icon(Icons.home, size: 40),
                title: const Text('John Doe'),
                subtitle: const Text('Green View Estate • House A3'),
              ),
            ),

            const SizedBox(height: 20),

            // Rent Summary
            Row(
              children: [
                Expanded(
                  child: _summaryCard(
                    title: 'Rent Balance',
                    value: 'KES 8,000',
                    color: Colors.red,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _summaryCard(
                    title: 'Due Date',
                    value: '5 Feb 2026',
                    color: Colors.orange,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Pay Rent Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.payment),
                label: const Text('Pay Rent'),
                onPressed: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => const PayRentScreen(),
    ),
  );
},

                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ),

            const SizedBox(height: 30),

            // Recent Payments
            const Text(
              'Recent Payments',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            _paymentTile('Jan Rent', 'KES 12,000', '01 Jan 2026'),
            _paymentTile('Dec Rent', 'KES 12,000', '01 Dec 2025'),
            _paymentTile('Nov Rent', 'KES 12,000', '01 Nov 2025'),
          ],
        ),
      ),
    );
  }

  Widget _summaryCard({
    required String title,
    required String value,
    required Color color,
  }) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(title),
            const SizedBox(height: 8),
            Text(
              value,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _paymentTile(String title, String amount, String date) {
    return Card(
      child: ListTile(
        leading: const Icon(Icons.receipt_long),
        title: Text(title),
        subtitle: Text(date),
        trailing: Text(amount),
      ),
    );
  }
}
