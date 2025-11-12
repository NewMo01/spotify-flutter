import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:spotify/general/general.dart';
import 'package:spotify/logic/cubit/auth_cubit.dart';
import 'package:spotify/presentation/widgets/appbar.dart';
import 'package:spotify/presentation/widgets/button.dart';
import 'package:spotify/presentation/widgets/small_widgets.dart';
import 'package:spotify/presentation/widgets/text.dart';
import 'package:spotify/presentation/widgets/text_field.dart';

class RegisterDetailsScreen extends StatefulWidget {
  const RegisterDetailsScreen({super.key, required this.isSignin});

  final bool isSignin;

  @override
  State<RegisterDetailsScreen> createState() => _RegisterDetailsScreenState();
}

class _RegisterDetailsScreenState extends State<RegisterDetailsScreen> {
  final _formKey = GlobalKey<FormState>();

  final _emailController = TextEditingController();

  final _passController = TextEditingController();

  final _nameController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passController.dispose();
    _nameController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: MyAppBar(title: buildLogoImg()),
        bottomNavigationBar: widget.isSignin
            ? _buildSignInBottomAppBar(context)
            : _buildRegisterBottomAppBar(context),
        body: BlocConsumer<AuthCubit, AuthCubitState>(
          listener: (context, state) {
            if (state is AuthCubitUserSignedState) {
              Navigator.of(
                context,
              ).pushNamedAndRemoveUntil(AppRoutes.home, (_) => false);
            }
            if (state is AuthCubitFailedState) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: MyText(txt: state.msg)));
            }
          },
          builder: (builderContext, state) {
            if (state is AuthCubitCheckingState) {
              return Scaffold(
                body: const Center(child: CircularProgressIndicator()),
              );
            } else {
              return SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: 30,
                    horizontal: screenWidth * 0.068,
                  ),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        MyText(
                          txt: widget.isSignin ? 'Sign In' : 'Register',
                          size: screenWidth * 0.073,
                          weight: FontWeight.bold,
                          align: TextAlign.center,
                        ),
                        const SizedBox(height: 15),
                        _buildSupportTxtRow(),
                        SizedBox(height: widget.isSignin ? 38 : 26),
                        //text field
                        widget.isSignin
                            ? _buildSignInFields()
                            : _buildSignUPFields(),
                        const SizedBox(height: 34),
                        MyButton(
                          vertical: 26,
                          child: MyText(
                            txt: widget.isSignin ? 'Sign In' : 'Create Account',
                          ),
                          pressed: () {
                            if (_formKey.currentState!.validate()) {
                              if (widget.isSignin) {
                                context.read<AuthCubit>().signin(
                                  _emailController.text,
                                  _passController.text,
                                );
                              } else {
                                context.read<AuthCubit>().signup(
                                  _nameController.text,
                                  _emailController.text,
                                  _passController.text,
                                );
                              }
                            }
                          },
                        ),
                        const SizedBox(height: 40),
                        _buildDivider(),
                        const SizedBox(height: 40),
                        _buildOtherAuthRow(),
                      ],
                    ),
                  ),
                ),
              );
            }
          },
        ),
      ),
    );
  }

  _buildRegisterBottomAppBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const MyText(txt: 'Do you have an account?', size: 14),
          TextButton(
            onPressed: () {
              Navigator.pushReplacementNamed(
                context,
                AppRoutes.registerDetails,
                arguments: true,
              );
            },
            child: const MyText(
              txt: 'sign In',
              size: 14,
              color: AppColors.textClickableBlue,
            ),
          ),
        ],
      ),
    );
  }

  _buildSignInBottomAppBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const MyText(txt: 'not a member ?', size: 14),
          TextButton(
            onPressed: () {
              Navigator.pushReplacementNamed(
                context,
                AppRoutes.registerDetails,
                arguments: false,
              );
            },
            child: const MyText(
              txt: 'register now',
              color: AppColors.textClickableBlue,
              size: 14,
            ),
          ),
        ],
      ),
    );
  }

  _buildOtherAuthRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SvgPicture.asset(AppVectors.googleIcon),
        SvgPicture.asset(
          AppVectors.appleIcon,
          colorFilter: ColorFilter.mode(
            Theme.of(context).brightness == Brightness.dark
                ? AppColors.bgWhite
                : AppColors.bgBlack,
            BlendMode.srcIn,
          ),
        ),
      ],
    );
  }

  _buildDivider() {
    return const Row(
      children: [
        Flexible(flex: 1, child: Divider()),
        MyText(txt: '  Or  '),
        Flexible(flex: 1, child: Divider()),
      ],
    );
  }

  _buildSignUPFields() {
    return Column(
      children: [
        MyTextField(controller: _nameController, hintTxt: 'Full Name'),
        const SizedBox(height: 18),
        MyTextField(controller: _emailController, hintTxt: 'Enter Email'),
        const SizedBox(height: 18),
        MyTextField(controller: _passController, hintTxt: 'Password'),
      ],
    );
  }

  _buildSignInFields() {
    return Column(
      children: [
        MyTextField(
          controller: _emailController,
          hintTxt: 'enter username or email',
        ),
        const SizedBox(height: 18),
        MyTextField(controller: _passController, hintTxt: 'Password'),
      ],
    );
  }

  _buildSupportTxtRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const MyText(
          txt: 'If you need any support ',
          weight: FontWeight.w400,
          size: 12,
        ),
        GestureDetector(
          onTap: () {},
          child: MyText(
            txt: 'click here',
            color: AppColors.textClickableGreen,
            size: 12,
            weight: FontWeight.w400,
          ),
        ),
      ],
    );
  }
}
