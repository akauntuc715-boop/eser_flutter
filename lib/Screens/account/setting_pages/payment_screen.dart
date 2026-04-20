import 'package:eser/Screens/account/setting_pages/add_new_cart_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  List<Map<String, dynamic>> cards = [
    {
      "bank": "Senagat bank",
      "number": "5214 4321 5678 4345",
      "name": "Nazar Nuryýew",
      "date": "12/24",
      "color": const Color(0xFF0F5D26),
      "isMain": true,
    },
    {
      "bank": "Halk bank",
      "number": "5214 4321 5678 2313",
      "name": "Nazar Nuryýew",
      "date": "12/24",
      "color": const Color(0xFF0A3EAD),
      "isMain": false,
    }
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final size = MediaQuery.of(context).size;

    final int crossAxisCount = size.width > 800 ? 2 : 1;
    final double maxContentWidth = size.width > 1200 ? 1000 : size.width;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new, color: isDark ? Colors.white : Colors.black, size: 20),
          onPressed: () => Get.back(),
        ),
        title: Text(
          'my_cards'.tr,
          style: TextStyle(
            color: isDark ? Colors.white : Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: size.width > 600 ? 22 : 18,
          ),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxContentWidth),
          child: cards.isEmpty
              ? _buildEmptyState(isDark)
              : GridView.builder(
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
            physics: const BouncingScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              mainAxisExtent: 280,
              crossAxisSpacing: 10,
            ),
            itemCount: cards.length,
            itemBuilder: (context, index) {
              return _buildDismissibleCard(cards[index], index, size);
            },
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Get.to(()=>AddCardScreen()),
        backgroundColor: isDark ? Colors.white : const Color(0xFF2D2D2D),
        label:  Text("new_card".tr, style: TextStyle(color: Colors.grey,fontWeight: FontWeight.bold)),
        icon: Icon(Icons.add, color: isDark ? Colors.black : Colors.white),
      ),
    );
  }

  Widget _buildEmptyState(bool isDark) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.credit_card_off_outlined, size: 80, color: Colors.grey[400]),
        const SizedBox(height: 20),
        Text("no_cards_added".tr, style: TextStyle(color: Colors.grey[500], fontSize: 16)),
      ],
    );
  }

  Widget _buildDismissibleCard(Map<String, dynamic> card, int index, Size size) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Dismissible(
      key: Key(card['number']),
      direction: DismissDirection.endToStart,
      confirmDismiss: (direction) async {
        return await _showDeleteConfirmDialog(isDark);
      },
      onDismissed: (direction) {
        setState(() {
          cards.removeAt(index);
        });
      },
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 30),
        margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
        decoration: BoxDecoration(
          color: const Color(0xFFCA8385).withOpacity(0.8),
          borderRadius: BorderRadius.circular(25),
        ),
        child: const Icon(Icons.delete_sweep_outlined, color: Colors.white, size: 40),
      ),
      child: Card(
        color: Colors.transparent,
        elevation: 0,
        child: Column(
          children: [
            Container(
              width: double.infinity,
              height: 200,
              margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: card['color'],
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: card['color'].withOpacity(0.3),
                    blurRadius: 15,
                    offset: const Offset(0, 8),
                  )
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(card['bank'], style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w600)),
                      const Icon(Icons.contactless_outlined, color: Colors.white, size: 28),
                    ],
                  ),
                  Text(
                    card['number'],
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                      fontFamily: 'monospace',
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("card_holder".tr, style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 10)),
                          Text(card['name'], style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w500)),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("card_holder".tr,style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 10)),
                          Text(card['date'], style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w500)),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Row(
                children: [
                  Transform.scale(
                    scale: 0.9,
                    child: Checkbox(
                      value: card['isMain'],
                      activeColor: const Color(0xFFCA8385),
                      onChanged: (val) {
                        setState(() {
                          for (var c in cards) { c['isMain'] = false; }
                          card['isMain'] = val;
                        });
                      },
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                    ),
                  ),
                  Text(
                      "main_payment_card".tr,
                    style: TextStyle(color: isDark ? Colors.white70 : Colors.grey[600], fontSize: 13),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<bool?> _showDeleteConfirmDialog(bool isDark) {
    return showModalBottomSheet<bool>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 25),
            Text('delete_confirm_title'.tr, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text('delete_confirm_subtitle'.tr, style: TextStyle(color: Colors.grey[500])),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: Text('yes_delete'.tr, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text('cancel'.tr, style: TextStyle(color: isDark ? Colors.white70 : Colors.black87)),
            ),
          ],
        ),
      ),
    );
  }
}