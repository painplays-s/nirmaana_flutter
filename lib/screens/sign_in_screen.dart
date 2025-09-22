import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../utils/responsive.dart';
import '../viewmodels/auth_view_model.dart';
import '../components/input_field.dart';
import '../components/loading_button.dart';
import '../components/title.dart';
import '../components/signup_prompt.dart';
import '../components/text_button.dart';
import '../utils/colors.dart';
import '../utils/spacing.dart';
import '../utils/routing.dart';

class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Responsive.init(context);

    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: Responsive.padding(30)),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(height: Responsive.height(40)),
              const ScreenTitle(
                icon: Icons.lock_person,
                title: 'Welcome Back!',
                subtitle: 'Log in to your account',
              ),
              SizedBox(height: Spacing.s40),

              InputField(
                hintText: 'Email',
                icon: Icons.email,
                onChanged: (val) => context.read<AuthViewModel>().setEmail(val),
                keyboardType: TextInputType.emailAddress,
              ),
              SizedBox(height: Spacing.s20),

              InputField(
                hintText: 'Password',
                icon: Icons.lock,
                obscureText: true,
                onChanged: (val) =>
                    context.read<AuthViewModel>().setPassword(val),
              ),
              SizedBox(height: Spacing.s15),

              CustomTextButton(
                text: 'Forgot Password?',
                onPressed: () => context.read<AuthViewModel>().forgotPassword(),
              ),
              SizedBox(height: Spacing.s30),

              Consumer<AuthViewModel>(
                builder: (context, authVM, _) {
                  return LoadingButton(
                    text: 'LOGIN',
                    isLoading: authVM.isLoading,
                    onPressed: () => authVM.login(),
                  );
                },
              ),
              SizedBox(height: Spacing.s30),

              SignUpPrompt(
                text: "Don't have an account?",
                linkText: "Sign Up",
                onPressed: () => Navigator.pushNamed(context, AppRoutes.signUp),
              ),
              SizedBox(height: Responsive.height(40)),
            ],
          ),
        ),
      ),
    );
  }
}
