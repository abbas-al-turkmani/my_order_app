import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_order/core/app_cubit/app_cubit.dart';
import 'package:my_order/core/constants/strings.dart';
import 'package:my_order/core/gen/assets.gen.dart';
import 'package:my_order/core/widgets/my_app_bar.dart';
import 'package:my_order/features/auth/presentation/otp_number_page.dart';

import '../../../core/widgets/my_button.dart';

class SignupPage extends StatelessWidget {
  const SignupPage({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController textEditingController = TextEditingController(
      text: '',
    );

    return Scaffold(
      appBar: myAppBar(),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Form(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 50,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 20,
                    children: [
                      Text(
                        STR.enterYourPhoneNumber(),
                        textAlign: TextAlign.start,
                      ),
                      Directionality(
                        textDirection: TextDirection.ltr,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          spacing: 20,
                          children: [
                            Card(
                              elevation: 1,
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Assets.images.syrianFlag.image(width: 25),
                                    Text("+963"),
                                  ],
                                ),
                              ),
                            ),
                            Expanded(
                              child: TextFormField(
                                maxLength: 9,
                                controller: textEditingController,
                                keyboardType: TextInputType.phone,
                                decoration: InputDecoration(
                                  labelText: STR.enterYourPhoneNumber(),
                                  hint: Text('9xx xxx xxx'),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  MyButton(
                    text: STR.sendVerificationCode(),
                    onTap: () {
                      context.read<AppCubit>().setUserPhoneNumber(
                        textEditingController.value.text,
                      );

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => OtpNumberPage(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
