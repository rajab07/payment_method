import 'package:dio/dio.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:payment/const.dart';

class StripeService {
  StripeService._();
  static final StripeService instance = StripeService._();

  // -----------------------------
  // MAKE PAYMENT
  // -----------------------------
  Future<void> makePayment() async {
    try {
      final clientSecret = await _createPaymentIntent(10, "usd");

      if (clientSecret == null) {
        print("Failed to get client_secret");
        return;
      }

      // INIT PAYMENT SHEET
      await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
          paymentIntentClientSecret: clientSecret,
          merchantDisplayName: "Rajab Ali Gopeng",
        ),
      );

      // SHOW PAYMENT SHEET
      await Stripe.instance.presentPaymentSheet();
      await Stripe.instance.confirmPaymentSheetPayment();

      print("Payment Completed Successfully!");
    } catch (e) {
      print("Payment Error: $e");
    }
  }

  // -----------------------------
  // CREATE PAYMENT INTENT
  // -----------------------------
  Future<String?> _createPaymentIntent(int amount, String currency) async {
    try {
      final Dio dio = Dio();

      final data = {
        "amount": (amount * 100).toString(),
        "currency": currency,
      };

      final response = await dio.post(
        "https://api.stripe.com/v1/payment_intents",
        data: data,
        options: Options(
          contentType: Headers.formUrlEncodedContentType,
          headers: {
            "Authorization": "Bearer $stripeSecreteKey",
          },
        ),
      );

      if (response.data != null && response.data["client_secret"] != null) {
        return response.data["client_secret"]; // 🔥 FIXED
      }

      return null;
    } catch (e) {
      print("Intent Error: $e");
      return null;
    }
  }
}
