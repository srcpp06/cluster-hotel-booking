import 'package:cluster_hotel_booking_app/cores/theme/app_theme.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Customer Care bilan demo chat: operator avtomatik javob beradi.
class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final _controller = TextEditingController();
  final _scroll = ScrollController();
  final List<(bool mine, String text)> _messages = [
    (false, 'Hi! I am Cluster Customer Care. How can I help you today?'),
  ];
  bool _typing = false;

  @override
  void dispose() {
    _controller.dispose();
    _scroll.dispose();
    super.dispose();
  }

  String _reply(String q) {
    final s = q.toLowerCase();
    if (s.contains('refund')) {
      return 'You can request a refund from Booking Detail > Refund & Reschedule before check-in.';
    }
    if (s.contains('reschedule') || s.contains('date')) {
      return 'To change the date open Refund & Reschedule and choose a new check-in date.';
    }
    if (s.contains('check')) {
      return 'Check-in is from 14:00 to 23:59 and check-out is at 12:00.';
    }
    return 'Thank you! Our agent will contact you shortly.';
  }

  Future<void> _send() async {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    _controller.clear();
    setState(() {
      _messages.add((true, text));
      _typing = true;
    });
    _scrollDown();
    await Future<void>.delayed(const Duration(milliseconds: 1200));
    if (!mounted) return;
    setState(() {
      _typing = false;
      _messages.add((false, _reply(text)));
    });
    _scrollDown();
  }

  void _scrollDown() => WidgetsBinding.instance.addPostFrameCallback((_) {
    if (_scroll.hasClients) {
      _scroll.animateTo(
        _scroll.position.maxScrollExtent,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    }
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(24.w, 8.h, 24.w, 8.h),
              child: AppHeader(
                title: 'Customer Care',
                subtitle: _typing ? 'typing...' : 'Online',
              ),
            ),
            Expanded(
              child: ListView.builder(
                controller: _scroll,
                padding: EdgeInsets.all(24.r),
                itemCount: _messages.length,
                itemBuilder: (_, i) {
                  final (mine, text) = _messages[i];
                  return Align(
                    alignment: mine
                        ? Alignment.centerRight
                        : Alignment.centerLeft,
                    child: Container(
                      margin: EdgeInsets.only(bottom: 8.h),
                      constraints: BoxConstraints(maxWidth: 260.w),
                      padding: EdgeInsets.symmetric(
                        horizontal: 14.w,
                        vertical: 10.h,
                      ),
                      decoration: BoxDecoration(
                        color: mine ? colors.primary90 : colors.greyscale15,
                        borderRadius: BorderRadius.circular(14.r),
                      ),
                      child: Text(
                        text,
                        style: context.textStyles.paragraph1.copyWith(
                          color: mine ? colors.greyscale0 : colors.greyscale100,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 12.h),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      textInputAction: TextInputAction.send,
                      onSubmitted: (_) => _send(),
                      decoration: const InputDecoration(
                        hintText: 'Type a message',
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: _send,
                    icon: Icon(Icons.send_rounded, color: colors.primary90),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
