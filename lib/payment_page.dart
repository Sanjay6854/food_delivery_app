import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:food/widgets/custom_widgets.dart';

class PaymentMethodScreen extends StatefulWidget {
  final double amount;

  const PaymentMethodScreen({super.key, required this.amount});

  @override
  State<PaymentMethodScreen> createState() => _PaymentMethodScreenState();
}

class _PaymentMethodScreenState extends State<PaymentMethodScreen> {
  late Razorpay _razorpay;

  @override
  void initState() {
    super.initState();
    _razorpay = Razorpay();
    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
  }

  @override
  void dispose() {
    _razorpay.clear(); // removes all listeners
    super.dispose();
  }

  void _openCheckout() {
    var options = {
      'key': 'rzp_test_QP4YAHIWFxQErA', // Replace with your Razorpay key
      'amount': (widget.amount * 100).toInt(), // in paise
      'name': 'Thala Foods',
      'description': 'Order Payment',
      'prefill': {
        'contact': '9876543210',
        'email': 'customer@example.com',
      },
    };

    try {
      _razorpay.open(options);
    } catch (e) {
      debugPrint('Error: $e');
    }
  }

  void _handlePaymentSuccess(PaymentSuccessResponse response) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Payment Successful")),
    );
    // TODO: Add order confirmation logic
  }

  void _handlePaymentError(PaymentFailureResponse response) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Payment Failed")),
    );
  }

  void _handleExternalWallet(ExternalWalletResponse response) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("External Wallet Selected: ${response.walletName}")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: buildBottomNavigationBar(context, 2),
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
        title: const Text("Payment Page", style: TextStyle(fontWeight: FontWeight.bold)),
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Razorpay (for Android/iOS)
            paymentTile(
              icon: 'assets/images/razorpay.png',
              title: 'Razorpay',
              subtitle: 'UPI / Cards / Net Banking',
              onTap: () {
                if (!kIsWeb) {
                  _openCheckout();
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Razorpay Flutter doesn't work on Web")),
                  );
                }
              },
            ),

            const SizedBox(height: 16),

            // Cash on Delivery
            paymentTile(
              icon: 'assets/images/cash.jpg',
              title: 'Cash on Delivery',
              subtitle: 'Pay with cash when your order arrives',
              onTap: () {
                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: const Text("Confirm Order"),
                    content: const Text("Do you want to proceed with Cash on Delivery?"),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text("Cancel"),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("Order Placed - Cash on Delivery")),
                          );
                          // Optionally navigate to confirmation page
                        },
                        child: const Text("Confirm"),
                      ),
                    ],
                  ),
                );
              },
            ),

            const SizedBox(height: 16),

            // Pay Later
            paymentTile(
              icon: 'assets/images/paylater.jpg',
              title: 'Pay Later',
              subtitle: 'Get credit and pay later',
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Pay Later option coming soon")),
                );
              },
            ),

            const SizedBox(height: 24),

            // Add new payment method
            Row(
              children: [
                const Icon(Icons.credit_card, color: Colors.black54),
                const SizedBox(width: 10),
                const Text("Add new payment method", style: TextStyle(fontSize: 16)),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.add_box_rounded, color: Colors.black),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Feature coming soon")),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget paymentTile({
    required String icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(12),
            ),
            child: Image.asset(icon, width: 32, height: 32),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
              Text(subtitle, style: const TextStyle(color: Colors.grey)),
            ],
          ),
          const Spacer(),
          const Icon(Icons.arrow_forward_ios, size: 16)
        ],
      ),
    );
  }
}
