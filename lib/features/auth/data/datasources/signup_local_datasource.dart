import 'package:dartz/dartz.dart';

import 'package:my_order/core/network/failuer.dart';

import 'package:my_order/features/auth/data/moduls/sign_in_module.dart';

import 'abstract/signup_datasource.dart';

class SignupLocalDatasource implements SignupDatasource {
  @override
  Future<Either<Failuer, SignInModule>> signup(String phoneNumber) async {
    return Future.delayed(Duration(seconds: 5), () => right(SignInModule()));
  }
}
