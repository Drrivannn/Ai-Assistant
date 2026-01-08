import 'dart:convert';
import 'package:ai_assistant_project/controllers/image_controller.dart';
import 'package:ai_assistant_project/helper/pref.dart';
import 'package:ai_assistant_project/widget/app_snackbar.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_animate/flutter_animate.dart';

class ImageFeature extends StatefulWidget {
  const ImageFeature({super.key});

  @override
  State<ImageFeature> createState() => _ImageFeatureState();
}

class _ImageFeatureState extends State<ImageFeature> {
  final _c = Get.put(ImageController());

  @override
  Widget build(BuildContext context) {
    // Ensure existing mq global is used if available, or get from context
    final size = MediaQuery.of(context).size;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          'AI Image Generator',
          style: TextStyle(
            color:
                Theme.of(context).appBarTheme.titleTextStyle?.color ??
                Theme.of(context).colorScheme.onSurface,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        iconTheme: Theme.of(context).iconTheme,
        actions: [
          IconButton(
            padding: const EdgeInsets.only(right: 10),
            onPressed: () {
              if (Get.isDarkMode) {
                Get.changeThemeMode(ThemeMode.light);
                Pref.isDarkMode = false;
              } else {
                Get.changeThemeMode(ThemeMode.dark);
                Pref.isDarkMode = true;
              }
              setState(() {});
            },
            icon: Icon(
              Get.isDarkMode
                  ? Icons.light_mode_rounded
                  : Icons.dark_mode_rounded,
              color: Theme.of(context).iconTheme.color,
              size: 26,
            ),
          ),
        ],
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Colors.blue.withOpacity(0.15),
                Theme.of(context).scaffoldBackgroundColor,
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
        ),
      ),
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
        ),
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: EdgeInsets.symmetric(
            horizontal: size.width * 0.05,
            vertical: size.height * 0.02,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Input Area
              Container(
                decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color: isDark ? Colors.grey[800]! : Colors.grey[200]!,
                    width: 1.5,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.blue.withOpacity(0.05),
                      blurRadius: 15,
                      spreadRadius: 2,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    TextFormField(
                      controller: _c.textC,
                      textAlign: TextAlign.start,
                      minLines: 3,
                      maxLines: 6,
                      style: TextStyle(
                        color: Theme.of(context).textTheme.bodyLarge?.color,
                        fontSize: 16,
                      ),
                      onTapOutside: (e) => FocusScope.of(context).unfocus(),
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.transparent,
                        hintText:
                            'Describe user imagination to create an image, example: "A futuristic city with flying cars"...',
                        hintStyle: TextStyle(
                          color: Theme.of(context).hintColor.withOpacity(0.6),
                        ),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.all(20),
                      ),
                    ),

                    // Button inside the input box styling/bottom right
                    Align(
                      alignment: Alignment.bottomRight,
                      child: Padding(
                        padding: const EdgeInsets.only(right: 8.0, bottom: 8.0),
                        child: IconButton(
                          onPressed: () {
                            _c.textC.clear();
                          },
                          icon: Icon(Icons.clear, color: Colors.grey[400]),
                          tooltip: 'Clear text',
                        ),
                      ),
                    ),
                  ],
                ),
              ).animate().fadeIn(duration: 600.ms).slideY(begin: 0.1, end: 0),

              const SizedBox(height: 30),

              // Generate Button
              Obx(
                () => _c.isLoading.value
                    ? Center(
                        child: Column(
                          children: [
                            const CircularProgressIndicator(color: Colors.blue),
                            const SizedBox(height: 15),
                            Text(
                                  'AI is creating your masterpiece...',
                                  style: TextStyle(
                                    color: isDark
                                        ? Colors.blue[300]
                                        : Colors.blue[700],
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                  ),
                                )
                                .animate(
                                  onPlay: (controller) => controller.repeat(),
                                )
                                .shimmer(
                                  duration: 1500.ms,
                                  color: Colors.blue[100],
                                ),
                          ],
                        ),
                      )
                    : Container(
                        height: 55,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF5856D6).withOpacity(0.3),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                          gradient: const LinearGradient(
                            colors: [Color(0xFF007AFF), Color(0xFF5856D6)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.transparent,
                            shadowColor: Colors.transparent,
                            shape: const StadiumBorder(),
                          ),
                          onPressed: () {
                            FocusScope.of(context).unfocus();
                            if (_c.textC.text.isNotEmpty) {
                              _c.generateImage();
                            } else {
                              AppSnackbar.info(
                                'Please enter a description first',
                                title: 'Alert',
                              );
                            }
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: const [
                              Icon(Icons.auto_awesome, color: Colors.white),
                              SizedBox(width: 10),
                              Text(
                                'Generate Image',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
              ),

              const SizedBox(height: 30),

              // Image Display Area
              Obx(() {
                if (_c.imageUrl.isEmpty) {
                  return Container(
                    height: size.height * 0.4,
                    decoration: BoxDecoration(
                      color: isDark ? Colors.grey[900] : Colors.grey[200],
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(
                        color: isDark ? Colors.grey[800]! : Colors.grey[300]!,
                      ),
                    ),
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.image_search_rounded,
                            size: 80,
                            color: isDark ? Colors.grey[800] : Colors.grey[400],
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'Your imagination appears here',
                            style: TextStyle(
                              color: isDark
                                  ? Colors.grey[600]
                                  : Colors.grey[500],
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ).animate().fadeIn();
                }

                return Column(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            blurRadius: 15,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(24),
                        child: _c.imageUrl.value.startsWith('http')
                            ? Image.network(
                                _c.imageUrl.value,
                                fit: BoxFit.cover,
                                loadingBuilder: (ctx, child, loadingProgress) {
                                  if (loadingProgress == null) return child;
                                  return Container(
                                    height: size.height * 0.4,
                                    color: isDark
                                        ? Colors.grey[900]
                                        : Colors.grey[200],
                                    child: const Center(
                                      child: CircularProgressIndicator(
                                        color: Colors.blue,
                                      ),
                                    ),
                                  );
                                },
                                errorBuilder: (context, error, stackTrace) =>
                                    _buildErrorContainer(size, isDark),
                              )
                            : Image.memory(
                                base64Decode(_c.imageUrl.value.split(',').last),
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) =>
                                    _buildErrorContainer(size, isDark),
                              ),
                      ),
                    ).animate().scale(
                      duration: 500.ms,
                      curve: Curves.easeOutBack,
                    ),

                    const SizedBox(height: 24),

                    // Actions
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Clear
                        _buildActionButton(
                          icon: Icons.refresh,
                          label: 'Clear',
                          color: Colors.orange,
                          onTap: () {
                            _c.imageUrl.value = '';
                            _c.textC.clear();
                          },
                        ),
                        const SizedBox(width: 20),
                        // Download
                        _buildActionButton(
                          icon: _c.isDownloading.value
                              ? Icons.hourglass_empty_rounded
                              : Icons.download_rounded,
                          label: _c.isDownloading.value
                              ? 'Downloading...'
                              : 'Download',
                          color: _c.isDownloading.value
                              ? Colors.grey
                              : Colors.blue,
                          onTap: _c.isDownloading.value
                              ? () {}
                              : () {
                                  _c.downloadImage();
                                },
                        ),
                      ],
                    ).animate().fadeIn(delay: 400.ms),
                  ],
                );
              }),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildErrorContainer(Size size, bool isDark) {
    return Container(
      height: size.height * 0.4,
      color: isDark ? Colors.grey[900] : Colors.grey[200],
      child: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, color: Colors.red, size: 40),
            SizedBox(height: 8),
            Text('Failed to load image', style: TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return ElevatedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, size: 20),
      label: Text(label),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        elevation: 4,
      ),
    );
  }
}
