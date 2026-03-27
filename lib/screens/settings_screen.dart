import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/theme_provider.dart';

/// Ayarlar Ekranı — Tema değiştirme, uygulama hakkında
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Ayarlar'),
      ),
      body: Consumer<ThemeProvider>(
        builder: (ctx, themeProvider, child) {
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              // Tema değiştirme
              Card(
                child: ListTile(
                  leading: Icon(
                    themeProvider.isDarkMode
                        ? Icons.dark_mode
                        : Icons.light_mode,
                    color: const Color(0xFF00BFA5),
                    size: 28,
                  ),
                  title: const Text(
                    'Koyu Tema',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    themeProvider.isDarkMode ? 'Koyu tema aktif' : 'Açık tema aktif',
                  ),
                  trailing: Switch(
                    value: themeProvider.isDarkMode,
                    onChanged: (_) => themeProvider.toggleTheme(),
                    activeTrackColor: const Color(0xFF00BFA5),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              // Uygulama hakkında
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: const Color(0xFF00BFA5).withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(
                              Icons.shopping_bag,
                              color: Color(0xFF00BFA5),
                              size: 32,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'TeknoShop',
                                style: theme.textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                'Versiyon 1.0.0',
                                style: TextStyle(color: Colors.grey[600]),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      const Divider(),
                      const SizedBox(height: 12),
                      Text(
                        'State Management Lab Projesi',
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Bu uygulama, Flutter Provider ile state management kavramlarını '
                        'öğretmek amacıyla geliştirilmiş bir e-ticaret uygulamasıdır.',
                        style: theme.textTheme.bodyMedium?.copyWith(height: 1.5),
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'Kapsanan Kavramlar:',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      _buildConceptChip('Local State (setState)'),
                      _buildConceptChip('Global State (Provider)'),
                      _buildConceptChip('Multi-Provider'),
                      _buildConceptChip('State Snapshot (Immutable)'),
                      _buildConceptChip('Side Effect\'ler'),
                      _buildConceptChip('State Debugging'),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildConceptChip(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          const Icon(Icons.check_circle, color: Color(0xFF00BFA5), size: 18),
          const SizedBox(width: 8),
          Text(label, style: const TextStyle(fontSize: 14)),
        ],
      ),
    );
  }
}
