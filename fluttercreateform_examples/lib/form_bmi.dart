import 'package:flutter/material.dart';

class BMIForm extends StatefulWidget {
  const BMIForm({super.key});

  @override
  State<BMIForm> createState() => _BMIFormState();
}

class _BMIFormState extends State<BMIForm> {
  final _formKey = GlobalKey<FormState>();
  final _heightCtrl = TextEditingController();
  final _weightCtrl = TextEditingController();

  double? bmi;
  String? status;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEFF7F4),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A8F75),
        title: const Text(
          "Tính chỉ số BMI",
          style: TextStyle(fontSize: 20),
        ),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [

              // NHẬP CHIỀU CAO
              TextFormField(
                controller: _heightCtrl,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Chiều cao (m)",
                  prefixIcon: const Icon(Icons.height),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                validator: (v) => v!.isEmpty ? "Vui lòng nhập chiều cao" : null,
              ),

              const SizedBox(height: 15),

              // NHẬP CÂN NẶNG
              TextFormField(
                controller: _weightCtrl,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Cân nặng (kg)",
                  prefixIcon: const Icon(Icons.monitor_weight),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                validator: (v) => v!.isEmpty ? "Vui lòng nhập cân nặng" : null,
              ),

              const SizedBox(height: 25),

              // BUTTON
              SizedBox(
                width: 160,
                height: 40,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0A8F75),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  icon: const Icon(Icons.calculate),
                  label: const Text("Tính BMI",
                      style: TextStyle(fontSize: 15)),
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      double h = double.parse(_heightCtrl.text);
                      double w = double.parse(_weightCtrl.text);
                      double resultBmi = w / (h * h);

                      String st = "";
                      if (resultBmi < 18.5) st = "Gầy";
                      else if (resultBmi < 25) st = "Bình thường";
                      else if (resultBmi < 30) st = "Thừa cân";
                      else st = "Béo phì";

                      setState(() {
                        bmi = resultBmi;
                        status = st;
                      });
                    }
                  },
                ),
              ),

              const SizedBox(height: 30),

              // HIỂN THỊ KẾT QUẢ
              if (bmi != null)
                Column(
                  children: [
                    Text(
                      "Chỉ số BMI: ${bmi!.toStringAsFixed(2)}",
                      style: const TextStyle(
                          fontSize: 22,
                          color: Colors.red,
                          fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "Phân loại: $status",
                      style: const TextStyle(
                          fontSize: 18,
                          color: Colors.redAccent),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}
