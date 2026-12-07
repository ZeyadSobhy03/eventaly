import 'package:material_ui/material_ui.dart';
import 'package:eventaly/core/extension/text_ex.dart';
import 'package:eventaly/core/widgets/custom_text_form_field.dart';
import 'package:eventaly/core/resources/assets_manger/assets_manger.dart';
import 'package:eventaly/data/firebase_services/firebase_services.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:eventaly/l10n/app_localizations.dart';

class ForgetPassword extends StatelessWidget {
  const ForgetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    final local = AppLocalizations.of(context)!;
    TextEditingController emailController = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: Text(local.forget_password),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Image.asset(ImageAssets.forgetPassword),
              const SizedBox(height: 20),
              Text(
                local.enter_email_reset_password,
                style: const TextStyle(fontSize: 18),
              ),
              const SizedBox(height: 20),
              CustomTextFormField(
                text: local.email,
                predixIcons: Icons.email,
                controller: emailController,
                validator: (input) {
                  if (input == null ||
                      input.trim().isEmpty ||
                      !input.isValidEmail) {
                    return local.valid_email;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () async {
                  final email = emailController.text.trim();

                  if (!email.isValidEmail) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(local.valid_email),
                      ),
                    );
                    return;
                  }

                  try {
                    await FirebaseServices.forgetPassword(email);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(local.check_inbox_reset),
                      ),
                    );
                  } on FirebaseAuthException catch (e) {
                    String errorMessage = local.unexpected_error;

                    if (e.code == 'user-not-found') {
                      errorMessage = local.user_not_found;
                    } else if (e.code == 'too-many-requests') {
                      errorMessage = local.too_many_requests;
                    }

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(errorMessage)),
                    );
                  } catch (e) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(local.unexpected_error),
                      ),
                    );
                  }
                },
                child: Text(local.reset_password),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
