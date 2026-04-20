import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OrderScreen extends StatelessWidget {
  const OrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final double screenWidth = MediaQuery.of(context).size.width;

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: theme.scaffoldBackgroundColor,
        appBar: AppBar(
          backgroundColor: theme.appBarTheme.backgroundColor,
          elevation: 0,
          surfaceTintColor: Colors.transparent,
          title: Text(
            'order_history'.tr,
            style: theme.appBarTheme.titleTextStyle?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(50),
            child: Container(
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: isDark ? Colors.white10 : Colors.grey.shade100,
                    width: 1,
                  ),
                ),
              ),
              child: TabBar(
                isScrollable: screenWidth < 450,
                tabAlignment: screenWidth < 450 ? TabAlignment.start : TabAlignment.center,
                labelColor: const Color(0xFFCA8385),
                unselectedLabelColor: isDark ? Colors.white38 : Colors.grey,
                indicatorColor: const Color(0xFFCA8385),
                indicatorWeight: 3,
                indicatorSize: TabBarIndicatorSize.label,
                dividerColor: Colors.transparent,
                labelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                tabs: [
                  Tab(text: "completed".tr),
                  Tab(text: "ongoing".tr),
                  Tab(text: "cancelled".tr),
                ],
              ),
            ),
          ),
        ),
        body: TabBarView(
          physics: const BouncingScrollPhysics(),
          children: [
            // Tamamlanan siparişler listesi (Resimdeki tasarım burada)
            _buildOrderList(context),
            _buildEmptyState(context, "no_ongoing".tr, Icons.local_shipping_outlined),
            _buildEmptyState(context, "no_cancelled".tr, Icons.cancel_outlined),
          ],
        ),
      ),
    );
  }

  // Sipariş listesini oluşturan widget
  Widget _buildOrderList(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: 2, // Örnek sayı
      separatorBuilder: (context, index) => const SizedBox(height: 16),
      itemBuilder: (context, index) {
        return _buildOrderCard(
          context,
          invNo: "#21342",
          title: index == 0 ? "Sumka DX" : "Sumka Bag DX",
          price: "245,99 TMT",
          total: "403.98",
          date: "24 Noý 2022",
          size: "L",
          status: "Gowşuryldy", // 'completed'.tr yerine resimdeki ifadeyi yazdım
        );
      },
    );
  }

  // RESİMDEKİ TASARIM: Sipariş Kartı
  Widget _buildOrderCard(
      BuildContext context, {
        required String invNo,
        required String title,
        required String price,
        required String total,
        required String date,
        required String size,
        required String status,
      }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withOpacity(0.05) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          if (!isDark)
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Üst Bilgi: INV No, Durum ve Tarih
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("INV $invNo", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xFFE8F5E9), // Açık yeşil arka plan
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  status,
                  style: const TextStyle(color: Color(0xFF4CAF50), fontSize: 12, fontWeight: FontWeight.w600),
                ),
              ),
              Text(date, style: TextStyle(color: Colors.grey.shade500, fontSize: 12)),
            ],
          ),
          const Divider(height: 24),

          // Orta Bölüm: Resim ve Ürün Detayı
          Row(
            children: [
              Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset('assets/s5.png', errorBuilder: (c, e, s) => const Icon(Icons.shopping_bag)),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Text(price, style: const TextStyle(color: Color(0xFFCA8385), fontWeight: FontWeight.w600)),
                        const SizedBox(width: 12),
                        Text("Ulylyk : $size", style: TextStyle(color: Colors.grey.shade600, fontSize: 13)),
                      ],
                    ),
                  ],
                ),
              ),
              const Text("x1", style: TextStyle(color: Colors.grey)),
            ],
          ),
          const SizedBox(height: 16),

          Row(
            children: [
              const Text("Jemi", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
              const Spacer(),
              Text("TMT $total", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Color(0xFFCA8385))),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  child: Text("Maglumat", style: TextStyle(color: isDark ? Colors.white : Colors.black87)),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black87,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  child: const Text("Bahalandyrma"),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context, String message, IconData icon) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final double screenWidth = MediaQuery.of(context).size.width;

    return Center(
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 40),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(30),
                decoration: BoxDecoration(
                  color: isDark ? Colors.white.withOpacity(0.03) : Colors.grey[50],
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  size: (screenWidth * 0.2).clamp(70, 100),
                  color: isDark ? Colors.white10 : Colors.grey[200],
                ),
              ),
              const SizedBox(height: 24),
              Text(message, style: TextStyle(color: isDark ? Colors.white54 : Colors.grey[600])),
              const SizedBox(height: 32),
              OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Color(0xFFCA8385)),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: Text("start_shopping".tr, style: const TextStyle(color: Color(0xFFCA8385))),
              ),
            ],
          ),
        ),
      ),
    );
  }
}