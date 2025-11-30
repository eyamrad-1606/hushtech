import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'staff_page.dart';
import 'history_page.dart';

class AlertItem {
  final String title;
  final String message;
  final String level;
  final DateTime timestamp;

  AlertItem({
    required this.title,
    required this.message,
    required this.level,
    required this.timestamp,
  });
}

class StudentPage extends StatefulWidget {
  const StudentPage({super.key});

  @override
  State<StudentPage> createState() => _StudentPageState();
}

class _StudentPageState extends State<StudentPage> with SingleTickerProviderStateMixin {
  final List<AlertItem> studentAlerts = [];
  final List<AlertItem> staffAlerts = [];

  int tapCount = 0;
  bool showHiddenMessage = true;
  final String hiddenMessage = "✨ Bienvenue sur HushTech ! Garde le calme 😉";

  // Animation controller
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;

  // Couleurs de notifications vibrantes
  static const Color notificationLevel1 = Color(0xFF4FC3F7);
  static const Color notificationLevel2 = Color(0xFFFFB74D);
  static const Color notificationLevel3 = Color(0xFFEF5350);
  static const Color primaryColor = Color(0xFF6A1B9A);
  static const Color secondaryColor = Color(0xFF9C27B0);
  static const Color deepViolet = Color(0xFF4A148C);
  static const Color black = Color(0xFF000000);
  static const Color accentColor = Color(0xFFE1BEE7);
  static const Color backgroundColor = Color(0xFFFAFAFA);
  static const Color textDark = Color(0xFF424242);
  static const Color textLight = Color(0xFF757575);
  static const Color successColor = Color(0xFF66BB6A);

  final List<AlertItem> pendingStudentAlerts = [
    AlertItem(
      title: "Chambre G1-2",
      message: "Nous avons détecté un niveau sonore élevé dans ta chambre (10 min). Merci de vérifier 😊",
      level: "Niveau 1",
      timestamp: DateTime.now(),
    ),
    AlertItem(
      title: "Chambre G1-2",
      message: "Niveau sonore élevé dans le secteur 3 depuis 20 min. Veuillez garder le calme.",
      level: "Niveau 2",
      timestamp: DateTime.now(),
    ),
  ];

  final AlertItem staffAlert = AlertItem(
    title: "Chambre G1-2",
    message: "Niveau sonore prolongé détecté (11:40). Action recommandée : vérification.",
    level: "Niveau 3",
    timestamp: DateTime.now(),
  );

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    _scaleAnimation = Tween<double>(
      begin: 0.8,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.elasticOut,
    ));

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeIn,
    ));

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _animationController.forward();
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void handleTap() {
    setState(() {
      if (showHiddenMessage) {
        showHiddenMessage = false;
        return;
      }

      if (tapCount < pendingStudentAlerts.length) {
        _animationController.forward(from: 0.0);
        studentAlerts.insert(0, pendingStudentAlerts[tapCount]);
        tapCount++;
        _triggerHapticFeedback();
      } else if (tapCount == pendingStudentAlerts.length) {
        staffAlerts.add(staffAlert);
        tapCount++;
        _animationController.forward().then((_) {
          Navigator.push(
            context,
            PageRouteBuilder(
              pageBuilder: (context, animation, secondaryAnimation) => StaffPage(staffAlerts: staffAlerts),
              transitionsBuilder: (context, animation, secondaryAnimation, child) {
                return FadeTransition(
                  opacity: animation,
                  child: child,
                );
              },
              transitionDuration: const Duration(milliseconds: 600),
            ),
          );
        });
      }
    });
  }

  void _triggerHapticFeedback() {
    HapticFeedback.lightImpact();
  }

  Color _getLevelColor(String level) {
    switch (level) {
      case "Niveau 1":
        return notificationLevel1;
      case "Niveau 2":
        return notificationLevel2;
      case "Niveau 3":
        return notificationLevel3;
      default:
        return primaryColor;
    }
  }

  Color _getLevelBackgroundColor(String level) {
    switch (level) {
      case "Niveau 1":
        return notificationLevel1.withOpacity(0.15);
      case "Niveau 2":
        return notificationLevel2.withOpacity(0.15);
      case "Niveau 3":
        return notificationLevel3.withOpacity(0.15);
      default:
        return primaryColor.withOpacity(0.15);
    }
  }

  Color _getLevelGlowColor(String level) {
    switch (level) {
      case "Niveau 1":
        return notificationLevel1.withOpacity(0.3);
      case "Niveau 2":
        return notificationLevel2.withOpacity(0.3);
      case "Niveau 3":
        return notificationLevel3.withOpacity(0.3);
      default:
        return primaryColor.withOpacity(0.3);
    }
  }

  IconData _getLevelIcon(String level) {
    switch (level) {
      case "Niveau 1":
        return Icons.info_outline;
      case "Niveau 2":
        return Icons.warning_amber_outlined;
      case "Niveau 3":
        return Icons.error_outline;
      default:
        return Icons.notifications_none;
    }
  }

  void _handleOkPressed(AlertItem alert) {
    setState(() {
      studentAlerts.remove(alert);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(Icons.check_circle, color: successColor),
            const SizedBox(width: 8),
            const Text("Alerte résolue !"),
          ],
        ),
        backgroundColor: Colors.white,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        elevation: 6,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: deepViolet,
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.white.withOpacity(0.3),
                  width: 1.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: deepViolet.withOpacity(0.5),
                    blurRadius: 8,
                    spreadRadius: 1,
                  ),
                ],
              ),
              child: ClipOval(
                child: Image.asset(
                  'assets/images/logo.png',
                  fit: BoxFit.contain,
                  width: 24,
                  height: 24,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(
                      Icons.volume_off_rounded,
                      color: Colors.white,
                      size: 18,
                    );
                  },
                ),
              ),
            ),
            const SizedBox(width: 12),
            const Text(
              "Bonjour",
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: Colors.white,
                fontSize: 20,
              ),
            ),
          ],
        ),
        backgroundColor: primaryColor,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          if (studentAlerts.isNotEmpty)
            ScaleTransition(
              scale: _scaleAnimation,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                margin: const EdgeInsets.only(right: 16),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  "${studentAlerts.length}",
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
          IconButton(
            icon: const Icon(Icons.history, color: Colors.white),
            onPressed: () {
              Navigator.push(
                context,
                PageRouteBuilder(
                  pageBuilder: (context, animation, secondaryAnimation) => HistoryPage(),
                  transitionsBuilder: (context, animation, secondaryAnimation, child) {
                    return SlideTransition(
                      position: Tween<Offset>(
                        begin: const Offset(1.0, 0.0),
                        end: Offset.zero,
                      ).animate(animation),
                      child: child,
                    );
                  },
                ),
              );
            },
          ),
        ],
      ),
      body: GestureDetector(
        onTap: handleTap,
        child: Stack(
          children: [
            if (studentAlerts.isNotEmpty)
              ListView(
                padding: const EdgeInsets.all(16),
                children: studentAlerts.asMap().entries.map((entry) {
                  final index = entry.key;
                  final alert = entry.value;
                  final levelColor = _getLevelColor(alert.level);
                  final glowColor = _getLevelGlowColor(alert.level);

                  return ScaleTransition(
                    scale: _scaleAnimation,
                    child: FadeTransition(
                      opacity: _fadeAnimation,
                      child: Container(
                        margin: EdgeInsets.only(
                          bottom: 12,
                          top: index == 0 ? 0 : 8,
                        ),
                        child: Card(
                          elevation: 4,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              color: Colors.white,
                              boxShadow: [
                                BoxShadow(
                                  color: glowColor,
                                  blurRadius: 15,
                                  spreadRadius: 2,
                                ),
                              ],
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    width: 40,
                                    height: 40,
                                    decoration: BoxDecoration(
                                      color: _getLevelBackgroundColor(alert.level),
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: levelColor.withOpacity(0.3),
                                        width: 2,
                                      ),
                                    ),
                                    child: Icon(
                                      _getLevelIcon(alert.level),
                                      color: levelColor,
                                      size: 20,
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Expanded(
                                              child: Text(
                                                alert.title,
                                                style: const TextStyle(
                                                  fontWeight: FontWeight.w700,
                                                  color: textDark,
                                                  fontSize: 16,
                                                ),
                                              ),
                                            ),
                                            Container(
                                              padding: const EdgeInsets.symmetric(
                                                horizontal: 12,
                                                vertical: 4,
                                              ),
                                              decoration: BoxDecoration(
                                                color: _getLevelBackgroundColor(alert.level),
                                                borderRadius: BorderRadius.circular(8),
                                                border: Border.all(
                                                  color: levelColor.withOpacity(0.3),
                                                ),
                                              ),
                                              child: Text(
                                                alert.level,
                                                style: TextStyle(
                                                  color: levelColor,
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 8),
                                        Text(
                                          alert.message,
                                          style: const TextStyle(
                                            color: textLight,
                                            fontSize: 14,
                                            height: 1.4,
                                          ),
                                        ),
                                        const SizedBox(height: 12),
                                        Row(
                                          children: [
                                            Row(
                                              children: [
                                                Icon(
                                                  Icons.access_time,
                                                  color: levelColor,
                                                  size: 14,
                                                ),
                                                const SizedBox(width: 4),
                                                Text(
                                                  DateFormat('dd/MM/yy • HH:mm').format(alert.timestamp),
                                                  style: TextStyle(
                                                    color: textLight.withOpacity(0.7),
                                                    fontSize: 12,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            const Spacer(),
                                            Row(
                                              children: [
                                                OutlinedButton(
                                                  onPressed: () {
                                                    ScaffoldMessenger.of(context).showSnackBar(
                                                      SnackBar(
                                                        content: const Text("Navigation vers la zone..."),
                                                        backgroundColor: levelColor,
                                                        behavior: SnackBarBehavior.floating,
                                                        shape: RoundedRectangleBorder(
                                                          borderRadius: BorderRadius.circular(8),
                                                        ),
                                                      ),
                                                    );
                                                  },
                                                  style: OutlinedButton.styleFrom(
                                                    foregroundColor: levelColor,
                                                    side: BorderSide(color: levelColor),
                                                    padding: const EdgeInsets.symmetric(horizontal: 12),
                                                  ),
                                                  child: const Text(
                                                    "Atteindre",
                                                    style: TextStyle(fontSize: 12),
                                                  ),
                                                ),
                                                const SizedBox(width: 8),
                                                ElevatedButton(
                                                  onPressed: () => _handleOkPressed(alert),
                                                  style: ElevatedButton.styleFrom(
                                                    backgroundColor: levelColor,
                                                    padding: const EdgeInsets.symmetric(horizontal: 16),
                                                  ),
                                                  child: const Text(
                                                    "OK",
                                                    style: TextStyle(fontSize: 12, color: Colors.white),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),

            if (showHiddenMessage)
              FadeTransition(
                opacity: _fadeAnimation,
                child: ScaleTransition(
                  scale: _scaleAnimation,
                  child: Center(
                    child: Container(
                      padding: const EdgeInsets.all(24),
                      margin: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: primaryColor.withOpacity(0.95),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: primaryColor.withOpacity(0.3),
                            blurRadius: 20,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              color: deepViolet,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.white.withOpacity(0.3),
                                width: 2,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: deepViolet.withOpacity(0.6),
                                  blurRadius: 12,
                                  spreadRadius: 2,
                                ),
                              ],
                            ),
                            child: ClipOval(
                              child: Image.asset(
                                'assets/images/logo.png',
                                fit: BoxFit.contain,
                                width: 40,
                                height: 40,
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            hiddenMessage,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              height: 1.4,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            "HushTech : le calme, c’est notre priorité ",
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 14,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

            if (!showHiddenMessage && studentAlerts.isEmpty)
              FadeTransition(
                opacity: _fadeAnimation,
                child: ScaleTransition(
                  scale: _scaleAnimation,
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            color: black,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: primaryColor.withOpacity(0.3),
                              width: 2,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: black.withOpacity(0.4),
                                blurRadius: 15,
                                spreadRadius: 2,
                              ),
                            ],
                          ),
                          child: ClipOval(
                            child: Image.asset(
                              'assets/images/logo.png',
                              fit: BoxFit.contain,
                              width: 50,
                              height: 50,
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          "Chut… 🌙",
                          style: TextStyle(
                            color: primaryColor,
                            fontSize: 24,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 40),
                          child: Text(
                            "HushTech vous aide à garder la tranquillité",
                            style: TextStyle(
                              color: textLight,
                              fontSize: 16,
                              height: 1.4,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}