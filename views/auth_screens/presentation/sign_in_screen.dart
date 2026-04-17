import 'package:fantarise/src/settings/constants/images.dart';
import 'package:fantarise/src/settings/theme/colors.dart';
import 'package:fantarise/src/views/auth_screens/blocs/auth_bloc.dart';
import 'package:fantarise/src/widgetbook/buttons/image_button_unfilled.dart';
import 'package:fantarise/src/widgetbook/buttons/primary_text_button.dart';
import 'package:fantarise/src/widgetbook/dividers/or_divider.dart';
import 'package:fantarise/src/widgetbook/input_fields/text_input_field.dart';
import 'package:fantarise/src/widgetbook/paddings/custom_paddings.dart';
import 'package:fantarise/src/widgetbook/texts/colored_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fantarise/src/settings/l10n/app_localizations.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final _signInFormKey = GlobalKey<FormState>();

  void signInTapped(BuildContext context) {
    if (_signInFormKey.currentState!.validate()) {
      context.read<AuthBloc>().add(
            AuthEvent.signInUser(
              emailController.text,
              passwordController.text,
            ),
          );
    }
  }

  void signInViaGoogle(BuildContext context) {
    context.read<AuthBloc>().add(
          const AuthEvent.signInViaGoogle(),
        );
  }

  @override
  Widget build(BuildContext context) {
    return FAPadding.largeHorizontal(
      child: BlocBuilder<AuthBloc, AuthState>(
        builder: (context, state) {
          return Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        constraints: const BoxConstraints(
                          maxWidth: 175,
                        ),
                        child: ColoredText(
                          onEnd: false,
                          text: Loc.of(context).signInScreenTitle,
                          style: Theme.of(context).textTheme.headlineLarge!,
                        ),
                      ),
                      FAPadding.normalVertical(
                        child: Text(
                          Loc.of(context).signInScreenDesc,
                        ),
                      ),
                    ],
                  ),
                  FAPadding.normalVertical(
                    child: Form(
                      key: _signInFormKey,
                      child: Column(
                        children: [
                          FAInputField(
                            controller: emailController,
                            label: Loc.of(context).signInScreenEmail,
                            icon: Icons.mail_outline,
                            isEnabled: !state.isLoading,
                            inputType: TextInputType.emailAddress,
                            validator: (value) {
                              // Define the email pattern using a regex
                              String pattern =
                                  r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';
                              RegExp regex = RegExp(pattern);
                              if (value == null || value.isEmpty) {
                                return Loc.of(context).signInScreenEmail;
                              } else if (!regex.hasMatch(value)) {
                                return Loc.of(context)
                                    .signInScreenErrorValidEmail;
                              } else {
                                return null;
                              }
                            },
                          ),
                          FAPadding.normalVertical(
                            child: FAInputField(
                              controller: passwordController,
                              inputType: TextInputType.text,
                              isEnabled: !state.isLoading,
                              showSuffixVisible: true,
                              label: Loc.of(context).signInScreenPassword,
                              icon: Icons.lock_outline,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            Loc.of(context).signInScreenDontHaveAccount,
                            style: Theme.of(context).textTheme.labelMedium,
                          ),
                          FAPadding.xSmallHorizontal(
                            child: GestureDetector(
                              onTap: () => context.read<AuthBloc>().add(
                                    const AuthEvent.changeScreenState(
                                        AuthScreenType.signUp),
                                  ),
                              child: Text(
                                Loc.of(context).signInScreenSignUp,
                                style: Theme.of(context)
                                    .textTheme
                                    .labelMedium!
                                    .copyWith(
                                      fontWeight: FontWeight.bold,
                                      color: FAColors.primaryColor,
                                    ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 8,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            Loc.of(context).signInScreenForgotPassword,
                            style: Theme.of(context).textTheme.labelMedium,
                          ),
                          FAPadding.xSmallHorizontal(
                            child: GestureDetector(
                              onTap: () => context.read<AuthBloc>().add(
                                  const AuthEvent.changeScreenState(
                                      AuthScreenType.forgottenPassword)),
                              child: Text(
                                Loc.of(context).signInScreenRecoverPassword,
                                style: Theme.of(context)
                                    .textTheme
                                    .labelMedium!
                                    .copyWith(
                                      fontWeight: FontWeight.bold,
                                      color: FAColors.primaryColor,
                                    ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
              Column(
                children: [
                  PrimaryTextButton(
                    label: Loc.of(context).signInScreenSignIn,
                    onTap: () => signInTapped(context),
                    isLoading: state.isLoading,
                  ),
                  const FAPadding.normalVertical(
                    child: OrDivider(),
                  ),
                  ImageUnfilledButton(
                    lable: Loc.of(context).signInScreenSignInGoogle,
                    imagePath: FAImages.googleLogo,
                    onTap: () => signInViaGoogle(context),
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}
