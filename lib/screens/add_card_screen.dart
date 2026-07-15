import 'package:flutter/material.dart';
import '../database/database_service.dart';

class AddCardScreen extends StatefulWidget {
  const AddCardScreen({super.key});

  @override
  State<AddCardScreen> createState() => _AddCardScreenState();
}

class _AddCardScreenState extends State<AddCardScreen> {
  final cardNameController = TextEditingController();
  final seriesController = TextEditingController();
  final rarityController = TextEditingController();
  final quantityController = TextEditingController();
  final purchasePriceController = TextEditingController();
  final memoController = TextEditingController();

  @override
  void dispose() {
    cardNameController.dispose();
    seriesController.dispose();
    rarityController.dispose();
    quantityController.dispose();
    purchasePriceController.dispose();
    memoController.dispose();
    super.dispose();
  }

  Future<void> _saveCard() async {
  try {
    print("保存ボタンが押されました");

    await DatabaseService.insertCard({
      "cardName": cardNameController.text,
      "series": seriesController.text,
      "rarity": rarityController.text,
      "quantity": int.tryParse(quantityController.text) ?? 0,
      "purchasePrice": int.tryParse(purchasePriceController.text) ?? 0,
      "memo": memoController.text,
    });

    print("データベース保存完了");

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("保存しました！")),
    );

    Navigator.pop(context);
  } catch (e, stackTrace) {
    print("エラー: $e");
    print(stackTrace);

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("エラー: $e")),
    );
  }
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("テスト123"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: cardNameController,
              decoration: const InputDecoration(
                labelText: "カード名",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: seriesController,
              decoration: const InputDecoration(
                labelText: "シリーズ",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: rarityController,
              decoration: const InputDecoration(
                labelText: "レアリティ",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: quantityController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "枚数",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: purchasePriceController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "購入価格",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: memoController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: "メモ",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
  print("ボタンが押されました");
},
                child: const Text("保存"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}