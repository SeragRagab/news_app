import 'package:flutter/material.dart';

class CategoryModel {
  final String id;
  final String title;
  final String subtitle;
  final String imagePath;

  const CategoryModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.imagePath,
  });

  static const allCategories = [
    CategoryModel(
      id: 'general',
      title: 'General',
      subtitle: 'Top headlines',
      imagePath: 'assets/images/general.jpg',
    ),
    CategoryModel(
      id: 'sports',
      title: 'Sports',
      subtitle: 'Matches & scores',
      imagePath: 'assets/images/sports.jpg',
    ),
    CategoryModel(
      id: 'technology',
      title: 'Technology',
      subtitle: 'AI, chips & apps',
      imagePath: 'assets/images/technology.jpg',
    ),
    CategoryModel(
      id: 'business',
      title: 'Business',
      subtitle: 'Markets & economy',
      imagePath: 'assets/images/business.jpg',
    ),
    CategoryModel(
      id: 'entertainment',
      title: 'Entertainment',
      subtitle: 'Movies & culture',
      imagePath: 'assets/images/entertainment.jpg',
    ),
    CategoryModel(
      id: 'health',
      title: 'Health',
      subtitle: 'Wellness & care',
      imagePath: 'assets/images/health.jpg',
    ),
    CategoryModel(
      id: 'science',
      title: 'Science',
      subtitle: 'Space, climate & physics',
      imagePath: 'assets/images/science.jpg',
    ),
  ];
}