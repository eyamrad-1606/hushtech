import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'student_page.dart';

class StaffPage extends StatelessWidget {
  final List<AlertItem> staffAlerts;

  const StaffPage({super.key, required this.staffAlerts});

  // Palette de couleurs pour les alertes staff
  static const Color primaryRed = Color(0xFFD32F2F);
  static const Color darkRed = Color(0xFFB71C1C);
  static const Color lightRed = Color(0xFFFFEBEE);
  static const Color backgroundGrey = Color(0xFFFAFAFA);
  static const Color textDark = Color(0xFF424242);
  static const Color textLight = Color(0xFF757575);
  static const Color white = Color(0xFFFFFFFF);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundGrey,
      appBar: AppBar(
        title: const Text(
          "Alertes Staff",
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 20,
            color: white,
          ),
        ),
        backgroundColor: primaryRed,
        elevation: 0,
        iconTheme: const IconThemeData(color: white),
        actions: [
          if (staffAlerts.isNotEmpty)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              margin: const EdgeInsets.only(right: 16),
              decoration: BoxDecoration(
                color: white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                "${staffAlerts.length}",
                style: const TextStyle(
                  color: white,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
            ),
        ],
      ),
      body: staffAlerts.isEmpty
          ? const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.check_circle_outline,
              size: 64,
              color: Colors.green,
            ),
            SizedBox(height: 16),
            Text(
              "Aucune alerte en cours",
              style: TextStyle(
                fontSize: 18,
                color: textLight,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 8),
            Text(
              "Tout est calme pour le moment",
              style: TextStyle(
                fontSize: 14,
                color: textLight,
              ),
            ),
          ],
        ),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: staffAlerts.length,
        itemBuilder: (context, index) {
          final alert = staffAlerts[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 16),
            child: Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      lightRed,
                      white,
                    ],
                  ),
                  border: Border.all(
                    color: primaryRed.withOpacity(0.1),
                    width: 1,
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Indicateur d'urgence
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: primaryRed.withOpacity(0.1),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: primaryRed.withOpacity(0.3),
                            width: 2,
                          ),
                        ),
                        child: Icon(
                          Icons.warning_amber_rounded,
                          color: primaryRed,
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 16),

                      // Contenu de l'alerte
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // En-tête avec titre et niveau
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Text(
                                    alert.title,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w700,
                                      color: textDark,
                                      fontSize: 18,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 6,
                                  ),
                                  decoration: BoxDecoration(
                                    color: primaryRed.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(
                                      color: primaryRed,
                                      width: 1,
                                    ),
                                  ),
                                  child: Text(
                                    alert.level.toUpperCase(),
                                    style: const TextStyle(
                                      color: darkRed,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 0.5,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 12),

                            // Message
                            Text(
                              alert.message,
                           style: const TextStyle(
                                color: textDark,
                                fontSize: 15,
                                height: 1.4,
                              ),
                            ),

                            const SizedBox(height: 16),

                            // Métadonnées
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: white,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: Colors.grey.withOpacity(0.2),
                                ),
                              ),
                              child: Row(
                                children: [
                                  // Horodatage
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.access_time,
                                        color: textLight.withOpacity(0.7),
                                        size: 16,
                                      ),
                                      const SizedBox(width: 6),
                                      Text(
                                        DateFormat('dd/MM/yyyy • HH:mm').format(alert.timestamp),
                                        style: TextStyle(
                                          color: textLight,
                                          fontSize: 13,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),

                                  const Spacer(),

                                  // Actions
                                  Row(
                                    children: [
                                      // Bouton d'action rapide
                                      OutlinedButton.icon(
                                        onPressed: () {
                                          _showActionDialog(context, alert);
                                        },
                                        style: OutlinedButton.styleFrom(
                                          foregroundColor: primaryRed,
                                          side: const BorderSide(color: primaryRed),
                                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                        ),
                                        icon: const Icon(Icons.build, size: 16),
                                        label: const Text(
                                          "Action",
                                          style: TextStyle(fontSize: 12),
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      // Bouton de résolution
                                      ElevatedButton.icon(
                                        onPressed: () {
                                          _showResolutionDialog(context, alert);
                                        },
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: primaryRed,
                                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                        ),
                                        icon: const Icon(Icons.check, size: 16),
                                        label: const Text(
                                          "Résoudre",
                                          style: TextStyle(fontSize: 12, color: white),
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
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  void _showActionDialog(BuildContext context, AlertItem alert) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Actions disponibles"),
        content: Text("Choisissez une action pour : ${alert.title}"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Annuler"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text("Action enregistrée pour ${alert.title}"),
                  backgroundColor: primaryRed,
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            child: const Text("Confirmer"),
          ),
        ],
      ),
    );
  }

  void _showResolutionDialog(BuildContext context, AlertItem alert) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Résoudre l'alerte"),
        content: Text("Marquer l'alerte ${alert.title} comme résolue ?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Annuler"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text("Alerte ${alert.title} résolue"),
                  backgroundColor: Colors.green,
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            child: const Text("Résoudre"),
          ),
        ],
      ),
    );
  }
}