import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SortScreen extends StatefulWidget {
  const SortScreen({super.key});

  @override
  State<SortScreen> createState() => _SortScreenState();
}

class _SortScreenState extends State<SortScreen> {
  RangeValues _currentRangeValues = const RangeValues(32, 105);
  String _selectedSize = 'M';
  String _selectedCategory = 'Eşikler';
  Color _selectedColor = const Color(0xFFD6C8C0);

  final List<String> _sizes = ['XS', 'S', 'M', 'L', 'XL'];
  final List<String> _categories = ['Ählisi', 'Eşikler', 'Kosmetika', 'Sumkalar'];
  final List<Color> _colors = [
    const Color(0xFFC4B5B0),
    const Color(0xFFEFE5C9),
    const Color(0xFFFDCEDF),
    const Color(0xFFD6C8C0),
    const Color(0xFFAFDCEB),
    const Color(0xFFE5C1C1),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final size = MediaQuery.of(context).size;
    final bool isTablet = size.width > 600;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: isDark ? Colors.white : Colors.black),
          onPressed: () => Get.back(),
        ),
        title: Text(
          'sort_title'.tr,
          style: TextStyle(
            color: isDark ? Colors.white : Colors.black87,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: isTablet ? size.width * 0.1 : 20.0,
            vertical: 10,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSectionTitle(context, 'price_range'.tr),
              RangeSlider(
                values: _currentRangeValues,
                min: 0,
                max: 500,
                activeColor: const Color(0xFFCA8385),
                inactiveColor: isDark ? Colors.white12 : Colors.grey[300],
                onChanged: (RangeValues values) {
                  setState(() {
                    _currentRangeValues = values;
                  });
                },
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildPriceBox("${_currentRangeValues.start.round()} TMT", isDark),
                  const Text("-", style: TextStyle(fontSize: 20)),
                  _buildPriceBox("${_currentRangeValues.end.round()} TMT", isDark),
                ],
              ),
              const SizedBox(height: 15),
              Divider(
                color: Colors.grey,
                thickness: 0.5,
              ),
              const SizedBox(height: 15),



              _buildSectionTitle(context, 'colors'.tr),
              SizedBox(
                height: 50,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: _colors.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 15),
                  itemBuilder: (context, index) {
                    bool isSelected = _selectedColor == _colors[index];
                    return GestureDetector(
                      onTap: () => setState(() => _selectedColor = _colors[index]),
                      child: Container(
                        width: 45,
                        height: 45,
                        decoration: BoxDecoration(
                          color: _colors[index],
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: isSelected ? const Color(0xFFCA8385) : Colors.transparent,
                            width: 2.5,
                          ),
                        ),
                        child: isSelected
                            ? Icon(Icons.check, color: Colors.white.withOpacity(0.8), size: 20)
                            : null,
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 15),
              Divider(
                color: Colors.grey,
                thickness: 0.5,
              ),
              const SizedBox(height: 15),

              _buildSectionTitle(context, 'sizes'.tr),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: _sizes.map((s) {
                  bool isSelected = _selectedSize == s;
                  return GestureDetector(
                    onTap: () => setState(() => _selectedSize = s),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      decoration: BoxDecoration(
                        color: isSelected ? Colors.transparent : (isDark ? Colors.white10 : Colors.white),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: isSelected ? const Color(0xFF333333) : Colors.grey.shade300,
                          width: 1.5,
                        ),
                      ),
                      child: Text(
                        s,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: isSelected ? (isDark ? Colors.white : Colors.black) : Colors.grey,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 15),
              Divider(
                color: Colors.grey,
                thickness: 0.5,
              ),
              const SizedBox(height: 15),

              _buildSectionTitle(context, 'categories'.tr),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: _categories.map((c) {
                    bool isSelected = _selectedCategory == c;
                    return Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: ChoiceChip(
                        label: Text(c),
                        selected: isSelected,
                        onSelected: (val) => setState(() => _selectedCategory = c),
                        selectedColor: Colors.transparent,
                        backgroundColor: isDark ? Colors.white10 : Colors.white,
                        labelStyle: TextStyle(
                          color: isSelected ? (isDark ? Colors.white : Colors.black) : Colors.grey,
                          fontWeight: FontWeight.bold,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                          side: BorderSide(
                            color: isSelected ? const Color(0xFF333333) : Colors.grey.shade300,
                            width: 1.0,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 50),

              SizedBox(
                width: double.infinity,
                height: 60,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF333333),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  ),
                  onPressed: () {
                    Get.back(result: _currentRangeValues);
                  },
                  child: Text(
                    'apply_filters'.tr,
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Theme.of(context).brightness == Brightness.dark ? Colors.white : Colors.black87,
        ),
      ),
    );
  }

  Widget _buildPriceBox(String text, bool isDark) {
    return Container(
      width: 140,
      padding: const EdgeInsets.symmetric(vertical: 15),
      decoration: BoxDecoration(
        color: isDark ? Colors.white10 : Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: isDark ? Colors.white12 : Colors.grey.shade200),
      ),
      child: Center(
        child: Text(
          text,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
      ),
    );
  }
}