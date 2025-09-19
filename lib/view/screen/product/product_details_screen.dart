import 'package:flutter/material.dart';
import 'package:newcairo/util/app_constants.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:newcairo/data/model/response/Product/product.dart';
import 'package:newcairo/util/textStyle.dart';
import 'package:newcairo/view/screen/product/widget/product_image_view.dart';
import 'package:newcairo/view/screen/product/widget/product_title_view.dart';
import 'package:provider/provider.dart';
import '../../../localization/language_constrants.dart';
import '../../../provider/auth_provider.dart';
import '../../../provider/product_provider.dart';
import '../../../provider/theme_provider.dart';
import '../../../util/dimensions.dart';

/// شاشة الشات (مع حفظ الرسائل في SharedPreferences)
class ChatScreen extends StatefulWidget {
  final String serviceName;
  final String serviceId; // نربط المحادثة بالـ Product Id

  const ChatScreen({
    Key? key,
    required this.serviceName,
    required this.serviceId,
  }) : super(key: key);

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _controller = TextEditingController();
  List<String> _messages = [];

  @override
  void initState() {
    super.initState();
    _loadMessages();
  }

  Future<void> _loadMessages() async {
    final prefs = await SharedPreferences.getInstance();
    final key = "chat_${widget.serviceId}";
    final storedMessages = prefs.getStringList(key) ?? [];
    setState(() {
      _messages = storedMessages;
    });
  }

  Future<void> _saveMessages() async {
    final prefs = await SharedPreferences.getInstance();
    final key = "chat_${widget.serviceId}";
    await prefs.setStringList(key, _messages);
  }

  void _sendMessage() {
    if (_controller.text.trim().isEmpty) return;
    setState(() {
      _messages.add(_controller.text.trim());
    });
    _saveMessages();
    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("محادثة مع ${widget.serviceName}"),
      ),
      body: Column(
        children: [
          Expanded(
            child: _messages.isEmpty
                ? const Center(
              child: Text("لا توجد رسائل بعد"),
            )
                : ListView.builder(
              reverse: true,
              padding: const EdgeInsets.all(10),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final message =
                _messages[_messages.length - 1 - index]; // آخر رسالة تحت
                return Align(
                  alignment: Alignment.centerRight,
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 5),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Theme.of(context).primaryColor,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      message,
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: "اكتب رسالتك...",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  icon: const Icon(Icons.send, color: Colors.blue),
                  onPressed: _sendMessage,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ProductDetails extends StatelessWidget {
  final Product product;
  const ProductDetails({Key? key, required this.product}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Provider.of<AuthProvider>(context, listen: false).user == null
        ? ""
        : Provider.of<AuthProvider>(context, listen: false).user!.userId!;

    return Consumer<ProductProvider>(
      builder: (context, details, child) {
        return Scaffold(
          appBar: AppBar(
            title: Row(children: [
              InkWell(
                child: Icon(Icons.arrow_back_ios,
                    color: Theme.of(context).textTheme.bodyLarge!.color,
                    size: 20),
                onTap: () {
                  Navigator.pop(context);
                },
              ),
              const SizedBox(width: Dimensions.PADDING_SIZE_SMALL),
              Text(getTranslated('التفاصيل', context),
                  style: cairoRegular.copyWith(
                      fontSize: 20,
                      color: Theme.of(context).textTheme.bodyLarge!.color)),
            ]),
            automaticallyImplyLeading: false,
            elevation: 0,
            backgroundColor: Provider.of<ThemeProvider>(context).darkTheme
                ? Colors.black
                : Colors.white.withOpacity(0.5),
          ),
          body: ListView(
            shrinkWrap: true,
            physics: const BouncingScrollPhysics(),
            children: [
              ProductImageView(product: product),
              ProductTitleView(product: product),
              Divider(
                thickness: 2,
                color: Colors.blue,
                endIndent: 20,
                indent: 20,
              ),
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  product.description ?? "",
                  textAlign: TextAlign.right,
                ),
              ),

              const SizedBox(height: 30),

              if(!isGuest)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context).primaryColor,
                        minimumSize: const Size(double.infinity, 50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      icon: const Icon(Icons.chat),
                      label: const Text("تواصل مع مقدم الخدمة"),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ChatScreen(
                              serviceName: product.titleEn ?? "الخدمة",
                              serviceId: product.id.toString(),
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 15),
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        minimumSize: const Size(double.infinity, 50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      icon: const Icon(Icons.calendar_today),
                      label: const Text("احجز الخدمة"),
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("تم تسجيل طلب الحجز بنجاح"),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        );
      },
    );
  }
}
