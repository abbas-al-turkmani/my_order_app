import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:my_order/core/constants/strings.dart';
import 'package:my_order/features/home/presentation/home_page.dart';

import '../../../core/widgets/my_button.dart';

class OtpNumberPage extends StatelessWidget {
  const OtpNumberPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 50,
              children: [
                Text(STR.enterOTPCode(), textAlign: TextAlign.center),
                Directionality(
                  textDirection: TextDirection.ltr,
                  child: OtpTextField(
                    numberOfFields: 5,
                    clearText: true,
                    borderColor: Color(0xFF512DA8),
                    //set to true to show as box or false to show as dash
                    showFieldAsBox: true,
                    //runs when a code is typed in
                    onCodeChanged: (String code) {
                      //handle validation or checks here
                    },
                  ),
                ),

                MyButton(
                  text: STR.verifyCode(),
                  onTap: () => Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => HomePage()),
                    (route) => true,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
