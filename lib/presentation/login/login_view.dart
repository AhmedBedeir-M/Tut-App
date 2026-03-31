import 'package:flutter/material.dart';
import 'package:untitled/presentation/resoursces/assets_manager.dart';
import 'package:untitled/presentation/resoursces/color_manager.dart';
import 'package:untitled/presentation/resoursces/font_manager.dart';
import 'package:untitled/presentation/resoursces/routes_manager.dart';
import 'package:untitled/presentation/resoursces/string_manager.dart';
import 'package:untitled/presentation/resoursces/value_manager.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(AppPadding.p30),
          child: Column(
            children: [
              const SizedBox(height: 80),

              /// LOGO
              Padding(
                padding: EdgeInsets.all(AppPadding.p14),
                child: GestureDetector(
                  child: SizedBox(
                    width: AppSize.s200,
                    height: AppSize.s200,
                    child: Image.asset(ImageAssets.splashLogo),
                  ),
                ),
              ),

              const SizedBox(height: 70),

              /// USERNAME
              TextField(
                decoration: InputDecoration(
                  hintText: AppStrings.userName,
                  filled: true,
                  fillColor: ColorManager.white,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 15,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              /// PASSWORD
              TextField(
                obscureText: true,
                decoration: InputDecoration(
                  hintText: AppStrings.password,
                  filled: true,
                  fillColor: ColorManager.white,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 15,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 35),

              /// LOGIN BUTTON
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacementNamed(context, Routes.mainRoute);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ColorManager.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                  child: Text(
                    AppStrings.logIn,
                    style: TextStyle(
                      fontSize: FontSize.s16,
                      color: ColorManager.white,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              /// FORGET + SIGNUP
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: () {
                      Navigator.pushReplacementNamed(
                        context,
                        Routes.forgotPasswordRoute,
                      );
                    },
                    child: Text(
                      AppStrings.fogetPassword,
                      style: TextStyle(color: ColorManager.dark),
                    ),
                  ),

                  TextButton(
                    onPressed: () {
                      Navigator.pushReplacementNamed(
                        context,
                        Routes.signUpRoute,
                      );
                    },
                    child: Text(
                      AppStrings.signUp,
                      style: TextStyle(color: ColorManager.dark),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
