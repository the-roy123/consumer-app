import 'package:dailymoo/src/presentation/features/auth/controller/auth_router.dart';
import 'package:dailymoo/src/presentation/features/phoneauth/ui/phoneauth.dart';
import 'package:dailymoo/src/presentation/features/register/ui/register_screen.dart';
import 'package:dailymoo/src/presentation/shared/loader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
import 'package:provider/provider.dart';

class AuthRouter extends StatefulWidget {
  final String path;
  final args;

  const AuthRouter({Key? key, required this.path, required this.args})
      : super(key: key);
  @override
  _AuthRouterState createState() => _AuthRouterState();
}

class _AuthRouterState extends State<AuthRouter> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration.zero, () {
      context.read<AuthRouterController>().getPref();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthRouterController>(
        builder: (context, controller, child) {
      if (controller.accessToken.isEmpty &&
          controller.tempAccessToken.isNotEmpty) {
        return RegisterScreen(
          args: widget.args,
          path: widget.path,
          refname: controller.refname,
          refcode: controller.refcode,
        );
      } else if (controller.accessToken.isEmpty &&
          controller.tempAccessToken.isEmpty) {
        return KeyboardVisibilityProvider(
          child: PhoneAuthScreen(
            args: widget.args,
            path: widget.path,
          ),
        );
      }
      return Loader();
    });
  }
}
