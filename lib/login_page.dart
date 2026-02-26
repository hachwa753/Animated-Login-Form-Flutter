import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutteranimatelogin/widgets/my_button.dart';
import 'package:flutteranimatelogin/widgets/my_text_field.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(25.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
                  "Login",
                  style: TextStyle(
                    fontSize: 35,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey.shade700,
                  ),
                )
                .animate(delay: Duration(milliseconds: 100))
                .fade(duration: 200.ms)
                .slideY(begin: -0.3),
            SizedBox(height: 15),
            MyTextField(hintText: "Enter Email", prefixIcon: Icon(Icons.email))
                .animate(delay: Duration(milliseconds: 200))
                .fade(duration: 400.ms)
                .slideX(begin: -0.2),
            SizedBox(height: 15),
            MyTextField(
                  hintText: "Enter Password",
                  prefixIcon: Icon(Icons.lock),
                )
                .animate(delay: Duration(milliseconds: 400))
                .fade(duration: 400.ms)
                .slideX(begin: -0.2),
            SizedBox(height: 10),
            Align(
                  alignment: Alignment.bottomRight,
                  child: Text(
                    "Forgot password?",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey.shade700,
                    ),
                  ),
                )
                .animate(delay: Duration(milliseconds: 600))
                .fade(duration: 400.ms)
                .slideX(begin: -0.2),
            SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: MyButton(onPressed: () {}, btnText: "Login")
                  .animate(delay: Duration(milliseconds: 700))
                  .fade(duration: 400.ms)
                  .scale(begin: Offset(0.9, 0.9)),
            ),
            SizedBox(height: 15),
            Row(
                  children: [
                    Text(
                      "Have'nt registered yet?",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey.shade600,
                      ),
                    ),
                    SizedBox(width: 10),
                    GestureDetector(
                      onTap: () {},
                      child: Text(
                        "Register now?",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey.shade700,
                        ),
                      ),
                    ),
                  ],
                )
                .animate(delay: Duration(milliseconds: 1000))
                .fade(duration: 400.ms)
                .slideX(begin: -0.2),
          ],
        ),
      ),
    );
  }
}
