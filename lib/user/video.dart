import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

// ignore: camel_case_types
class videotrangchu extends StatefulWidget {
  const videotrangchu({super.key});

  @override
  State<videotrangchu> createState() => videotrangchuState();
}

// ignore: camel_case_types
class videotrangchuState extends State<videotrangchu> {
  late VideoPlayerController controller;

  @override
  void initState() {
    super.initState();
    controller = VideoPlayerController.asset('assets/home.mp4')
      ..initialize().then((_) {
        controller
          ..setLooping(true)
          ..setVolume(0)
          ..play();
        setState(() {});
      });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 600,
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (controller.value.isInitialized)
            FittedBox(
              fit: BoxFit.cover,
              child: SizedBox(
                width: controller.value.size.width,
                height: controller.value.size.height,
                child: VideoPlayer(controller),
              ),
            ),
          // ignore: deprecated_member_use
          Container(color: Colors.black.withOpacity(0.5)),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 120),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Fate - Stay night",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 42,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  "Fate/stay night kể về Shirou Emiya bị cuốn vào cuộc chiến sinh tử\n giành Chén Thánh cùng các Servant huyền thoại."
                    "Câu chuyện pha trộn ma thuật,\n hành động, và những quyết định thay đổi số phận."
                    "Mỗi tuyến truyện hé\n lộ bí mật, tình cảm, và lý tưởng riêng của từng nhân vật.",
                  style: TextStyle(color: Colors.white70, fontSize: 18),
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    ElevatedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.play_arrow, color: Colors.white),
                      label: const Text("Phát ngay"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                      ),
                    ),
                    const SizedBox(width: 12),
                    OutlinedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.bookmark_border, color: Colors.white),
                      label: const Text("Lưu", style: TextStyle(color: Colors.white)),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Colors.white70, width: 1.2),
                        padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 12),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
