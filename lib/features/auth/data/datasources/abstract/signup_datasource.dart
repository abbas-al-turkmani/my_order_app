import 'package:dartz/dartz.dart';

import 'package:my_order/core/network/failuer.dart';

import '../../moduls/sign_in_module.dart';

abstract class SignupDatasource {
  Future<Either<Failuer, SignInModule>> signup(String phoneNumber);
}
