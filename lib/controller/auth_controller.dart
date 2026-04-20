import 'package:eser/Screens/onboarding_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:eser/Screens/main_screen.dart';
import 'package:eser/Screens/otp_screen.dart';
import 'package:eser/Screens/login_screen.dart'; // Giriş ekranyňyzyň ady

class AuthController extends GetxController {
  final _storage = GetStorage();
  final FirebaseAuth _auth = FirebaseAuth.instance;

  final Rxn<User> _firebaseUser = Rxn<User>();
  final RxBool _isFirstTime = true.obs;
  final RxBool isLoading = false.obs;
  var verificationId = ''.obs;
  int? _resendToken;
  var lastPhoneNumber = ''.obs;


  bool get isFirstTime => _isFirstTime.value;
  bool get isLoggedIn => _firebaseUser.value != null;

  @override
  void onInit() {
    super.onInit();
    _firebaseUser.bindStream(_auth.authStateChanges());

    _isFirstTime.value = _storage.read('isFirstTime') ?? true;

    once(_firebaseUser, _initialScreenRouting);
  }

  void _initialScreenRouting(User? user) {
    if (_isFirstTime.value) {

    } else {
      if (user == null) {
        Get.offAll(() =>  OnboardingScreen());
      } else {
        Get.offAll(() => const MainScreen());
      }
    }
  }


  void sendOtp(String phoneNumber) async {
    lastPhoneNumber.value = phoneNumber;
    isLoading.value = true;

    await _auth.verifyPhoneNumber(
      phoneNumber: phoneNumber,
      forceResendingToken: _resendToken,
      verificationCompleted: (PhoneAuthCredential credential) async {
        await _auth.signInWithCredential(credential);
      },
      verificationFailed: (FirebaseAuthException e) {
        isLoading.value = false;
        Get.snackbar("Hata", e.message ?? "Nätanyş ýalňyşlyk");
      },
      codeSent: (String verId, int? resendToken) {
        verificationId.value = verId;
        _resendToken = resendToken;
        isLoading.value = false;
        if (Get.currentRoute != '/OtpScreen') {
          Get.to(() => const OtpScreen());
        }
      },
      codeAutoRetrievalTimeout: (String verId) {
        verificationId.value = verId;
      },
    );
  }

  void verifyOtp(String smsCode) async {
    try {
      isLoading.value = true;
      PhoneAuthCredential credential = PhoneAuthProvider.credential(
        verificationId: verificationId.value,
        smsCode: smsCode,
      );

      await _auth.signInWithCredential(credential);

      setFirstTimeDone();
      isLoading.value = false;
      Get.offAll(() => const MainScreen());
    } catch (e) {
      isLoading.value = false;
      Get.snackbar("Error", "Giren koduňyz nädogry.");
    }
  }


  void setFirstTimeDone() {
    _isFirstTime.value = false;
    _storage.write('isFirstTime', false);
  }

  void logout() async {
    await _auth.signOut();
  }
  void resendCode() {
    if (lastPhoneNumber.value.isNotEmpty) {
      sendOtp(lastPhoneNumber.value);
    }
  }
}