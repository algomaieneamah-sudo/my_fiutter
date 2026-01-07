import 'package:flutter/material.dart';
import 'pag1.dart';

class GoogleSignUpPage extends StatefulWidget {
  const GoogleSignUpPage({super.key});

  @override
  State<GoogleSignUpPage> createState() => _GoogleSignUpPageState();
}

class _GoogleSignUpPageState extends State<GoogleSignUpPage> {

  final TextEditingController userController = TextEditingController();
  final TextEditingController passController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("تسجيل الدخول"),
        backgroundColor: Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: userController,
              decoration: const InputDecoration(labelText: "اسم المستخدم"),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: passController,
              decoration: const InputDecoration(labelText: "كلمة السر"),
              obscureText: true, // لإخفاء كلمة السر أثناء الكتابة
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // منطق التحقق
                if (userController.text == "admin" && passController.text == "1234") {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const Menu()),
                  );
                } else {
                  // إظهار رسالة خطأ إذا كانت البيانات خاطئة
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("خطأ في البيانات!")),
                  );
                }
              },
              child: const Text("دخول"),
            ),
          ],
        ),
      ),
    );
  }
}