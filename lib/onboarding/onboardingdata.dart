import 'package:flutter/material.dart';

class OnboardingModel {
  final String imagePath;
  final String title;
  final String description;

  OnboardingModel({
    required this.imagePath,
    required this.title,
    required this.description,
  });
}

final List<OnboardingModel> onboardingData = [
  OnboardingModel(
    imagePath: 'assets/images/donate_blood.png',
    title: 'Donate Blood',
    description: 'Your blood donation can make a difference and give someone another chance at life.',
  ),
  OnboardingModel(
    imagePath: 'assets/images/save_lifes.png',
    title: 'Save Lifes',
    description: 'A single blood donation can save lives and bring hope to patients in need.',
  ),
  OnboardingModel(
    imagePath: 'assets/images/connect_community.png',
    title: 'Get Connect Community',
    description: 'Join a caring community of donors and people who believe in helping others.',
  ),
];
