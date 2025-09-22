import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../utils/responsive.dart';
import '../viewmodels/auth_view_model.dart';
import '../components/input_field.dart';
import '../components/loading_button.dart';
import '../components/title.dart';
import '../components/signup_prompt.dart';
import '../utils/colors.dart';
import '../utils/spacing.dart';
import '../utils/routing.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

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
                icon: Icons.person_add,
                title: 'New Here!',
                subtitle: 'Create a new account',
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
              SizedBox(height: Spacing.s20),

              InputField(
                hintText: 'Confirm Password',
                icon: Icons.lock_outline,
                obscureText: true,
                onChanged: (val) =>
                    context.read<AuthViewModel>().setConfirmPassword(val),
              ),
              SizedBox(height: Spacing.s30),

              Consumer<AuthViewModel>(
                builder: (context, authVM, _) {
                  return LoadingButton(
                    text: 'REGISTER',
                    isLoading: authVM.isLoading,
                    onPressed: () => authVM.register(),
                  );
                },
              ),
              SizedBox(height: Spacing.s30),

              SignUpPrompt(
                text: "Already have an account!",
                linkText: "Sign In",
                onPressed: () => Navigator.pushNamed(context, AppRoutes.signIn),
              ),
              SizedBox(height: Responsive.height(40)),
            ],
          ),
        ),
      ),
    );
  }
}
