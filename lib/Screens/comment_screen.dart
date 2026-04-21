import 'package:eser/controller/comment_controller.dart';
import 'package:eser/model/comment_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class CommentsScreen extends StatelessWidget {
  final dynamic product;
  const CommentsScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final CommentController controller = Get.find<CommentController>();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? Colors.black : Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: isDark ? Colors.white : Colors.black),
          onPressed: () => Get.back(),
        ),
        title: Text(
          "Önümiň synlary",
          style: TextStyle(
            color: isDark ? Colors.white : Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
      ),
      body: Stack(
        children: [
          Obx(() {
            final comments = controller.productComments[product.id.toString()] ?? [];
            if (comments.isEmpty) {
              return const Center(child: Text("Entäk syn ýok"));
            }
            return ListView.builder(
              itemCount: comments.length,
              padding: const EdgeInsets.only(bottom: 100, top: 10),
              itemBuilder: (context, index) {
                final c = comments[index];
                return _buildCommentItem(c, isDark);
              },
            );
          }),
          Positioned(
            bottom: 30,
            left: 40,
            right: 40,
            child: ElevatedButton(
              onPressed: () => showAddCommentSheet(context, product.id.toString()),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2D2D2D),
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
              ),
              child: const Text(
                "Syn ýazmak",
                style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCommentItem(CommentModel c, bool isDark) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundImage: AssetImage(c.userImage ?? 'assets/profil.jfif'),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      c.userName,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: isDark ? Colors.white : Colors.black,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Row(
                      children: List.generate(5, (i) {
                        return Icon(
                          Icons.star,
                          size: 16,
                          color: i < c.rating ? Colors.amber : Colors.grey[300],
                        );
                      }),
                    ),
                  ],
                ),
              ),
              Text(
                c.date,
                style: const TextStyle(color: Colors.grey, fontSize: 12),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            c.commentText,
            style: TextStyle(
              color: isDark ? Colors.white70 : Colors.black87,
              fontSize: 14,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  void showAddCommentSheet(BuildContext context, String productId) {
    final CommentController controller = Get.find<CommentController>();
    final TextEditingController textController = TextEditingController();
    var selectedStars = 0.obs;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(30))),
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom + 20,
          left: 25,
          right: 25,
          top: 15,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(10))),
            const SizedBox(height: 25),
            const Text(
              "Nähili bahalandyrýaňyz?",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black),
            ),
            const SizedBox(height: 20),
            Obx(() => Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(5, (index) {
                return GestureDetector(
                  onTap: () => selectedStars.value = index + 1,
                  child: Icon(
                    index < selectedStars.value ? Icons.star : Icons.star_border,
                    size: 45,
                    color: index < selectedStars.value ? Colors.amber : Colors.grey[300],
                  ),
                );
              }),
            )),
            const SizedBox(height: 25),
            TextField(
              controller: textController,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: "Synyňyzy ýazyň...",
                hintStyle: const TextStyle(color: Colors.grey),
                filled: true,
                fillColor: Colors.grey[50],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide(color: Colors.grey.shade200),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide(color: Colors.grey.shade100),
                ),
              ),
            ),
            const SizedBox(height: 25),
            Obx(() => ElevatedButton(
              onPressed: () {
                if (textController.text.isNotEmpty && selectedStars.value > 0) {
                  final String currentUserName = GetStorage().read('user_name') ?? "Ulanyjy";

                  controller.addComment(
                    productId,
                    CommentModel(
                      userName: currentUserName,
                      date: _getCurrentFormattedDate(),
                      commentText: textController.text,
                      rating: selectedStars.value.toDouble(),
                      userImage: 'assets/profil.jfif',
                    ),
                  );
                  Get.back();
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: selectedStars.value > 0 ? const Color(0xFF2D2D2D) : Colors.grey[200],
                minimumSize: const Size(double.infinity, 55),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                elevation: 0,
              ),
              child: Text(
                "Syny ugratmak",
                style: TextStyle(
                  color: selectedStars.value > 0 ? Colors.white : Colors.black45,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            )),
          ],
        ),
      ),
    );
  }
  String _getCurrentFormattedDate() {
    DateTime now = DateTime.now();
    List months = ["Ýan", "Few", "Mar", "Apr", "Maý", "Iýun", "Iýul", "Awg", "Sen", "Okt", "Noý", "Dek"];
    return "${now.day} ${months[now.month - 1]} ${now.year}";
  }
}