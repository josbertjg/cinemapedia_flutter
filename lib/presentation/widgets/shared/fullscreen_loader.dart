import 'package:flutter/material.dart';

class FullScreenLoader extends StatelessWidget {
  const FullScreenLoader({super.key});

  @override
  Widget build(BuildContext context) {
    Stream<String> getLoadingMessages() {
      final loadingMessages = [
        "Cargando películas",
        "Comprando palomitas de maíz",
        "Cargando populares",
        "Llamando a mi novia",
        "Ya casi...",
        "Pues como que todavia no :')",
        "Eso está tardando más de lo esperado :("
      ];

      return Stream.periodic(const Duration(seconds: 2), (step) {
        return loadingMessages[step];
      }).take(loadingMessages.length);
    }

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text("Espere por favor..."),
          const SizedBox(height: 10),
          const CircularProgressIndicator(strokeWidth: 2),
          const SizedBox(height: 10),
          StreamBuilder(
              stream: getLoadingMessages(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) return const Text("Cargando...");
                return Text(snapshot.data!);
              })
        ],
      ),
    );
  }
}
