import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:midtrans_sdk/midtrans_sdk.dart';
import 'package:tellonumora_app/app_accents.dart';

class BillingToggle extends StatefulWidget {
  const BillingToggle({super.key});

  @override
  State<BillingToggle> createState() => _BillingToggleState();
}

class _BillingToggleState extends State<BillingToggle> {
  static const clientKey = 'SB-Mid-client-47grtVO2OkPovLvLE.YBQkp-';
  static const serverKey = 'SB-Mid-server-cXXreaUmZcDfI61dWzXCZkWE';

  bool isYearly = false;
  MidtransSDK? midtrans;

  @override
  void initState() {
    super.initState();
    initMidtrans();
  }

  Future<void> initMidtrans() async {
    try {
      midtrans = await MidtransSDK.init(
        config: MidtransConfig(
          clientKey: clientKey,
          merchantBaseUrl: 'https://app.sandbox.midtrans.com/',
        ),
      );
      midtrans?.setTransactionFinishedCallback((result) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Payment status: ${result.status ?? "finished"}')),
        );
      });
    } catch (e) {
      debugPrint('Midtrans init error: $e');
    }
  }

  Future<void> pay() async {
    if (midtrans == null) return;

    final amount = isYearly ? 313200 : 29000;
    final client = HttpClient();
    try {
      final req = await client.postUrl(
        Uri.parse('https://app.sandbox.midtrans.com/snap/v1/transactions'),
      );
      req.headers.set('Accept', 'application/json');
      req.headers.set('Content-Type', 'application/json');
      req.headers.set(
        'Authorization',
        'Basic ${base64Encode(utf8.encode('$serverKey:'))}',
      );
      req.write(jsonEncode({
        'transaction_details': {
          'order_id': 'TELLO-${DateTime.now().millisecondsSinceEpoch}',
          'gross_amount': amount,
        },
      }));

      final res = await req.close();
      final body = await res.transform(utf8.decoder).join();
      final data = jsonDecode(body) as Map<String, dynamic>;
      await midtrans!.startPaymentUiFlow(token: data['token'] as String);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Payment error: $e')),
      );
    } finally {
      client.close();
    }
  }

  @override
  void dispose() {
    midtrans?.removeTransactionFinishedCallback();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final price = isYearly ? 'Rp 313.200' : 'Rp 29.000';
    final period = isYearly ? '/ year' : '/ month';

    return Container(
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(
        color: AppColors.widgetColor,
        borderRadius: BorderRadius.circular(20.0),
        border: Border.all(color: AppColors.lineColor, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Text(
            'TELLONUMORA MEMBERSHIP',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
              color: AppColors.lineColor,
            ),
          ),
          WidgetDividers.titleDivider,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Monthly',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: !isYearly ? FontWeight.bold : FontWeight.normal,
                      color: AppColors.mainColor,
                    ),
                  ),
                  Switch(
                    value: isYearly,
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    activeThumbColor: AppColors.mainColor,
                    activeTrackColor: AppColors.buttonSecondaryColor,
                    onChanged: (value) => setState(() => isYearly = value),
                  ),
                  Text(
                    'Yearly',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: isYearly ? FontWeight.bold : FontWeight.normal,
                      color: AppColors.mainColor,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: AppColors.mainColor,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Text(
                      '10% OFF',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  if (isYearly)
                    const Text(
                      'Rp 348.000',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.unselectedColor,
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                  Text(
                    price,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppColors.mainColor,
                    ),
                  ),
                  Text(
                    period,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.unselectedColor,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: TextButton(
              onPressed: pay,
              style: TextButton.styleFrom(
                backgroundColor: AppColors.buttonColor,
                foregroundColor: AppColors.buttonTextColor,
                textStyle: const TextStyle(fontWeight: FontWeight.bold),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16.0),
                ),
              ),
              child: const Text('PAY'),
            ),
          ),
        ],
      ),
    );
  }
}