import 'package:eventaly/core/extension/text_ex.dart';
import 'package:eventaly/data/firebase_services/firebase_services.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:quickalert/quickalert.dart';
import 'package:eventaly/l10n/app_localizations.dart';

import '../../../core/resources/assets_manger/assets_manger.dart';
import '../../../core/resources/routes/routes_manger.dart';
import '../../../core/widgets/custom_elevated_button.dart';
import '../../../core/widgets/custom_text_button.dart';
import '../../../core/widgets/custom_text_form_field.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  bool securePassword = true;
  bool secureConfirmPassword = true;
  late TextEditingController nameController;
  late TextEditingController emailController;
  late TextEditingController passwordController;
  late TextEditingController rePasswordController;
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController();
    emailController = TextEditingController();
    passwordController = TextEditingController();
    rePasswordController = TextEditingController();
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    rePasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final local = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(local.register),
      ),
      body: Column(
        children: [
          Expanded(flex: 1, child: Image.asset(ImageAssets.logo)),
          Expanded(
            flex: 4,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: SingleChildScrollView(
                child: Form(
                  key: formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      CustomTextFormField(
                        controller: nameController,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return local.valid_name;
                          }
                          return null;
                        },
                        text: local.name,
                        predixIcons: Icons.person,
                      ),
                      SizedBox(height: 16.h),
                      CustomTextFormField(
                        controller: emailController,
                        validator: (input) {
                          if (input == null || input.trim().isEmpty || !input.isValidEmail) {
                            return local.valid_email;
                          }
                          return null;
                        },
                        text: local.email,
                        predixIcons: Icons.email,
                      ),
                      SizedBox(height: 16.h),
                      CustomTextFormField(
                        controller: passwordController,
                        validator: (input) {
                          if (input == null || input.trim().isEmpty) {
                            return local.password_required;
                          }
                          if (input.length < 6) {
                            return local.password_length;
                          }
                          return null;
                        },
                        text: local.password,
                        predixIcons: Icons.lock,
                        isSecure: securePassword,
                        suffixIcons: securePassword ? Icons.visibility_off : Icons.visibility,
                        onClick: () {
                          setState(() {
                            securePassword = !securePassword;
                          });
                        },
                      ),
                      SizedBox(height: 16.h),
                      CustomTextFormField(
                        controller: rePasswordController,
                        validator: (input) {
                          if (input == null || input.trim().isEmpty) {
                            return local.password_required;
                          }
                          if (input != passwordController.text) {
                            return local.password_match;
                          }
                          return null;
                        },
                        text: local.re_password,
                        predixIcons: Icons.lock,
                        isSecure: secureConfirmPassword,
                        suffixIcons: secureConfirmPassword ? Icons.visibility_off : Icons.visibility,
                        onClick: () {
                          setState(() {
                            secureConfirmPassword = !secureConfirmPassword;
                          });
                        },
                      ),
                      SizedBox(height: 16.h),
                      CustomElevatedButton(
                        text: local.register,
                        onPress: _signUp,
                      ),
                      SizedBox(height: 16.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(local.already_have_account),
                          CustomTextBottom(
                            text: local.login,
                            onPress: () {
                              Navigator.pushNamed(context, RouteMangers.signIn);
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  _signUp() async {
    final local = AppLocalizations.of(context)!;
    if (!formKey.currentState!.validate()) return;

    try {
      QuickAlert.show(
        context: context,
        type: QuickAlertType.loading,
        title: local.loading,
        text: local.please_wait,
        barrierDismissible: false,
      );

      await FirebaseServices.signUp(
        emailController.text.trim(),
        passwordController.text.trim(),
        nameController.text.trim(),
      );

      Navigator.pop(context);

      QuickAlert.show(
        context: context,
        type: QuickAlertType.success,
        title: local.success,
        text: local.account_created,
        onConfirmBtnTap: () {
          Navigator.pop(context);
          Navigator.pushNamed(context, RouteMangers.signIn);
        },
      );
    } on FirebaseAuthException catch (e) {
      Navigator.pop(context);

      if (e.code == 'weak-password') {
        QuickAlert.show(
          context: context,
          type: QuickAlertType.error,
          title: local.error,
          text: local.weak_password,
        );
      } else if (e.code == 'email-already-in-use') {
        QuickAlert.show(
          context: context,
          type: QuickAlertType.error,
          title: local.error,
          text: local.email_in_use,
        );
      }
    } catch (e) {
      Navigator.pop(context);
      QuickAlert.show(
        context: context,
        type: QuickAlertType.error,
        title: local.error,
        text: local.generic_error,
      );
    }
  }
}
