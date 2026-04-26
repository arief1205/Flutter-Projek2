import 'package:cherry_toast/cherry_toast.dart';
import 'package:flutter/material.dart';
import 'package:simple_alert_dialog/simple_alert_dialog.dart';

class BerandaPage extends StatefulWidget {
  final Function(String, String, String) onSubmit;

  const BerandaPage({
    super.key,
    required this.onSubmit,
  });

  @override
  State<BerandaPage> createState() => _BerandaPageState();
}

class _BerandaPageState extends State<BerandaPage> {
  final TextEditingController namaController = TextEditingController();
  final TextEditingController alamatController = TextEditingController();
  final TextEditingController pekerjaanController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView( 
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 40),

            // TITLE
            Text(
              "Input Data",
              style: Theme.of(context).textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 30),

            // INPUT NAMA
            TextField(
              controller: namaController,
              decoration: InputDecoration(
                labelText: "Nama",
                prefixIcon: const Icon(Icons.person),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 15),

            // INPUT ALAMAT
            TextField(
              controller: alamatController,
              decoration: InputDecoration(
                labelText: "Alamat",
                prefixIcon: const Icon(Icons.home),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 15),

            // INPUT PEKERJAAN
            TextField(
              controller: pekerjaanController,
              decoration: InputDecoration(
                labelText: "Pekerjaan",
                prefixIcon: const Icon(Icons.work),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 25),

            // BUTTON SUBMIT
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.all(14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () {
                SimpleAlertDialog.show(
                  context,
                  assetImagepath: AnimatedImage.confirm,
                  buttonsColor: Colors.green,
                  title: AlertTitleText("Apakah kamu yakin?"),
                  content: AlertContentText(
                    "Apakah kamu ingin mengirim data?",
                  ),
                  onConfirmButtonPressed: (ctx) {
                    CherryToast.success(
                      inheritThemeColors: true,
                      title: const Text("Data berhasil dikirim!"),
                    ).show(context);

                    widget.onSubmit(
                      namaController.text,
                      alamatController.text,
                      pekerjaanController.text,
                    );

                    Navigator.pop(context);
                  },
                );
              },
              child: const Text("Submit"),
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}