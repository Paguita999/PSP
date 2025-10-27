import 'package:comarques_gui/domain/entities/comarca_simple.dart';
import 'package:comarques_gui/repo_singleton.dart';
import 'package:comarques_gui/presentation/screens/infocomarca_general.dart';
import 'package:flutter/material.dart';

class ComarquesScreen extends StatelessWidget {
  final String provincia;

  ComarquesScreen({super.key, required this.provincia});

  late final Future<List<ComarcaSimple>> _comarquesFuture =
      RepoSingleton().repo.getComarques(provincia);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(provincia == "*" ? "Totes les comarques" : "Comarques de $provincia"),
      ),
      body: FutureBuilder<List<ComarcaSimple>>(
        future: _comarquesFuture,
        builder: (context, asyncSnapshot) {
          if (asyncSnapshot.connectionState == ConnectionState.waiting) {
            // Barra de progrés circular mentre s'està carregant
            return const Center(child: CircularProgressIndicator());
          }

          // Si l'snapshot conté algun error
          if (asyncSnapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  "S'ha produït un error: ${asyncSnapshot.error}",
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }

          // Si arribem aci, veiem si l'snapshot conté dades
          final llista = asyncSnapshot.data ?? const <ComarcaSimple>[];

          // Si no conté dades ho indiquem
          if (llista.isEmpty) {
            return const Center(child: Text("No s'han trobat comarques"));
          }

          // TO-DO:
          // Si conté dades, generem la llista de targetes
          // Segurament haureu de generar un widget personalitzat per a les targetes
          return Padding(
            padding: const EdgeInsets.all(16),
            child: ListView.builder(
              itemCount: llista.length,
              itemBuilder: (context, index) {
                final comarca = llista[index];
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => InfoComarcaGeneral(nomComarca: comarca.comarca),
                      ),
                    );
                  },
                  child: Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Container(
                      height: 150,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Theme.of(context).disabledColor,
                        image: DecorationImage(
                          image: NetworkImage(comarca.img ?? ''),
                          fit: BoxFit.cover,
                        ),
                      ),
                      child: Align(
                        alignment: Alignment.bottomLeft,
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            comarca.comarca,
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              shadows: [
                                Shadow(
                                  blurRadius: 6.0,
                                  color: Colors.black45,
                                  offset: Offset(2.0, 2.0),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          );
        },
      ), ////
    );
  }
}
