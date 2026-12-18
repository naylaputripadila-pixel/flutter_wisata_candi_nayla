import 'package:material_ui/material_ui.dart';
import 'package:wisata_candi_nayla/data/candi_data.dart';
import 'package:wisata_candi_nayla/models/candi.dart';
import 'package:wisata_candi_nayla/widgets/item_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // TODO 1: Buat AppBar dengan judul Wisata Candi
      appBar: AppBar(
        title: const Text('Wisata Candi'),
      ),

      // TODO 2: Buat body dengan GridView.builder
      body: GridView.builder(
        gridDelegate:
        const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
        ),

        padding: const EdgeInsets.all(8),

        itemCount: candiList.length,

        itemBuilder: (context, index) {
          // Mengambil data candi berdasarkan index
          final Candi candi = candiList[index];

          // TODO 3: Mengembalikan ItemCard
          return ItemCard(
            candi: candi,
          );
        },
      ),
    );
  }
}