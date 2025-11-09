import 'package:flutter/material.dart';

class FooterText extends StatelessWidget {
  final String text;
  const FooterText({required this.text, super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        text,
        style: const TextStyle(color: Colors.grey, fontSize: 13),
      ),
    );
  }
}

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: Colors.black,
      padding: const EdgeInsets.symmetric(vertical: 50, horizontal: 80),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(Icons.facebook, color: Colors.grey, size: 28),
              SizedBox(width: 20),
              Icon(Icons.camera_alt, color: Colors.grey, size: 28),
              SizedBox(width: 20),
              Icon(Icons.alternate_email, color: Colors.grey, size: 28),
              SizedBox(width: 20),
              Icon(Icons.ondemand_video, color: Colors.grey, size: 28),
            ],
          ),
          const SizedBox(height: 40),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              _FooterColumn([
                "Mô tả âm thanh",
                "Quan hệ với nhà đầu tư",
                "Thông báo pháp lý",
              ]),
              _FooterColumn([
                "Trung tâm trợ giúp",
                "Việc làm",
                "Tùy chọn cookie",
              ]),
              _FooterColumn([
                "Thẻ quà tặng",
                "Điều khoản sử dụng",
                "Thông tin doanh nghiệp",
              ]),
              _FooterColumn([
                "Trung tâm đa phương tiện",
                "Quyền riêng tư",
                "Liên hệ với chúng tôi",
              ]),
            ],
          ),
          const SizedBox(height: 40),
          const Text(
            '© 1997-2025 Netflix, Inc.',
            style: TextStyle(color: Colors.grey, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class _FooterColumn extends StatelessWidget {
  final List<String> items;
  const _FooterColumn(this.items);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: items.map((e) => FooterText(text: e)).toList(),
    );
  }
}
