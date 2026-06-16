import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'dark_logic.dart';
import 'gridStyle_logic.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  @override
  Widget build(BuildContext context) {
    const pic =
        "https://drawinghowtos.com/wp-content/uploads/2025/04/The-smiling-Tom-colored.jpg";

    bool dark = context.watch<DarkLogic>().dark;
    bool isGridStyle = context.watch<GridStyleLogic>().isGridStyle;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Settings"),
      ),
      body: ListView(
        padding: const EdgeInsets.all(8),
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: CircleAvatar(
              radius: 80,
              backgroundImage: const NetworkImage(pic),
              backgroundColor: Theme.of(context).colorScheme.surfaceContainer,
            ),
          ),
          const Divider(),
          Card(
            elevation: 0,
            child: ListTile(
              leading: const Icon(Icons.lightbulb),
              title: Text("Switched to ${dark ? "Dark" : "Light"} Mode"),
              trailing: Icon(dark ? Icons.dark_mode : Icons.light_mode),
              onTap: () {
                context.read<DarkLogic>().toggleDark();
              },
            ),
          ),
          Card(
            elevation: 0,
            child: ListTile(
              leading: const Icon(Icons.style),
              title: Text(
                "Switched to ${isGridStyle ? "Grid" : "List"} Style",
              ),
              trailing: Icon(isGridStyle ? Icons.grid_view : Icons.list),
              onTap: () {
                context.read<GridStyleLogic>().toggleGridStyle();
              },
            ),
          ),
        ],
      ),
    );
  }
}