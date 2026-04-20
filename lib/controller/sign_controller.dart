import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:eser/Screens/main_screen.dart';
import 'package:eser/Screens/sign_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignController extends GetxController {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;

  var isLoading = false.obs;
  var userEmail = ''.obs;
  var userName = 'Yüklenýär...'.obs;
  var userPhone = ''.obs;
  var userProfileImg = ''.obs;

  @override
  void onInit() {
    super.onInit();
    // Ulanyjy login bolan bolsa, maglumatlary çek
    if (_auth.currentUser != null) {
      fetchUserData();
    }
  }

  Future<void> fetchUserData() async {
    final user = _auth.currentUser;
    if (user == null) return;

    userEmail.value = user.email ?? "";
    try {
      DocumentSnapshot doc = await _firestore.collection('users').doc(user.uid).get();
      if (doc.exists) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        userName.value = data['username'] ?? "Ulanyjy";
        userPhone.value = data['phone'] ?? "";
        userProfileImg.value = data['profileImg'] ?? "";
      }
    } catch (e) {
      print("Fetch error: $e");
    }
  }

  Future<bool> updateProfile(String newName, String newPhone, {File? imageFile}) async {
    try {
      isLoading.value = true;
      User? user = _auth.currentUser;
      if (user == null) return false;

      String uid = user.uid;
      String? downloadUrl;

      if (imageFile != null) {
        final ref = _storage.ref().child('profileImages').child('$uid.jpg');
        await ref.putFile(imageFile);
        String rawUrl = await ref.getDownloadURL();
        // Suratyň dessine täzelenmegi üçin timestamp
        downloadUrl = "$rawUrl?t=${DateTime.now().millisecondsSinceEpoch}";
      }

      Map<String, dynamic> updateData = {
        'username': newName,
        'phone': newPhone,
      };
      if (downloadUrl != null) updateData['profileImg'] = downloadUrl;

      await _firestore.collection('users').doc(uid).update(updateData);

      // Local maglumatlary täzelemek (Ähli ekranlar dessine täzelener)
      userName.value = newName;
      userPhone.value = newPhone;
      if (downloadUrl != null) userProfileImg.value = downloadUrl;

      return true;
    } catch (e) {
      Get.snackbar("Hata", "Täzelenmedi: $e");
      return false;
    } finally {
      isLoading.value = false;
    }
  }
  // --- TÄZE GOŞULAN BÖLÜMLER ---

  // 1. Registrasiýa (SignUp)
  Future<void> signUp(String email, String password, String username, String phone) async {
    try {
      isLoading.value = true;

      UserCredential credential = await _auth.createUserWithEmailAndPassword(
          email: email,
          password: password
      );

      // Firestore-da maglumat döretmek
      await _firestore.collection('users').doc(credential.user!.uid).set({
        'uid': credential.user!.uid,
        'email': email,
        'username': username,
        'phone': phone,
        'profileImg': '',
        'createdAt': FieldValue.serverTimestamp(),
      });

      // Local state-i güncellemek
      userName.value = username;
      userPhone.value = phone;
      userEmail.value = email;

      // --- KRİTİK EKLENTİ: ANA EKRANA GÖNDER ---
      Get.offAll(() => const MainScreen());

      Get.snackbar("Şowluly", "Hasabyňyz döredildi!",
          snackPosition: SnackPosition.BOTTOM, backgroundColor: Colors.green, colorText: Colors.white);

    } on FirebaseAuthException catch (e) {
      // ... hata mesajları
    } finally {
      isLoading.value = false;
    }
  }

// 2. Giriş (Login)
  Future<void> login(String email, String password) async {
    try {
      isLoading.value = true;
      await _auth.signInWithEmailAndPassword(email: email, password: password);

      // Verileri çek
      await fetchUserData();

      // --- KRİTİK EKLENTİ: ANA EKRANA GÖNDER ---
      Get.offAll(() => const MainScreen());

      Get.snackbar("Hoş geldiňiz", "Giriş üstünlikli boldy!",
          snackPosition: SnackPosition.BOTTOM, backgroundColor: Colors.blue, colorText: Colors.white);

    } on FirebaseAuthException catch (e) {
      // ... hata mesajları
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> logout() async {
    try {
      // 1. Firebase Auth-dan çykýarys
      await _auth.signOut();

      // 2. Local state-däki maglumatlary nola deňleýäris
      userName.value = 'Yüklenýär...';
      userProfileImg.value = '';
      userEmail.value = '';
      userPhone.value = '';

      // 3. --- IŇ MÖHÜM BÖLEK: Giriş ekranyna ugratmak ---
      // SignScreen - siziň giriş/registrasiýa sahypaňyzyň ady bolmaly
      Get.offAll(() => const SignScreen());

    } catch (e) {
      Get.snackbar("Hata", "Çykyş edip bolmady: $e");
    }
  }
}