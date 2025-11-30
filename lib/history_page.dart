import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class HistoryPage extends StatelessWidget {
  // Palette de couleurs pour fond noir
  static const Color blackBackground = Color(0xFF000000);
  static const Color darkGrey = Color(0xFF1A1A1A);
  static const Color mediumGrey = Color(0xFF2D2D2D);
  static const Color white = Color(0xFFFFFFFF);
  static const Color lightGrey = Color(0xFFB3B3B3);
  static const Color softViolet = Color(0xFFBB86FC);
  static const Color mediumViolet = Color(0xFF9C27B0);
  static const Color deepLavender = Color(0xFF7B1FA2);

  // Historique statique
  final List<AlertItem> staticAlerts = [
    AlertItem(
      title: "Chambre G2-1",
      message: "Niveau sonore élevé détecté pendant 3 minutes",
      level: "Niveau 1",
      timestamp: DateTime.now().subtract(const Duration(hours: 2)),
    ),
    AlertItem(
      title: "Chambre G2-1",
      message: "Niveau sonore élevé dans le secteur 2",
      level: "Niveau 1",
      timestamp: DateTime.now().subtract(const Duration(hours: 1, minutes: 30)),
    ),
    AlertItem(
      title: "Chambre G2-1",
      message: "Niveau sonore prolongé détecté, action recommandée",
      level: "Niveau 1",
      timestamp: DateTime.now().subtract(const Duration(minutes: 45)),
    ),
  ];

  HistoryPage({super.key});

  // Méthode pour obtenir la couleur en fonction du niveau
  Color _getLevelColor(String level) {
    switch (level) {
      case "Niveau 1":
        return softViolet;
      case "Niveau 2":
        return mediumViolet;
      case "Niveau 3":
        return deepLavender;
      default:
        return softViolet;
    }
  }

  // Méthode pour obtenir la couleur de fond en fonction du niveau
  Color _getBackgroundColor(String level) {
    switch (level) {
      case "Niveau 1":
        return darkGrey;
      case "Niveau 2":
        return mediumGrey;
      case "Niveau 3":
        return const Color(0xFF3D1F5C);
      default:
        return darkGrey;
    }
  }

  // Méthode pour obtenir la couleur de texte
  Color _getTextColor(String level) {
    switch (level) {
      case "Niveau 1":
        return softViolet;
      case "Niveau 2":
        return mediumViolet;
      case "Niveau 3":
        return deepLavender;
      default:
        return softViolet;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: blackBackground,
      appBar: AppBar(
        title: const Text(
          "Historique des alertes",
          style: TextStyle(
            color: white,
            fontWeight: FontWeight.w600,
            fontSize: 20,
            letterSpacing: 0.5,
          ),
        ),
        backgroundColor: darkGrey,
        elevation: 0,
        iconTheme: const IconThemeData(color: white),
        shadowColor: Colors.black,
      ),
      body: Container(
        color: blackBackground,
        child: ListView.builder(
          itemCount: staticAlerts.length,
          itemBuilder: (context, index) {
            final alert = staticAlerts[index];
            final levelColor = _getLevelColor(alert.level);
            final backgroundColor = _getBackgroundColor(alert.level);
            final textColor = _getTextColor(alert.level);

            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Card(
                color: backgroundColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(
                    color: levelColor.withOpacity(0.3),
                    width: 1,
                  ),
                ),
                elevation: 2,
                shadowColor: Colors.black,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Indicateur violet latéral
                      Container(
                        width: 5,
                        height: 60,
                        decoration: BoxDecoration(
                          color: levelColor,
                          borderRadius: BorderRadius.circular(2),
                          boxShadow: [
                            BoxShadow(
                              color: levelColor.withOpacity(0.5),
                              blurRadius: 8,
                              spreadRadius: 1,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 16),

                      // Contenu
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Titre
                            Text(
                              alert.title,
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                color: white,
                                fontSize: 18,
                                letterSpacing: 0.3,
                              ),
                            ),

                            const SizedBox(height: 8),

                            // Message
                            Text(
                              alert.message,
                              style: const TextStyle(
                                color: lightGrey,
                                fontSize: 15,
                                height: 1.4,
                                letterSpacing: 0.2,
                              ),
                            ),

                            const SizedBox(height: 16),

                            // Informations secondaires
                            Row(
                              children: [
                                // Date
                                Row(
                                  children: [
                                    Icon(
                                      Icons.schedule,
                                      color: levelColor,
                                      size: 16,
                                    ),
                                    const SizedBox(width: 6),
                                    Text(
                                      DateFormat('dd/MM/yyyy • HH:mm').format(alert.timestamp),
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: lightGrey,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),

                                const Spacer(),

                                // Badge du niveau
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 6,
                                  ),
                                  decoration: BoxDecoration(
                                    color: levelColor.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(
                                      color: levelColor.withOpacity(0.5),
                                      width: 1,
                                    ),
                                  ),
                                  child: Text(
                                    alert.level,
                                    style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      color: levelColor,
                                      fontSize: 14,
                                      letterSpacing: 0.3,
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
              ),
            );
          },
        ),
      ),
    );
  }
}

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