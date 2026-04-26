import 'package:flutter/material.dart';

class ProfilePage extends StatefulWidget {
  final String nama;
  final String alamat;
  final String pekerjaan;
  final VoidCallback onBack;

  const ProfilePage({
    super.key,
    required this.nama,
    required this.alamat,
    required this.pekerjaan,
    required this.onBack,
  });

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      child: Column(
        children: [
          // 🔥 HEADER + FOTO
          Stack(
            alignment: Alignment.center,
            children: [
              Container(
                height: 200,
                width: double.infinity,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: NetworkImage(
                      'https://images.unsplash.com/photo-1503023345310-bd7c1de61c7d',
                    ),
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              Positioned(
                bottom: -50,
                child: CircleAvatar(
                  radius: 60,
                  backgroundColor: theme.scaffoldBackgroundColor,
                  child: const CircleAvatar(
                    radius: 55,
                    backgroundImage: NetworkImage(
                      'https://images.unsplash.com/photo-1527980965255-d3b416303d12',
                    ),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 60),

          // NAMA
          Text(
            widget.nama.isEmpty ? "Nama belum diisi" : widget.nama,
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          // ALAMAT
          Text(
            widget.alamat.isEmpty ? "Alamat belum diisi" : widget.alamat,
            style: theme.textTheme.bodyMedium,
          ),

          const SizedBox(height: 10),

          // PEKERJAAN
          Text(
            widget.pekerjaan.isEmpty
                ? "Pekerjaan belum diisi"
                : widget.pekerjaan,
            style: theme.textTheme.bodySmall,
          ),

          const SizedBox(height: 25),

          // CARD INFO
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: const [
                    Expanded(
                      child: Column(
                        children: [
                          Text(
                            "Project",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text("16"),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Column(
                        children: [
                          Text(
                            "Followers",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text("2289"),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          const SizedBox(height: 30),

          // BUTTON
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 45),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: widget.onBack,
              icon: const Icon(Icons.arrow_back),
              label: const Text("Kembali"),
            ),
          ),

          const SizedBox(height: 30),
        ],
      ),
    );
  }
}