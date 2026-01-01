import 'package:asood/core/constants/constants.dart';
import 'package:asood/core/widgets/appbar/profile_menu_widget.dart';
import 'package:asood/core/widgets/bubble.dart';
import 'package:asood/features/profit/widget/commisionDialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ProfitPage extends StatefulWidget {
  const ProfitPage({super.key});

  @override
  State<ProfitPage> createState() => _ProfitPageState();
}

class _ProfitPageState extends State<ProfitPage> {
  Size get preferredSize => const Size.fromHeight(90);

  @override
  Widget build(BuildContext context) {
    final dummyItems = [
      "مبلغ: 15 - لینک مستقیم (سطح 1)",
      "مبلغ: 10 - لینک مستقیم (سطح 2)",
      "مبلغ: 5 - لینک مستقیم (سطح 3)",
      "مبلغ: 3 - لینک مستقیم (سطح 4)",
      "مبلغ: 2 - لینک مستقیم (سطح 5)",
      "مبلغ: 2 - لینک مستقیم (سطح 6)",
      "مبلغ: 2 - لینک مستقیم (سطح 7)",
      "مبلغ: 20 - لینک مستقیم (سطح 8)",
    ];

    Widget _buildFlexibleBackground() {
      return ClipRRect(
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(40)),
        child: Stack(
          fit: StackFit.expand,
          children: [
            const Image(
              image: AssetImage('assets/images/home_app_bar.png'),
              fit: BoxFit.fill,
            ),
            Container(
              color: const Color.fromARGB(
                255,
                0,
                4,
                253,
              ).withValues(alpha: 0.5),
            ),
          ],
        ),
      );
    }

    TextEditingController? _searchItemController;
    return Directionality(
      textDirection: TextDirection.rtl, // Persian layout
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          toolbarHeight: preferredSize.height,
          backgroundColor: Colors.transparent,
          foregroundColor: Colors.white,
          elevation: 4,
          title: const Text("تعیین مبلغ پورسانت"),
          centerTitle: true,
          actions: [
            Row(
              children: [
                PopupMenuButton<String>(
                  offset: Offset(32, 32),
                  color: Colors.white,
                  icon: Icon(Icons.search),
                  shape: ChatBubble(
                    color: Colors.white,
                    alignment: Alignment.topCenter,
                    pos: 0.2,
                  ),
                  itemBuilder:
                      (BuildContext context) => [
                        PopupMenuItem<String>(
                          value: 'Action1',
                          padding: EdgeInsets.symmetric(horizontal: 48),
                          child: TextField(
                            controller: _searchItemController,
                            keyboardType: TextInputType.text,
                            autocorrect: false,
                            textAlign: TextAlign.center,
                            decoration: InputDecoration(
                              filled: false,
                              isCollapsed: true,
                              hintText: "مبلغ مورد نظر ...",
                              border: InputBorder.none,
                              hintStyle: TextStyle(fontSize: 10),
                            ),
                          ),
                        ),
                      ],
                ),
              ],
            ),
          ],
          leading: Padding(
            padding: EdgeInsets.symmetric(
              vertical: Dimensions.height * 0.01,
              horizontal: Dimensions.width * 0.02,
            ),
            child: IconButton(
              icon: Icon(
                Icons.arrow_back,
                color: Colora.scaffold,
                size: Dimensions.width * 0.07,
              ),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          flexibleSpace: _buildFlexibleBackground(),
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(16)),
          ),
        ),

        body: Column(
          children: [
            const SizedBox(height: 24),

            // ------------- List ----------------
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: dummyItems.length,
                itemBuilder: (context, index) {
                  return Container(
                    margin: const EdgeInsets.only(bottom: 15),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colora.lightBlue,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(40),
                        ),
                      ),
                      onPressed: () {
                        commisionDialog(context);
                      },
                      child: Text(
                        dummyItems[index],
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
