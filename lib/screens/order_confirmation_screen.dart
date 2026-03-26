import 'package:flutter/material.dart';

class OrderConfirmationScreen extends StatelessWidget {
  const OrderConfirmationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: Colors.orange.shade50,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.check_circle, color: Colors.orange, size: 80),
              ),
              const SizedBox(height: 24),
              const Text('تم تأكيد طلبك!',
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              Text('سيتم توصيل طلبك خلال 30-45 دقيقة',
                  style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
                  textAlign: TextAlign.center),
              const SizedBox(height: 40),
              // Delivery tracking indicator
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.orange.shade50,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _TrackStep(icon: Icons.restaurant, label: 'يُحضَّر', active: true),
                    const Icon(Icons.arrow_forward, color: Colors.orange),
                    _TrackStep(icon: Icons.delivery_dining, label: 'في الطريق', active: false),
                    const Icon(Icons.arrow_forward, color: Colors.orange),
                    _TrackStep(icon: Icons.home, label: 'وصل', active: false),
                  ],
                ),
              ),
              const SizedBox(height: 40),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () =>
                      Navigator.popUntil(context, (route) => route.isFirst),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text('العودة للرئيسية',
                      style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TrackStep extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;

  const _TrackStep({required this.icon, required this.label, required this.active});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: active ? Colors.orange : Colors.grey, size: 32),
        const SizedBox(height: 4),
        Text(label,
            style: TextStyle(
                color: active ? Colors.orange : Colors.grey,
                fontSize: 12,
                fontWeight: active ? FontWeight.bold : FontWeight.normal)),
      ],
    );
  }
}
