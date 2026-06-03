import 'package:flutter/material.dart';
import '../../main/widgets/main_button_widget.dart';
import '../../main/widgets/social_button_widget.dart';
import '../widgets/phone_input_widget.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({Key? key}) : super(key: key);

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final TextEditingController _phoneController = TextEditingController();
  bool _rememberMe = false;

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          const Text('С возвращением!', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
                          const SizedBox(width: 6),
                          const Text('👋', style: TextStyle(fontSize: 22)),
                        ],
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        "Пожалуйста, введите свой номер телефона, чтобы войти в аккаунт GoRide.",
                        style: TextStyle(fontSize: 15, color: Colors.grey, height: 1.4),
                      ),
                      const SizedBox(height: 32),

                      PhoneInputWidget(controller: _phoneController),
                      const SizedBox(height: 16),

                      Row(
                        children: [
                          Checkbox(
                            value: _rememberMe,
                            activeColor: const Color(0xFF00A859),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                            onChanged: (val) => setState(() => _rememberMe = val ?? false),
                          ),
                          const Text('Запомнить меня', style: TextStyle(color: Colors.black, fontSize: 15, fontWeight: FontWeight.w500)),
                        ],
                      ),
                      const SizedBox(height: 24),

                      Row(children: [Expanded(child: Divider(color: Colors.grey.shade200)), const Padding(padding: EdgeInsets.symmetric(horizontal: 16), child: Text('или', style: TextStyle(color: Colors.grey))), Expanded(child: Divider(color: Colors.grey.shade200))]),
                      const SizedBox(height: 16),

                      SocialButtonWidget(image: Image.asset('assets/images/google.png'), text: 'Продолжить через Google', onPressed: () {}),
                      SocialButtonWidget(image: Image.asset('assets/images/apple.png'), text: 'Продолжить через Apple', onPressed: () {}),
                      SocialButtonWidget(image: Image.asset('assets/images/facebook.png'), text: 'Продолжить через Facebook', onPressed: () {}),
                      SocialButtonWidget(image: Image.asset('assets/images/x.png'), text: 'Продолжить через X', onPressed: () {}),
                    ],
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: MainButtonWidget(
                  text: 'Войти',
                  onPressed: () {
                    print("Номер для входа: ${_phoneController.text}");
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}