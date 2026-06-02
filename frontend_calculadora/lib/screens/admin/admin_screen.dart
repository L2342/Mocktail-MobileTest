import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class AdminScreen extends StatefulWidget {
  const AdminScreen({super.key});

  @override
  State<AdminScreen> createState() => _AdminScreenState();
}

class _AdminScreenState extends State<AdminScreen> {
  // 🔧 Cambia esta URL por la del backend de Samuel
  static const String _baseUrl = 'https://TU_BACKEND_SAMUEL.com';

  Map<String, dynamic>? _estadisticas;
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _cargarEstadisticas();
  }

  Future<void> _cargarEstadisticas() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final res = await http
          .get(Uri.parse('$_baseUrl/api/admin/estadisticas'))
          .timeout(const Duration(seconds: 10));

      if (res.statusCode == 200) {
        setState(() {
          _estadisticas = jsonDecode(res.body);
          _loading = false;
        });
      } else {
        setState(() {
          _error = 'Error del servidor (${res.statusCode})';
          _loading = false;
        });
      }
    } catch (e) {
      setState(() {
        _error = 'No se pudo conectar al servidor';
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Panel Administrador'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _cargarEstadisticas,
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 48, color: Colors.red),
                  const SizedBox(height: 12),
                  Text(_error!),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: _cargarEstadisticas,
                    child: const Text('Reintentar'),
                  ),
                ],
              ),
            )
          : _buildContenido(),
    );
  }

  Widget _buildContenido() {
    final stats = _estadisticas!;

    // Métricas que esperas del backend de Samuel
    // Ajusta las keys según lo que él retorne
    final totalUsuarios = stats['total_usuarios'] ?? 0;
    final totalReportes = stats['total_reportes'] ?? 0;
    final reportesPerdidos = stats['reportes_perdidos'] ?? 0;
    final reportesEncontrados = stats['reportes_encontrados'] ?? 0;
    final usuarios = stats['usuarios'] as List<dynamic>? ?? [];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Métricas
          const Text(
            'Métricas generales',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.6,
            children: [
              _metricCard('Total usuarios', '$totalUsuarios', Colors.indigo),
              _metricCard('Total reportes', '$totalReportes', Colors.blue),
              _metricCard('Perdidos', '$reportesPerdidos', Colors.red),
              _metricCard('Encontrados', '$reportesEncontrados', Colors.green),
            ],
          ),
          const SizedBox(height: 24),

          // ── Lista de usuarios
          const Text(
            'Usuarios registrados',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          if (usuarios.isEmpty)
            const Text('No hay usuarios disponibles')
          else
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: usuarios.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final u = usuarios[index] as Map<String, dynamic>;
                return ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: Colors.indigo,
                    child: Icon(Icons.person, color: Colors.white, size: 18),
                  ),
                  title: Text(u['nombre'] ?? u['name'] ?? 'Sin nombre'),
                  subtitle: Text(u['email'] ?? ''),
                  trailing: Text(
                    '${u['reportes'] ?? 0} reportes',
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                );
              },
            ),
        ],
      ),
    );
  }

  Widget _metricCard(String label, String value, Color color) {
    return Container(
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: color.withOpacity(0.8),
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
