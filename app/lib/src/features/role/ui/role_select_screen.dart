import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class RoleSelectScreen extends StatefulWidget {
  const RoleSelectScreen({super.key});
  @override
  State<RoleSelectScreen> createState() => _RoleSelectScreenState();
}

class _RoleSelectScreenState extends State<RoleSelectScreen> {
  String role = 'both';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Choose Mode')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          RadioListTile(value: 'rider', groupValue: role, onChanged: (v) => setState(() => role = '$v'), title: const Text('Ride')),
          RadioListTile(value: 'driver', groupValue: role, onChanged: (v) => setState(() => role = '$v'), title: const Text('Drive')),
          RadioListTile(value: 'both', groupValue: role, onChanged: (v) => setState(() => role = '$v'), title: const Text('Both')),
          const Spacer(),
          FilledButton(onPressed: () => context.go('/app'), child: const Text('Continue'))
        ]),
      ),
    );
  }
}
