import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hamrohealth/app/doubleback_press_to_close.dart';
import 'package:hamrohealth/cubit/post_chat_cubit/post_chat_cubit.dart';
import 'package:hamrohealth/services/post_chat_service.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({Key? key}) : super(key: key);

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController controller = TextEditingController();
  final List<_Message> messages = [];

  void sendMessage(String text) {
    // Display user message
    setState(() {
      messages.add(_Message(text: text, isUser: true));
    });

    // Send chat message through Cubit
    context.read<PostChatCubit>().postChat(
          context: context,
          respondentId: "30086",
          parentName: "Rakshya Bastola",
          parentEmail: "testmail@gmail.com",
          parentPhone: "9702064679",
          message: text,
        );

    controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => PostChatCubit(PostChatService()),
      child: BlocListener<PostChatCubit, PostChatState>(
        listener: (context, state) {
          if (state.status == PostChatStatus.loggedIn) {
            setState(() {
              messages.add(_Message(
                  text:
                      "Thank you for your message. We'll get back to you soon.",
                  isUser: false));
            });
          } else if (state.status == PostChatStatus.logginError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.error)),
            );
          }
        },
        child: Scaffold(
          appBar: AppBar(
            title: Text("Chat",
                style: TextStyle(fontSize: 18.sp, color: Colors.black)),
            backgroundColor: Colors.white,
            centerTitle: true,
          ),
          body: Column(
            children: [
              Expanded(
                child: ListView.builder(
                  reverse: true,
                  padding: EdgeInsets.all(16.h),
                  itemCount: messages.length,
                  itemBuilder: (context, index) {
                    final message = messages[messages.length - 1 - index];
                    return Align(
                      alignment: message.isUser
                          ? Alignment.centerRight
                          : Alignment.centerLeft,
                      child: Container(
                        margin: EdgeInsets.symmetric(vertical: 6.h),
                        padding: EdgeInsets.symmetric(
                            vertical: 12.r, horizontal: 10.r),
                        constraints: BoxConstraints(
                          maxWidth: MediaQuery.of(context).size.width * 0.75,
                        ),
                        decoration: BoxDecoration(
                          color: message.isUser
                              ? Colors.deepPurple.shade200
                              : Colors.grey[200],
                          borderRadius: BorderRadius.circular(16.r),
                        ),
                        child: Text(
                          message.text,
                          style: TextStyle(
                            fontSize: 14.sp,
                            color:
                                message.isUser ? Colors.white : Colors.black87,
                            height: 1.3,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              Padding(
                padding: EdgeInsets.all(12.r),
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: 14.w, vertical: 10.h),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFEBEE),
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: TextField(
                          controller: controller,
                          style: const TextStyle(fontSize: 16),
                          decoration: InputDecoration(
                            isCollapsed: true,
                            hintText: "Ask anything...",
                            hintStyle: TextStyle(
                              color: const Color.fromARGB(255, 105, 105, 105),
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w400,
                            ),
                            border: InputBorder.none,
                          ),
                          onSubmitted: (text) {
                            if (text.trim().isNotEmpty) {
                              sendMessage(text.trim());
                            }
                          },
                        ),
                      ),
                    ),
                    SizedBox(width: 8.w),
                    BlocBuilder<PostChatCubit, PostChatState>(
                      builder: (context, state) {
                        if (state.status == PostChatStatus.loggingIn) {
                          return const CircularProgressIndicator(
                              strokeWidth: 2);
                        }

                        return GestureDetector(
                          onTap: () {
                            final text = controller.text.trim();
                            if (text.isNotEmpty) {
                              sendMessage(text);
                            }
                          },
                          child: Container(
                            padding: EdgeInsets.all(10.w),
                            decoration: const BoxDecoration(
                              color: Colors.deepPurple,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(Icons.send,
                                color: Colors.white, size: 14.h),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Message {
  final String text;
  final bool isUser;

  _Message({required this.text, required this.isUser});
}
