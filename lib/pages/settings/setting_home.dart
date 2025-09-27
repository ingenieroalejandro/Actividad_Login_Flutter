import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../theme/theme_app.dart';

class SettingHome extends StatefulWidget {
  const SettingHome({super.key});

  @override
  State<SettingHome> createState() => _SettingHomeState();
}

class _SettingHomeState extends State<SettingHome> {

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleMedium!.copyWith(
              fontWeight: FontWeight.bold,
            ),
      ),
    );
  }

  Widget _buildSettingTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Icon(icon),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: ListView(
          children: [
            const SizedBox(height: 50),
            Text(
              'Configuraciones',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 20),

            // ---- Sección Cuenta ----
            _buildSectionTitle("Cuenta"),
            _buildSettingTile(
              icon: Icons.email,
              title: "Actualizar Correo",
              subtitle: "Modifica tu dirección de correo electrónico",
              onTap: () {
                // Acción para actualizar correo
              },
            ),
            _buildSettingTile(
              icon: Icons.lock,
              title: "Cambiar Contraseña",
              subtitle: "Establece una nueva contraseña segura",
              onTap: () {
                // Acción para cambiar contraseña
              },
            ),

            // ---- Sección Apariencia ----
            _buildSectionTitle("Apariencia"),
            _buildSettingTile(
              icon: Icons.palette,
              title: "Tema de la App",
              subtitle: "Personaliza colores y aspecto",
              onTap: () {
                // Acción para cambiar tema
              },
            ),
            _buildSettingTile(
              icon: Icons.language,
              title: "Idioma",
              subtitle: "Selecciona el idioma de la aplicación",
              onTap: () {
                // Acción para cambiar idioma
              },
            ),

            const SizedBox(height: 20),

            // ---- Manteniendo lo que ya tenías ----
            SwitchListTile(
              title: const Text('Modo Oscuro'),
              value: Provider.of<AppTheme>(context).isDarkMode,
              onChanged: (value) {
                Provider.of<AppTheme>(context, listen: false).toggleTheme();
              },
            ),
            ListTile(
              leading: const Icon(Icons.notifications),
              title: const Text('Notificaciones'),
              onTap: () {
                // Lógica para notificaciones
              },
            ),
            ListTile(
              leading: const Icon(Icons.info),
              title: const Text('Acerca de'),
              onTap: () {
                // Lógica para mostrar info
              },
            ),
          ],
        ),
      ),
    );
  }
}

