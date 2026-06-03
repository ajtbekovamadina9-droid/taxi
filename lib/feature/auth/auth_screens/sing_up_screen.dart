import 'package:flutter/material.dart';
import 'package:taxi/feature/auth/auth_screens/sing_in_screen.dart';
import '../../main/widgets/main_button_widget.dart';
import '../../main/widgets/social_button_widget.dart';

import '../widgets/phone_input_widget.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({Key? key}) : super(key: key);

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController _phoneController = TextEditingController();
  bool _isAgreed = false;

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
          onPressed: () {},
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
                          const Text('Присоединяйтесь к GoRide', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                          const SizedBox(width: 6),
                          const Text('✨', style: TextStyle(fontSize: 22)),
                        ],
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        "Давайте начнем! Введите свой номер телефона, чтобы создать аккаунт GoRide.",
                        style: TextStyle(fontSize: 15, color: Colors.grey, height: 1.4),
                      ),
                      const SizedBox(height: 32),

                      PhoneInputWidget(controller: _phoneController),
                      const SizedBox(height: 16),

                      Row(
                        children: [
                          Checkbox(
                            value: _isAgreed,
                            activeColor: const Color(0xFF00A859),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                            onChanged: (val) => setState(() => _isAgreed = val ?? false),
                          ),
                          Expanded(
                            child: RichText(
                              text: const TextSpan(
                                text: 'Я согласен с ',
                                style: TextStyle(color: Colors.black, fontSize: 14),
                                children: [
                                  TextSpan(text: 'Условиями использования', style: TextStyle(color: Color(0xFF00A859), fontWeight: FontWeight.w600)),
                                  TextSpan(text: ' GoRide.'),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),

                      Center(
                        child: GestureDetector(
                          onTap: () {
                            Navigator.push(context, MaterialPageRoute(builder: (context) => const SignInScreen()));
                          },
                          child: RichText(
                            text: const TextSpan(
                              text: 'Уже есть аккаунт? ',
                              style: TextStyle(color: Colors.grey, fontSize: 14),
                              children: [
                                TextSpan(text: 'Войти', style: TextStyle(color: Color(0xFF00A859), fontWeight: FontWeight.bold)),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),

                      Row(children: [Expanded(child: Divider(color: Colors.grey.shade200)), const Padding(padding: EdgeInsets.symmetric(horizontal: 16), child: Text('или', style: TextStyle(color: Colors.grey))), Expanded(child: Divider(color: Colors.grey.shade200))]),
                      const SizedBox(height: 16),

                      SocialButtonWidget(image: Image.asset('assets/images/google.png'), text: 'Продолжить через Google', onPressed: () {}),
                      SocialButtonWidget(image: Image.asset('assets/images/apple.png'), text: 'Продолжить через Apple', onPressed: () {}),
                      SocialButtonWidget(image: Image.asset('assets/images/facebook.png'), text: 'Продолжить через Facebook', onPressed: () {}),
                    ],
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: MainButtonWidget(
                  text: 'Зарегистрироваться',
                  isEnabled: _isAgreed,
                  onPressed: () {
                    print("Номер: ${_phoneController.text}");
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