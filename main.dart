import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Recipe App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
        fontFamily: 'SF Pro Text',
      ),
      home: const RecipePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class RecipePage extends StatefulWidget {
  const RecipePage({super.key});

  @override
  State<RecipePage> createState() => _RecipePageState();
}

class _RecipePageState extends State<RecipePage> {
  bool isLightMode = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: isLightMode
          ? const Color.fromARGB(255, 231, 122, 110)
          : const Color(0xFF121212), // Dark mode background
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Header with mode switch
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Recipe Details',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: isLightMode ? Colors.black87 : Colors.white,
                        letterSpacing: -0.5,
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        color: isLightMode
                            ? Colors.white
                            : const Color(0xFF2C2C2C),
                        borderRadius: BorderRadius.circular(30),
                        boxShadow: isLightMode
                            ? [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.05),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2),
                                ),
                              ]
                            : null,
                      ),
                      child: IconButton(
                        onPressed: () {
                          setState(() {
                            isLightMode = !isLightMode;
                          });
                        },
                        icon: Icon(
                          isLightMode ? Icons.dark_mode : Icons.light_mode,
                          color: isLightMode
                              ? Colors.amber.shade700
                              : Colors.amber.shade300,
                        ),
                        tooltip:
                            'Switch to ${isLightMode ? 'Dark' : 'Light'} Mode',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                // Recipe Card
                Container(
                  width: double.infinity,
                  constraints: const BoxConstraints(maxWidth: 500),
                  decoration: BoxDecoration(
                    color: isLightMode ? Colors.white : const Color(0xFF1E1E1E),
                    borderRadius: BorderRadius.circular(32),
                    boxShadow: isLightMode
                        ? [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.08),
                              blurRadius: 20,
                              offset: const Offset(0, 4),
                            ),
                          ]
                        : null,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Hero image with gradient overlay for text
                      ClipRRect(
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(32),
                          topRight: Radius.circular(32),
                        ),
                        child: Stack(
                          children: [
                            Image.asset(
                              'assets/images/cookies.jpg',
                              height: 220,
                              width: double.infinity,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  height: 220,
                                  width: double.infinity,
                                  color: Colors.grey.shade300,
                                  child: const Icon(
                                    Icons.broken_image,
                                    size: 50,
                                    color: Colors.grey,
                                  ),
                                );
                              },
                            ),
                            Positioned(
                              bottom: 0,
                              left: 0,
                              right: 0,
                              child: Container(
                                padding: const EdgeInsets.all(20),
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [
                                      Colors.transparent,
                                      Colors.black.withOpacity(0.7),
                                    ],
                                  ),
                                ),
                                child: Text(
                                  'Dubai Chocolate Chewy Cookies',
                                  style: TextStyle(
                                    fontSize: 26,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                    shadows: [
                                      Shadow(
                                        blurRadius: 8,
                                        color: Colors.black.withOpacity(0.5),
                                        offset: const Offset(1, 1),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Prep & Difficulty row
                            Row(
                              children: [
                                _buildInfoChip(
                                  icon: Icons.timer_outlined,
                                  label: 'Prep: 15 min',
                                  isLightMode: isLightMode,
                                ),
                                const SizedBox(width: 12),
                                _buildInfoChip(
                                  icon: Icons.thermostat_outlined,
                                  label: 'Difficulty: Easy',
                                  isLightMode: isLightMode,
                                ),
                              ],
                            ),
                            const SizedBox(height: 24),

                            // Ingredients Section
                            Text(
                              'Ingredients',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                                color: isLightMode
                                    ? Colors.black87
                                    : Colors.white,
                              ),
                            ),
                            const SizedBox(height: 12),
                            _buildIngredientList(isLightMode),
                            const SizedBox(height: 8),

                            // Extra note
                            Container(
                              margin: const EdgeInsets.only(top: 12),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: isLightMode
                                    ? Colors.grey.shade50
                                    : const Color(0xFF2A2A2A),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.note_alt_outlined,
                                    size: 16,
                                    color: isLightMode
                                        ? Colors.grey.shade600
                                        : Colors.grey.shade400,
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      'Pro tip: Do not overmix',
                                      style: TextStyle(
                                        fontSize: 13,
                                        fontStyle: FontStyle.italic,
                                        color: isLightMode
                                            ? Colors.grey.shade700
                                            : Colors.grey.shade400,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInfoChip({
    required IconData icon,
    required String label,
    required bool isLightMode,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: isLightMode ? Colors.grey.shade100 : const Color(0xFF2C2C2C),
        borderRadius: BorderRadius.circular(40),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            size: 16,
            color: isLightMode ? Colors.grey.shade700 : Colors.grey.shade400,
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: isLightMode ? Colors.grey.shade800 : Colors.grey.shade300,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIngredientList(bool isLightMode) {
    final List<String> ingredients = [
      '1 pack chocolate marshmallow',
      '1 pack chopped pistachios',
      '1 Dark Chocolate Chunks',
      '1 Nutella for Stuffing',
      '1 Cup of Chocolate Chips',
    ];

    return Column(
      children: ingredients.map((ingredient) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                Icons.circle,
                size: 8,
                color: isLightMode
                    ? Colors.green.shade600
                    : Colors.green.shade400,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  ingredient,
                  style: TextStyle(
                    fontSize: 15,
                    color: isLightMode
                        ? Colors.grey.shade800
                        : Colors.grey.shade300,
                    height: 1.4,
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
