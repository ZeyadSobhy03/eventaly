import 'package:eventaly/core/extension/text_ex.dart';
import 'package:eventaly/core/resources/assets_manger/assets_manger.dart';
import 'package:eventaly/core/widgets/custom_text_form_field.dart';
import 'package:eventaly/data/Dm/user_dm.dart';
import 'package:eventaly/data/firebase_services/firebase_services.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:quickalert/models/quickalert_type.dart';
import 'package:quickalert/widgets/quickalert_dialog.dart';
import '../../../core/resources/routes/routes_manger.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../core/widgets/custom_elevated_button.dart';
import '../../../core/widgets/custom_text_button.dart';
import '../../../core/widgets/divider_row.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';


class SignIn extends StatefulWidget {
  const SignIn({super.key});

  @override
  State<SignIn> createState() => _SignInState();
}

class _SignInState extends State<SignIn> {
  bool secure = true;
  late TextEditingController emailController;
  late TextEditingController passwordController;
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    emailController = TextEditingController();
    passwordController = TextEditingController();
    //navigate();
  }

  navigate() async {
    if (FirebaseAuth.instance.currentUser != null) {
      UserDm.currentUser = await FirebaseServices.getUserFromFireStore(
        FirebaseAuth.instance.currentUser!.uid,
      );
      Navigator.pushNamed(context, RouteMangers.mainLayout);
    }
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    emailController.dispose();
    passwordController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(child: Image.asset(ImageAssets.logo)),
            Expanded(
              flex: 4,
              child: Padding(
                padding: REdgeInsets.symmetric(horizontal: 16.0),
                child: SingleChildScrollView(
                  child: Form(
                    key: formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        CustomTextFormField(
                          controller: emailController,
                          validator: (input) {
                            if (input == null ||
                                input.trim().isEmpty ||
                                !input.isValidEmail) {
                              return AppLocalizations.of(context)!.enter_valid_email;
                            }
                            return null;
                          },
                          text: AppLocalizations.of(context)!.email,
                          predixIcons: Icons.email,
                        ),
                        SizedBox(height: 16.h),
                        CustomTextFormField(
                          controller: passwordController,
                          validator: (input) {
                            if (input == null || input.trim().isEmpty) {
                              return AppLocalizations.of(context)!.enter_valid_password;
                            }
                            if (input.length < 6) {
                              return AppLocalizations.of(context)!.password_must_be_6_characters;
                            }
                            return null;
                          },

                          text: AppLocalizations.of(context)!.password,
                          predixIcons: Icons.lock,
                          isSecure: secure,
                          suffixIcons:
                              secure ? Icons.visibility_off : Icons.visibility,
                          onClick: () {
                            secure = !secure;
                            setState(() {});
                          },
                        ),
                        SizedBox(height: 16.h),
                        CustomTextBottom(
                          onPress: () {
                            Navigator.pushNamed(
                              context,
                              RouteMangers.forgetPassword,
                            );
                          },
                          text: AppLocalizations.of(context)!.forget_password,
                        ),
                        SizedBox(height: 16.h),
                        CustomElevatedButton(
                          text: AppLocalizations.of(context)!.login,
                          onPress: _signIn,
                        ),
                        SizedBox(height: 16.h),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,

                          children: [
                            Text(
                              AppLocalizations.of(context)!.dont_have_account,
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                            CustomTextBottom(
                              onPress: () {
                                Navigator.pushNamed(
                                  context,
                                  RouteMangers.signUp,
                                );
                              },
                              text:
                                  AppLocalizations.of(context)!.create_account,
                            ),
                          ],
                        ),
                        SizedBox(height: 16.h),
                        DividerRow(),
                        SizedBox(height: 16.h),
                        CustomButton(
                          onPressed: _signInWithGoogle,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
  void _signInWithGoogle() async {
    try {
      // Show loading
      QuickAlert.show(
        context: context,
        type: QuickAlertType.loading,
        title: AppLocalizations.of(context)!.loading,
        text: AppLocalizations.of(context)!.please_wait,
        barrierDismissible: false,
      );

      // Wait for sign in with Google
      await FirebaseServices.signInWithGoogle();

      // Close loading
      Navigator.pop(context);

      // Show success alert
      QuickAlert.show(
        context: context,
        type: QuickAlertType.success,
        title: AppLocalizations.of(context)!.login_success,
        confirmBtnColor: Colors.green,
        onConfirmBtnTap: () {
          Navigator.pop(context); // Close success alert
          Navigator.pushNamed(context, RouteMangers.mainLayout);
        },
      );
    } catch (e) {
      // Close loading
      Navigator.pop(context);

      QuickAlert.show(
        context: context,
        type: QuickAlertType.error,
        title: AppLocalizations.of(context)!.error,
        text: AppLocalizations.of(context)!.something_went_wrong,
        confirmBtnColor: Colors.red,
        onConfirmBtnTap: () {
          Navigator.pop(context);
        },
      );
    }
  }

  void _signIn() async {
    if (!formKey.currentState!.validate()) {
      return;
    }

    try {
      // Show loading
      QuickAlert.show(
        context: context,
        type: QuickAlertType.loading,
        title: AppLocalizations.of(context)!.loading,
        text: AppLocalizations.of(context)!.please_wait,
        barrierDismissible: false,
      );

      // Wait for sign in
      // final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
      //   email: emailController.text,
      //   password: passwordController.text,
      // );
      await FirebaseServices.signIn(
        emailController.text,
        passwordController.text,
      );

      // Close loading
      Navigator.pop(context);

      // Show success alert
      QuickAlert.show(
        context: context,
        type: QuickAlertType.success,
        title: AppLocalizations.of(context)!.login_success,
        confirmBtnColor: Colors.green,
        onConfirmBtnTap: () {
          Navigator.pop(context); // Close success alert
          Navigator.pushNamed(context, RouteMangers.mainLayout);
        },
      );
    } on FirebaseAuthException catch (e) {
      // Close loading
      Navigator.pop(context);

      if (e.code == 'invalid-credential') {
        QuickAlert.show(
          context: context,
          type: QuickAlertType.error,
          title: AppLocalizations.of(context)!.error,
          text: AppLocalizations.of(context)!.error_invalid_email_or_password,
          confirmBtnColor: Colors.red,
          onConfirmBtnTap: () {
            Navigator.pop(context);
          },
        );
      }
    } catch (e) {
      // Close loading
      Navigator.pop(context);

      QuickAlert.show(
        context: context,
        type: QuickAlertType.error,
        title: AppLocalizations.of(context)!.error,
        text: AppLocalizations.of(context)!.something_went_wrong,
        confirmBtnColor: Colors.red,
        onConfirmBtnTap: () {
          Navigator.pop(context);
        },
      );
    }
  }
}
