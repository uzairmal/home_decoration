import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodels/onboarding_viewmodel.dart';

class OnboardingScreen extends StatelessWidget {
  OnboardingScreen({super.key});

  final List<Map<String, dynamic>> _pages = [
    {
      'title': 'Transform Your Space\nwith AI Magic',
      'description':
      'Discover how our AI-driven design assistant can help you create stunning interiors and exteriors effortlessly.',
      'image': 'assets/images/1.jpg',
    },
    {
      'title': 'Simple Steps to Your\nDream Design',
      'description':
      'Upload a photo, choose your preferred style and color tone. Let Decorify generate a personalized design for you.',
      'image': 'assets/images/2.jpg',
    },
    {
      'title': 'Decorify - Endless Design\nPossibilities',
      'description':
      'Get inspired by our design galleries, manage your projects with ease, and enjoy a seamless experience with our user-friendly interface.',
      'image': 'assets/images/3.jpg',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<OnboardingViewModel>();
    final controller = PageController();

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: controller,
                onPageChanged: vm.setPage,
                itemCount: _pages.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      children: [
                        const SizedBox(height: 20), // Reduced top spacing
                        // Larger Image Container
                        Container(
                          height: MediaQuery.of(context).size.height * 0.45, // Increased from 0.3 to 0.35
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(24),
                            color: const Color(0xFFF5F5F5),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(24),
                            child: _buildImageWidget(index),
                          ),
                        ),
                        const SizedBox(height: 32), // Reduced spacing
                        // Title
                        Text(
                          _pages[index]['title'] ?? '',
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF2D2D2D),
                            height: 1.3,
                          ),
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 12), // Reduced spacing
                        // Description
                        Flexible(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            child: Text(
                              _pages[index]['description'] ?? '',
                              style: const TextStyle(
                                fontSize: 14,
                                color: Color(0xFF9E9E9E),
                                height: 1.5,
                              ),
                              textAlign: TextAlign.center,
                              maxLines: 4,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            // Bottom section
            Container(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      _pages.length,
                          (index) => AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        height: 8,
                        width: vm.currentPage == index ? 24 : 8,
                        decoration: BoxDecoration(
                          color: vm.currentPage == index
                              ? const Color(0xFFC49A6C)
                              : const Color(0xFFE0E0E0),
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                  if (vm.currentPage == _pages.length - 1)
                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: ElevatedButton(
                        onPressed: () => Navigator.pushReplacementNamed(context, '/signup'),
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          "Let's Get Started!",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    )
                  else
                    Row(
                      children: [
                        TextButton(
                          onPressed: () {
                            controller.animateToPage(
                              _pages.length - 1,
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
                            );
                          },
                          child: const Text(
                            'Skip',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFFC49A6C),
                            ),
                          ),
                        ),
                        const Spacer(),
                        SizedBox(
                          height: 56,
                          child: ElevatedButton(
                            onPressed: () {
                              controller.nextPage(
                                duration: const Duration(milliseconds: 300),
                                curve: Curves.easeInOut,
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(horizontal: 32),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Text(
                              'Continue',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImageWidget(int index) {
    try {
      return Image.asset(
        _pages[index]['image'] as String,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          // Debug print to see what's wrong
          print("Error loading image: ${_pages[index]['image']}");
          print("Error: $error");
          return _buildFallbackImage(index);
        },
      );
    } catch (e) {
      print("Exception loading image: $e");
      return _buildFallbackImage(index);
    }
  }

  Widget _buildFallbackImage(int index) {
    return Container(
      color: const Color(0xFFF5F5F5),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              _getIconForIndex(index),
              size: 80, // Increased icon size
              color: const Color(0xFFC49A6C).withOpacity(0.5),
            ),
            const SizedBox(height: 8),
            const Text(
              'Image loading...',
              style: TextStyle(
                fontSize: 12,
                color: Color(0xFF9E9E9E),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Helper method for fallback icons
  IconData _getIconForIndex(int index) {
    switch (index) {
      case 0:
        return Icons.auto_awesome;
      case 1:
        return Icons.photo_camera;
      case 2:
        return Icons.design_services;
      default:
        return Icons.home_outlined;
    }
  }
}