import 'package:flutter/material.dart';

class FeedbackForm extends StatefulWidget {
  const FeedbackForm({super.key});

  @override
  State<FeedbackForm> createState() => _FeedbackFormState();
}

class _FeedbackFormState extends State<FeedbackForm> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _feedbackCtrl = TextEditingController();

  int rating = 4;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfffdeee8), // Nền giống hình
      appBar: AppBar(
        backgroundColor: const Color(0xfff35b32),
        title: const Text(
          "Gửi phản hồi",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              /// ===== Họ tên =====
              TextFormField(
                controller: _nameCtrl,
                decoration: InputDecoration(
                  hintText: "Họ tên",
                  prefixIcon: const Icon(Icons.person_outline),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                validator: (v) => v!.isEmpty ? "Nhập họ tên" : null,
              ),

              const SizedBox(height: 15),

              /// ===== Đánh giá =====
              const Text("Đánh giá (1 - 5 sao)",
                  style: TextStyle(fontSize: 13, color: Colors.black54)),

              const SizedBox(height: 5),

              DropdownButtonFormField<int>(
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  prefixIcon: const Icon(Icons.star_border),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                value: rating,
                items: [1, 2, 3, 4, 5]
                    .map((e) => DropdownMenuItem(
                          value: e,
                          child: Text("$e sao"),
                        ))
                    .toList(),
                onChanged: (v) => setState(() => rating = v!),
              ),

              const SizedBox(height: 15),

              /// ===== Nội dung góp ý =====
              TextFormField(
                controller: _feedbackCtrl,
                maxLines: 5,
                decoration: InputDecoration(
                  hintText: "Nội dung góp ý",
                  prefixIcon: const Padding(
                    padding: EdgeInsets.only(bottom: 70, left: 10),
                    child: Icon(Icons.chat_bubble_outline),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  alignLabelWithHint: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                validator: (v) => v!.isEmpty ? "Nhập nội dung" : null,
              ),

              const SizedBox(height: 25),

              /// ===== Nút gửi =====
              Center(
                child: SizedBox(
                  width: 180,
                  height: 45,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xfff35b32),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Đã gửi phản hồi")),
                        );
                      }
                    },
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.send, size: 18, color: Colors.white),
                        SizedBox(width: 5),
                        Text("Gửi phản hồi",
                            style: TextStyle(color: Colors.white)),
                      ],
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
