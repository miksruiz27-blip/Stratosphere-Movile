import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Índice del personaje seleccionado en el carrusel del ticket.
/// 0 = Astronauta · 1 = Alien · 2 = Ingeniero · 3 = Piloto · 4 = Comandante
final selectedCharacterProvider = StateProvider<int>((ref) => 0);
