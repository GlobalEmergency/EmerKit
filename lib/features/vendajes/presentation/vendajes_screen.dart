import 'package:material_ui/material_ui.dart';
import 'package:emerkit/shared/presentation/widgets/screen_info_helper.dart';

class _Vendaje {
  final String name;
  final String indication;
  final String technique;
  final String? imagePath;
  const _Vendaje(this.name, this.indication, this.technique, {this.imagePath});
}

const _vendajes = [
  _Vendaje('Circular', 'Fijar apósitos, extremos de vendajes',
      'Vueltas superpuestas sobre sí mismas. Cada vuelta cubre la anterior.'),
  _Vendaje('Espiral', 'Extremidades (zonas uniformes)',
      'Vueltas ascendentes en espiral. Cada vuelta cubre 2/3 de la anterior.',
      imagePath: 'assets/images/vendaje_espiral.png'),
  _Vendaje('Espiral con inverso', 'Extremidades (zonas cónicas como antebrazo)',
      'Como espiral pero con pliegue en cada vuelta para adaptarse a la conicidad.',
      imagePath: 'assets/images/vendaje_espiral_con_inverso.png'),
  _Vendaje('En ocho (espiga)', 'Articulaciones: codo, rodilla',
      'Vueltas en forma de 8 alrededor de la articulación. Permite flexión parcial.',
      imagePath: 'assets/images/vendaje_codo_rodilla.png'),
  _Vendaje('Recurrente', 'Muñones, dedos, cabeza',
      'Vueltas de adelante atrás sobre el extremo, fijadas con circulares.',
      imagePath: 'assets/images/vendaje_recurrente.png'),
  _Vendaje('Velpeau', 'Inmovilización de hombro y brazo',
      'Inmoviliza hombro con brazo pegado al cuerpo. Codo flexionado 90°.',
      imagePath: 'assets/images/vendaje_velpeau.png'),
  _Vendaje('Mano', 'Heridas en mano',
      'Recurrente sobre dedos + espiral sobre mano + fijación en muñeca en ocho.',
      imagePath: 'assets/images/vendaje_mano.png'),
  _Vendaje('Dedos', 'Heridas en dedos',
      'Recurrente sobre punta del dedo + espiral descendente + fijación en muñeca.',
      imagePath: 'assets/images/vendaje_dedos.png'),
  _Vendaje('Muñeca', 'Esguince, heridas en muñeca',
      'Circulares en muñeca + ocho pasando por mano + circulares finales.',
      imagePath: 'assets/images/vendaje_muneca.png'),
  _Vendaje('Tobillo', 'Esguince de tobillo',
      'Estribo + circular + ocho alrededor del tobillo. Dejar talón libre.',
      imagePath: 'assets/images/vendaje_tobillo.png'),
  _Vendaje('Pie', 'Heridas en pie',
      'Recurrente sobre dedos + espiral sobre pie + fijación en tobillo en ocho.',
      imagePath: 'assets/images/vendaje_pie.png'),
  _Vendaje('Tórax', 'Heridas en tórax',
      'Circulares alrededor del tórax. Aplicar en espiración.',
      imagePath: 'assets/images/vendaje_torax.png'),
  _Vendaje('Abdomen', 'Heridas abdominales, evisceración',
      'Circulares ascendentes desde pelvis. No comprimir contenido eviscerado.',
      imagePath: 'assets/images/vendaje_abdomen.png'),
  _Vendaje('Axila/Hombro', 'Heridas en hombro',
      'Espiga pasando por axila del lado sano + sobre hombro afectado.',
      imagePath: 'assets/images/vendaje_axila_hombro.png'),
  _Vendaje('Muslo/Cadera', 'Heridas en muslo o cadera',
      'Espiral ascendente desde rodilla + espiga en cadera.',
      imagePath: 'assets/images/vendaje_muslo_cadera.png'),
];

class VendajesScreen extends StatelessWidget {
  const VendajesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Vendajes'),
        actions: [
          buildInfoAction(context, 'Vendajes', [
            buildInfoCard(
              'Principios del vendaje',
              'El vendaje es una técnica que consiste en envolver una parte del cuerpo con material adecuado para sujetar apósitos, inmovilizar, comprimir o proteger. Los principios fundamentales incluyen: vendar de distal a proximal, mantener tensión uniforme, no cubrir los dedos (para valorar perfusión) y evitar arrugas que provoquen lesiones por presión.',
            ),
            buildInfoCard(
              'Materiales',
              '- Venda de gasa: fijación de apósitos, vendajes no compresivos.\n'
                  '- Venda elástica (crepé): vendajes de contención y ligera compresión.\n'
                  '- Venda cohesiva: se adhiere a sí misma, ideal para articulaciones.\n'
                  '- Venda tubular: protección y fijación en extremidades.\n'
                  '- Venda de yeso/fibra de vidrio: inmovilización rígida (uso hospitalario).',
            ),
            buildInfoCard(
              'Vendaje compresivo',
              'El vendaje compresivo se utiliza para el control de hemorragias. Se aplica con presión firme y constante sobre el punto de sangrado. Debe revisarse frecuentemente para asegurar que no compromete la circulación distal (pulsos, sensibilidad, color y temperatura).',
            ),
            buildReferencesCard([
              'Cruz Roja Española. Manual de Primeros Auxilios.',
              'PHTLS: Prehospital Trauma Life Support. 9th Ed.',
            ]),
          ]),
        ],
      ),
      body: SafeArea(
        top: false,
        child: ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: _vendajes.length,
          itemBuilder: (context, index) {
            final v = _vendajes[index];
            return Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ExpansionTile(
                leading: const Icon(Icons.healing, color: Colors.orange),
                title: Text(v.name,
                    style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text(v.indication,
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall!
                        .copyWith(color: Colors.grey)),
                children: [
                  if (v.imagePath != null)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.asset(
                          v.imagePath!,
                          height: 200,
                          width: double.infinity,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    child: Text(v.technique,
                        style: Theme.of(context).textTheme.bodyLarge),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
