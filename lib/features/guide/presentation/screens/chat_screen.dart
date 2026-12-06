import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/app_helpers.dart';

class _Msg {
  final String text;
  final String time;
  final bool mine;
  const _Msg(this.text, this.time, this.mine);
}

/// Chat dengan Guide Lokal (dari Cholid).
class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final List<_Msg> _messages = [
    const _Msg(
        'Halo mas Jeki! Selamat malam, Jeep 42 standby di Cemoro Lawang ya.',
        '22:10',
        false),
    const _Msg(
        'Suhu malam ini cukup dingin 7°C, jangan lupa bawa jaket ya mas.',
        '22:10',
        false),
    const _Msg(
      'Siap Mas Rian! Kami sudah berangkat dari penginapan, jam 02:30 sampai di titik kumpul.',
      '22:28',
      true,
    ),
    const _Msg(
      'Mantap mas! Nanti cari Jeep Biru plat N 1982 WZ dekat pos gerbang utama ya.',
      '22:31',
      false,
    ),
  ];
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scroll = ScrollController();

  int _replyIndex = 0;
  static const List<String> _replies = [
    'Siap mas, saya tunggu di dekat gerbang ya.',
    'Jangan lupa bawa KTP dan tunjukkan QR pass ke petugas.',
    'Hati-hati di jalan ya mas, jalur menuju Cemoro Lawang gelap dan berkabut.',
    'Oke mas, sampai ketemu di titik kumpul!',
  ];

  String _nowTime() {
    final now = TimeOfDay.now();
    return '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}';
  }

  void _scrollDown() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scroll.hasClients) {
        _scroll.animateTo(
          _scroll.position.maxScrollExtent,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _send() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _messages.add(_Msg(text, _nowTime(), true));
    });
    _controller.clear();
    _scrollDown();

    Future<void>.delayed(const Duration(milliseconds: 1200), () {
      if (!mounted) return;
      final reply = _replies[_replyIndex % _replies.length];
      _replyIndex++;
      setState(() {
        _messages.add(_Msg(reply, _nowTime(), false));
      });
      _scrollDown();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final maxBubble = MediaQuery.of(context).size.width * 0.75;

    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F0),
      appBar: buildAppBar(
        context,
        '',
        titleWidget: const Row(
          children: [
            CircleAvatar(
              radius: 17,
              backgroundColor: AppColors.tealLight,
              child: Text(
                'MR',
                style: TextStyle(
                  fontSize: 11,
                  color: AppColors.teal,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Mas Rian',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
                ),
                Row(
                  children: [
                    Icon(Icons.circle, size: 7, color: Colors.green),
                    SizedBox(width: 4),
                    Text(
                      'Online • Jeep 42',
                      style:
                          TextStyle(fontSize: 10, color: AppColors.textMuted),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.phone, color: AppColors.teal, size: 20),
            onPressed: () => openUrl(context, Uri.parse('tel:+6281234567890')),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scroll,
              padding: const EdgeInsets.all(14),
              itemCount: _messages.length,
              itemBuilder: (context, i) {
                final m = _messages[i];
                return Align(
                  alignment:
                      m.mine ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    constraints: BoxConstraints(maxWidth: maxBubble),
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.fromLTRB(12, 8, 12, 6),
                    decoration: BoxDecoration(
                      color: m.mine ? AppColors.teal : Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: const Radius.circular(12),
                        topRight: const Radius.circular(12),
                        bottomLeft: Radius.circular(m.mine ? 12 : 2),
                        bottomRight: Radius.circular(m.mine ? 2 : 12),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            m.text,
                            style: TextStyle(
                              fontSize: 13,
                              height: 1.4,
                              color: m.mine ? Colors.white : Colors.black87,
                            ),
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          m.time,
                          style: TextStyle(
                            fontSize: 9,
                            color:
                                m.mine ? Colors.white70 : AppColors.textMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          Container(
            color: Colors.white,
            padding: EdgeInsets.fromLTRB(
              8,
              8,
              8,
              8 + MediaQuery.of(context).padding.bottom,
            ),
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.add, color: AppColors.textMuted),
                  onPressed: () =>
                      showToast(context, 'Fitur lampiran belum tersedia'),
                ),
                Expanded(
                  child: TextField(
                    controller: _controller,
                    onSubmitted: (_) => _send(),
                    decoration: InputDecoration(
                      hintText: 'Ketik pesan ke Mas Rian...',
                      hintStyle: const TextStyle(fontSize: 13),
                      filled: true,
                      fillColor: const Color(0xFFF0F2F0),
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 10),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(22),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                InkWell(
                  onTap: _send,
                  customBorder: const CircleBorder(),
                  child: Container(
                    width: 42,
                    height: 42,
                    decoration: const BoxDecoration(
                      color: AppColors.teal,
                      shape: BoxShape.circle,
                    ),
                    child:
                        const Icon(Icons.send, color: Colors.white, size: 18),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
