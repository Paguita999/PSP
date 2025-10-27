import 'package:comarques_gui/repo_singleton.dart';
import 'package:comarques_gui/domain/entities/comarca.dart';
import 'package:flutter/material.dart';

class InfoComarcaGeneral extends StatelessWidget {
  final String nomComarca;

  InfoComarcaGeneral({super.key, required this.nomComarca});

  late final Future<Comarca?> _comarcaFuture = RepoSingleton().repo.infoComarca(nomComarca);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Informació Comarca')),
      body: FutureBuilder<Comarca?>(
        future: _comarcaFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text("S'ha produït un error: ${snapshot.error}"),
              ),
            );
          }

          final comarca = snapshot.data;
          if (comarca == null) {
            return const Center(child: Text('No s\'ha trobat la comarca'));
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (comarca.img != null)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      comarca.img!,
                      width: double.infinity,
                      height: 200,
                      fit: BoxFit.cover,
                    ),
                  ),
                const SizedBox(height: 16),
                Text(
                  comarca.comarca,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 8),
                Text(
                  'Capital: ${comarca.capital}',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 16),
                Text(comarca.desc ?? ''),
                // Población
Text(
  'Població: ${comarca.poblacio.toString().replaceAll(".", "")}',
  style: Theme.of(context).textTheme.bodyLarge,
),
const SizedBox(height: 8),

// Latitud y longitud
Text(
  'Latitud: ${comarca.latitud}',
  style: Theme.of(context).textTheme.bodySmall,
),
Text(
  'Longitud: ${comarca.longitud}',
  style: Theme.of(context).textTheme.bodySmall,
),

              ],
            ),
          );
        },
      ),
    );
  }
}
