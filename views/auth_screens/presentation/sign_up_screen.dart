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

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final passwordRetypeController = TextEditingController();
  final _signUpFormKey = GlobalKey<FormState>();
  bool isAgrred = false;
  bool is8chars = false;
  bool isCapital = false;
  bool isNumber = false;
  bool needsToAgree = false;

  void signUpTapped(BuildContext context) {
    if (!isAgrred) {
      setState(() {
        needsToAgree = true;
      });
    } else {
      setState(() {
        needsToAgree = false;
      });
      if (_signUpFormKey.currentState!.validate()) {
        context.read<AuthBloc>().add(
              AuthEvent.signUpUser(
                emailController.text,
                passwordController.text,
              ),
            );
      }
    }
  }

  void agreeTapped() {
    setState(() {
      isAgrred = !isAgrred;
    });
  }

  void passwordOnChanged(String input) {
    RegExp minChars = RegExp(r'^.{8,}$');
    RegExp capitalLetter = RegExp(r'.*[A-Z].*');
    RegExp oneNumber = RegExp(r'.*\d.*');

    setState(() {
      minChars.hasMatch(input) ? is8chars = true : is8chars = false;
      capitalLetter.hasMatch(input) ? isCapital = true : isCapital = false;
      oneNumber.hasMatch(input) ? isNumber = true : isNumber = false;
    });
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
                          maxWidth: 130,
                        ),
                        child: ColoredText(
                          onEnd: false,
                          text: Loc.of(context).signUpScreenTitle,
                          style: Theme.of(context).textTheme.headlineLarge!,
                        ),
                      ),
                      FAPadding.normalVertical(
                        child: Text(
                          Loc.of(context).signUpScreenDesc,
                        ),
                      ),
                    ],
                  ),
                  FAPadding.normalVertical(
                    child: Form(
                      key: _signUpFormKey,
                      child: Column(
                        // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          FAInputField(
                            controller: emailController,
                            label: Loc.of(context).signUpScreenEmail,
                            icon: Icons.mail_outline,
                            isEnabled: !state.isLoading,
                            inputType: TextInputType.emailAddress,
                            validator: (value) {
                              String pattern =
                                  r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';
                              RegExp regex = RegExp(pattern);
                              if (value == null || value.isEmpty) {
                                return Loc.of(context).signUpScreenErrorNoEmail;
                              } else if (!regex.hasMatch(value)) {
                                return Loc.of(context)
                                    .signUpScreenErrorValidEmail;
                              } else {
                                return null;
                              }
                            },
                          ),
                          FAPadding.normalVertical(
                            child: Column(
                              children: [
                                FAInputField(
                                  controller: passwordController,
                                  onChanged: passwordOnChanged,
                                  showSuffixVisible: true,
                                  inputType: TextInputType.text,
                                  label: Loc.of(context).signUpScreenPassword,
                                  icon: Icons.lock_outline,
                                  isEnabled: !state.isLoading,
                                  validator: (value) {
                                    String pattern =
                                        r'^(?=.*[A-Z])(?=.*\d)[A-Za-z\d]{8,}$';
                                    RegExp regex = RegExp(pattern);
                                    if (value == null || value.isEmpty) {
                                      return Loc.of(context)
                                          .signUpScreenErrorNoPassword;
                                    } else if (!regex.hasMatch(value)) {
                                      return Loc.of(context)
                                          .signUpScreenErrorInvalidPassword;
                                    } else {
                                      return null;
                                    }
                                  },
                                ),
                                FAPadding.small(
                                  bottom: false,
                                  child: SizedBox(
                                    width: 260,
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          children: [
                                            Text(
                                              '- ${Loc.of(context).signUpScreen8Chars}',
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .labelSmall!
                                                  .copyWith(
                                                    fontWeight: is8chars
                                                        ? FontWeight.normal
                                                        : null,
                                                    color: is8chars
                                                        ? FAColors.primaryColor
                                                        : FAColors
                                                            .textSecondary,
                                                  ),
                                            ),
                                            Text(
                                              '- ${Loc.of(context).signUpScreenCapitalLetter}',
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .labelSmall!
                                                  .copyWith(
                                                    fontWeight: isCapital
                                                        ? FontWeight.normal
                                                        : null,
                                                    color: isCapital
                                                        ? FAColors.primaryColor
                                                        : FAColors
                                                            .textSecondary,
                                                  ),
                                            ),
                                          ],
                                        ),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          children: [
                                            Text(
                                              '- ${Loc.of(context).signUpScreenNumber}',
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .labelSmall!
                                                  .copyWith(
                                                    fontWeight: isNumber
                                                        ? FontWeight.normal
                                                        : null,
                                                    color: isNumber
                                                        ? FAColors.primaryColor
                                                        : FAColors
                                                            .textSecondary,
                                                  ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          FAInputField(
                            controller: passwordRetypeController,
                            showSuffixVisible: true,
                            isEnabled: !state.isLoading,
                            label: Loc.of(context).signUpScreenPasswordRetype,
                            icon: Icons.lock_outline,
                            inputType: TextInputType.text,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return Loc.of(context)
                                    .signUpScreenErrorNoRetype;
                              } else if (value != passwordController.text) {
                                return Loc.of(context)
                                    .signUpScreenErrorPasswordNotMatch;
                              } else {
                                return null;
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              Column(
                children: [
                  FAPadding.normalVertical(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        GestureDetector(
                          onTap: agreeTapped,
                          child: Container(
                            width: 20,
                            height: 20,
                            decoration: BoxDecoration(
                              color: isAgrred
                                  ? FAColors.primaryColor
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(6),
                              border: needsToAgree
                                  ? Border.all(
                                      width: 2, color: FAColors.primaryColor)
                                  : !isAgrred
                                      ? Border.all(
                                          width: 1, color: FAColors.greyPrimary)
                                      : null,
                            ),
                            child: isAgrred
                                ? const Center(
                                    child: Icon(
                                      Icons.check,
                                      color: FAColors.generalBg,
                                      size: 14,
                                    ),
                                  )
                                : null,
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            FAPadding.normalHorizontal(
                              child: GestureDetector(
                                onTap: () {},
                                child: Text.rich(
                                  TextSpan(children: [
                                    TextSpan(
                                      text: Loc.of(context).signUpScreenAgree,
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelMedium,
                                    ),
                                    TextSpan(
                                      text: Loc.of(context).signUpScreenTos,
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelMedium!
                                          .copyWith(
                                            fontWeight: FontWeight.bold,
                                            color: FAColors.primaryColor,
                                          ),
                                    ),
                                  ]),
                                ),
                              ),
                            ),
                            const SizedBox(
                              height: 4,
                            ),
                            FAPadding.normalHorizontal(
                              child: GestureDetector(
                                onTap: () {},
                                child: Text.rich(
                                  TextSpan(children: [
                                    TextSpan(
                                      text: Loc.of(context).signUpScreenAgree,
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelMedium,
                                    ),
                                    TextSpan(
                                      text: Loc.of(context)
                                          .signUpScreenPrivacyPolicy,
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelMedium!
                                          .copyWith(
                                            fontWeight: FontWeight.bold,
                                            color: FAColors.primaryColor,
                                          ),
                                    ),
                                  ]),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  PrimaryTextButton(
                    label: Loc.of(context).signUpScreenSignUp,
                    onTap: () => signUpTapped(context),
                    isLoading: state.isLoading,
                  ),
                  const FAPadding.normalVertical(
                    child: OrDivider(),
                  ),
                  ImageUnfilledButton(
                    lable: Loc.of(context).signUpScreenSignUpGoogle,
                    imagePath: FAImages.googleLogo,
                    onTap: () => signInViaGoogle(context),
                  ),
                  FAPadding.largeVertical(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          Loc.of(context).signUpScreenHaveAccount,
                          style: Theme.of(context).textTheme.labelMedium,
                        ),
                        FAPadding.xSmallHorizontal(
                          child: GestureDetector(
                            onTap: () => context.read<AuthBloc>().add(
                                  const AuthEvent.changeScreenState(
                                      AuthScreenType.signIn),
                                ),
                            child: Text(
                              Loc.of(context).signUpScreenSignIn,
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
