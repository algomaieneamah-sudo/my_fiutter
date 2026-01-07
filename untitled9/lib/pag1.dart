import 'package:flutter/material.dart';
import 'singup.dart';

class Menu extends StatefulWidget {
  const Menu({super.key});

  @override
  State<Menu> createState() => _MenuState();
}

class _MenuState extends State<Menu> {
  final TextEditingController nameController = TextEditingController();
  List<String> students = ["Neamah", "Eleen"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 80,
        backgroundColor: Colors.black,
        automaticallyImplyActions: false,
        automaticallyImplyLeading: false,
        leading: Builder(
          builder: (context) {
            return IconButton(
              icon: const Icon(Icons.menu),
              color: Colors.white70,
              onPressed: () {
                Scaffold.of(context).openEndDrawer();
              },
            );
          },
        ),
        title: Container(
          height: 45,
          decoration: BoxDecoration(
            color: const Color(0xFF2D2D2C),
            borderRadius: BorderRadius.circular(30),
          ),
          child: const TextField(
            textAlign: TextAlign.right,
            style: TextStyle(color: Colors.white),
            decoration: InputDecoration(
              hintText: "البحث في Google",
              hintStyle: TextStyle(color: Colors.white70, fontSize: 16),
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
            ),
          ),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(left: 10, right: 10),
            child: CircleAvatar(
              radius: 18,
              backgroundColor: Colors.teal,
              child: Text(
                "G",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
        centerTitle: true,
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: const Color(0xFF1C1C1C),
        selectedItemColor: const Color(0xFFD7C1FB),
        unselectedItemColor: Colors.white70,
        currentIndex: 0,
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.folder),
              label: 'الملفات'),
          BottomNavigationBarItem(
              icon: Icon(Icons.people_outline),
              activeIcon: Icon(Icons.start_outlined),
              label: 'المميزة'),
          BottomNavigationBarItem(
              icon: Icon(Icons.folder_open),
              activeIcon: Icon(Icons.star),
              label: 'المشتركة'),
          BottomNavigationBarItem(
              icon: Icon(Icons.home),
              activeIcon: Icon(Icons.home_outlined),
              label: 'الرئيسية'),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.startFloat,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            if (nameController.text.isNotEmpty) {
              students.add(nameController.text);
              nameController.clear();
            }
          });
        },
        backgroundColor: const Color(0xFF823229),
        //shape: RoundedRectangleBorder(
         // borderRadius: BorderRadius.circular(16),
      //  ),
        child: const Icon(Icons.add, color: Colors.white),
      ),
      endDrawer: Drawer(
        backgroundColor: Colors.black,
        width: 300,

        child: Directionality(
          textDirection: TextDirection.rtl,
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              const SizedBox(
                height: 120,
                child: DrawerHeader(
                  child: Text(
                    "Gmail",
                    style: TextStyle(
                      color: Colors.white,
                      decoration: TextDecoration.underline,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              ListTile(
                leading: const Icon(Icons.access_time, color: Colors.white),
                title: const Text("الأحداث",
                    style: TextStyle(color: Colors.white, fontSize: 18)),
                onTap: () {},
              ),
              ListTile(
                leading: const Icon(Icons.person_add, color: Colors.white),
                title: const Text("إضافة حساب",
                    style: TextStyle(color: Colors.white, fontSize: 18)),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => GoogleSignUpPage()),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.offline_pin_outlined, color: Colors.white),
                title: const Text("عمليات التحميل",
                    style: TextStyle(color: Colors.white, fontSize: 18)),
                onTap: () {},
              ),
              ListTile(
                leading: const Icon(Icons.delete_outline, color: Colors.white),
                title: const Text("المهملات",
                    style: TextStyle(color: Colors.white, fontSize: 18)),
                onTap: () {},
              ),
              ListTile(
                leading: const Icon(Icons.info_outline, color: Colors.white),
                title: const Text("محتوى غير مرغوب فيه",
                    style: TextStyle(color: Colors.white, fontSize: 18)),
                onTap: () {},
              ),
              ListTile(
                leading: const Icon(Icons.settings_outlined, color: Colors.white),
                title: const Text("الإعدادات",
                    style: TextStyle(color: Colors.white, fontSize: 18)),
                onTap: () {},
              ),
              ListTile(
                leading: const Icon(Icons.help_outline_rounded, color: Colors.white),
                title: const Text("المساعدة والملاحظات",
                    style: TextStyle(color: Colors.white, fontSize: 18)),
                onTap: () {},
              ),
              ListTile(
                leading: const Icon(Icons.cloud_outlined, color: Colors.white),
                title: const Text("مساحة التخزين",
                    style: TextStyle(color: Colors.white, fontSize: 18)),
                onTap: () {},
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: const LinearProgressIndicator(
                        value: 0.11,
                        backgroundColor: Colors.white12,
                        color: Colors.blue,
                        minHeight: 4,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      "تم استخدام 1.7 ميغابايت من إجمالي 15 غيغابايت",
                      style: TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                    const SizedBox(height: 15),
                    OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Colors.white54),
                        //shape: RoundedRectangleBorder(
                          //borderRadius: BorderRadius.circular(20),
                      //  ),
                      ),
                      child: const Text(
                        "الحصول على مساحة تخزين إضافية",
                        style: TextStyle(color: Colors.blueAccent),
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: TextField(
              controller: nameController,
              decoration: InputDecoration(
                hintText: "Input a name",
                fillColor: Colors.amber[100],
                filled: true,
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(40)),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: students.length,
              itemBuilder: (context, index) => Container(
                margin: const EdgeInsets.all(5),
                color: const Color(0xFF823229),
                child: ListTile(
                  leading: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.white),
                    onPressed: () => setState(() => students.removeAt(index)),
                  ),
                  title: Text(students[index],
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.white)),
                  trailing: IconButton(
                    icon: const Icon(Icons.edit, color: Colors.blue),
                    onPressed: () {
                      nameController.text = students[index];
                      setState(() => students.removeAt(index));
                    },
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}