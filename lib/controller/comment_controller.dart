import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../model/comment_model.dart';

class CommentController extends GetxController {
  final _storage = GetStorage();
  var productComments = <String, List<CommentModel>>{}.obs;

  @override
  void onInit() {
    super.onInit();
    loadCommentsFromStorage();
  }

  void addComment(String productId, CommentModel comment) {
    if (productComments.containsKey(productId)) {
      productComments[productId]!.insert(0, comment);
    } else {
      productComments[productId] = [comment].obs;
    }
    saveCommentsToStorage();
    productComments.refresh();
  }

  void saveCommentsToStorage() {
    Map<String, dynamic> dataToSave = {};
    productComments.forEach((key, value) {
      dataToSave[key] = value.map((e) => {
        'userName': e.userName,
        'userImage': e.userImage,
        'commentText': e.commentText,
        'rating': e.rating,
        'date': e.date,
      }).toList();
    });
    _storage.write('saved_comments', dataToSave);
  }

  void loadCommentsFromStorage() {
    var storedData = _storage.read('saved_comments');
    if (storedData != null) {
      Map<String, List<CommentModel>> loadedComments = {};
      storedData.forEach((key, value) {
        loadedComments[key] = (value as List).map((e) => CommentModel(
          userName: e['userName'],
          userImage: e['userImage'],
          commentText: e['commentText'],
          rating: e['rating'].toDouble(),
          date: e['date'],
        )).toList();
      });
      productComments.assignAll(loadedComments);
    }
  }

  int getCommentCount(dynamic productId) {
    return productComments[productId.toString()]?.length ?? 0;
  }
}