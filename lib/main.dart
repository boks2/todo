import 'package:flutter/cupertino.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:hive/hive.dart';
import 'package:flutter/material.dart';
import 'package:local_auth/local_auth.dart';

void main () async{
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  final box = await Hive.openBox("bsit");
  runApp(myapp ());
}

class myapp extends StatefulWidget {
  const myapp({super.key});

  @override
  State<myapp> createState() => _myappState();
}

class _myappState extends State<myapp> {
  final box = Hive.box("bsit");
  @override
  void initState() {
//box.delete("account");
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return CupertinoApp(
      theme: CupertinoThemeData(
          primaryColor: CupertinoColors.label
      ),
      debugShowCheckedModeBanner: false,
      home: (box.get("username") != null) ? HomePage() : SignUp(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final LocalAuthentication auth = LocalAuthentication();
  Future<void> authenticate() async{
    try{
      final bool didAuthenticate = await auth.authenticate(
        localizedReason: 'Please authenticate to login',
        biometricOnly: true,
      );
      if (didAuthenticate){
        setState(() {
          _username.text = box.get("username");
          _password.text = box.get("password");
        });
      }else{
        debugPrint("Authentication failed");
      }
    }catch(e){
      debugPrint('Error: $e');
    }
  }

  TextEditingController _username = TextEditingController();
  TextEditingController _password = TextEditingController();
  bool hidePassword = true;
  final box = Hive.box("bsit");
  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: const Color(0xFFF2F2F7),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              CupertinoColors.systemIndigo.withOpacity(0.05),
              const Color(0xFFF2F2F7),
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Welcome Back',
                  style: TextStyle(
                    fontSize: 14,
                    color: CupertinoColors.systemGrey,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Login',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 32,
                    color: CupertinoColors.black,
                  ),
                ),
                const SizedBox(height: 32),

                // Username Field with Label
                Container(
                  decoration: BoxDecoration(
                    color: CupertinoColors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: CupertinoColors.systemGrey5,
                      width: 1,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 12, top: 8),
                        child: Text(
                          'Username',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: CupertinoColors.black,
                          ),
                        ),
                      ),
                      CupertinoTextField(
                        controller: _username,
                        prefix: Padding(
                          padding: const EdgeInsets.only(left: 12),
                          child: Icon(
                            CupertinoIcons.person,
                            color: CupertinoColors.systemGrey,
                            size: 20,
                          ),
                        ),
                        placeholder: "Enter your username",
                        placeholderStyle: TextStyle(
                          color: CupertinoColors.systemGrey.withOpacity(0.5),
                          fontSize: 16,
                        ),
                        padding: const EdgeInsets.fromLTRB(12, 4, 12, 12),
                        decoration: BoxDecoration(
                          color: CupertinoColors.white,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        style: TextStyle(
                          color: CupertinoColors.black,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),

                // Password Field with Label
                Container(
                  decoration: BoxDecoration(
                    color: CupertinoColors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: CupertinoColors.systemGrey5,
                      width: 1,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 12, top: 8),
                        child: Text(
                          'Password',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: CupertinoColors.black,
                          ),
                        ),
                      ),
                      CupertinoTextField(
                        controller: _password,
                        prefix: Padding(
                          padding: const EdgeInsets.only(left: 12),
                          child: Icon(
                            CupertinoIcons.padlock,
                            color: CupertinoColors.systemGrey,
                            size: 20,
                          ),
                        ),
                        placeholder: "Enter your password",
                        placeholderStyle: TextStyle(
                          color: CupertinoColors.systemGrey.withOpacity(0.5),
                          fontSize: 16,
                        ),
                        obscureText: hidePassword,
                        padding: const EdgeInsets.fromLTRB(12, 4, 12, 12),
                        decoration: BoxDecoration(
                          color: CupertinoColors.white,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        style: TextStyle(
                          color: CupertinoColors.black,
                          fontSize: 16,
                        ),
                        suffix: CupertinoButton(
                          padding: EdgeInsets.zero,
                          child: Container(
                            margin: const EdgeInsets.only(right: 12),
                            child: Icon(
                              hidePassword ? CupertinoIcons.eye : CupertinoIcons.eye_slash,
                              color: CupertinoColors.systemGrey,
                              size: 20,
                            ),
                          ),
                          onPressed: (){
                            setState(() {
                              hidePassword = !hidePassword;
                            });
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                Center(
                  child: Column(
                    children: [
                      Container(
                        width: double.infinity,
                        height: 50,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [
                              CupertinoColors.systemIndigo,
                              Color(0xFF5E5CE6),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: [
                            BoxShadow(
                              color: CupertinoColors.systemIndigo.withOpacity(0.3),
                              blurRadius: 12,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: CupertinoButton(
                          padding: EdgeInsets.zero,
                          child: const Text(
                            'Login',
                            style: TextStyle(
                              color: CupertinoColors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          onPressed: (){
                            if (_username.text.trim() == box.get("username") && _password.text.trim() == box.get("password")){
                              Navigator.pushReplacement(context, CupertinoPageRoute(builder: (context)=> Home()));
                            }else{
                              print("Invalid");
                            }
                          },
                        ),
                      ),
                      const SizedBox(height: 16),
                      (box.get("Biometrics", defaultValue: false))
                          ? Container(
                        decoration: BoxDecoration(
                          color: CupertinoColors.white,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: CupertinoColors.systemGrey5,
                            width: 1,
                          ),
                        ),
                        child: CupertinoButton(
                          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.fingerprint_rounded,
                                color: CupertinoColors.systemIndigo,
                                size: 24,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                'Use Biometrics',
                                style: TextStyle(
                                  color: CupertinoColors.systemIndigo,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                          onPressed: () {
                            authenticate();
                          },
                        ),
                      )
                          : const SizedBox.shrink(),
                      const SizedBox(height: 8),
                      CupertinoButton(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        child: Text(
                          'Erase Data',
                          style: TextStyle(
                            color: CupertinoColors.destructiveRed,
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        onPressed: (){
                          setState(() {
                            showCupertinoDialog(context: context, builder: (context){
                              return CupertinoAlertDialog(
                                title: Text(
                                  'Erase Data',
                                  style: TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                content: Padding(
                                  padding: const EdgeInsets.only(top: 8),
                                  child: Text(
                                    'Are you sure you want to erase your data?',
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: CupertinoColors.systemGrey,
                                    ),
                                  ),
                                ),
                                actions: [
                                  CupertinoButton(
                                    padding: EdgeInsets.zero,
                                    child: Text(
                                      'Cancel',
                                      style: TextStyle(
                                        color: CupertinoColors.systemGrey,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    onPressed: (){
                                      Navigator.pop(context);
                                    },
                                  ),
                                  CupertinoButton(
                                    padding: EdgeInsets.zero,
                                    child: Text(
                                      'Yes',
                                      style: TextStyle(
                                        color: CupertinoColors.destructiveRed,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    onPressed: (){
                                      box.delete("username");
                                      box.delete("password");
                                      box.put("Biometrics", false);
                                      print(box.get("username"));
                                      Navigator.pushReplacement(context, CupertinoPageRoute(builder: (context)=> SignUp()));
                                    },
                                  ),
                                ],
                              );
                            });
                          });
                        },
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  final box = Hive.box("bsit");
  TextEditingController _username = TextEditingController();
  TextEditingController _password = TextEditingController();
  bool hidePassword = true;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: const Color(0xFFF2F2F7),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              CupertinoColors.systemIndigo.withOpacity(0.05),
              const Color(0xFFF2F2F7),
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Create Account',
                  style: TextStyle(
                    fontSize: 14,
                    color: CupertinoColors.systemGrey,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Sign Up',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 32,
                    color: CupertinoColors.black,
                  ),
                ),
                const SizedBox(height: 32),

                // Username Field with Label
                Container(
                  decoration: BoxDecoration(
                    color: CupertinoColors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: CupertinoColors.systemGrey5,
                      width: 1,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 12, top: 8),
                        child: Text(
                          'Username',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: CupertinoColors.black,
                          ),
                        ),
                      ),
                      CupertinoTextField(
                        controller: _username,
                        prefix: Padding(
                          padding: const EdgeInsets.only(left: 12),
                          child: Icon(
                            CupertinoIcons.person,
                            color: CupertinoColors.systemGrey,
                            size: 20,
                          ),
                        ),
                        placeholder: "Enter your username",
                        placeholderStyle: TextStyle(
                          color: CupertinoColors.systemGrey.withOpacity(0.5),
                          fontSize: 16,
                        ),
                        padding: const EdgeInsets.fromLTRB(12, 4, 12, 12),
                        decoration: BoxDecoration(
                          color: CupertinoColors.white,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        style: TextStyle(
                          color: CupertinoColors.black,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),

                // Password Field with Label
                Container(
                  decoration: BoxDecoration(
                    color: CupertinoColors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: CupertinoColors.systemGrey5,
                      width: 1,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 12, top: 8),
                        child: Text(
                          'Password',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: CupertinoColors.black,
                          ),
                        ),
                      ),
                      CupertinoTextField(
                        controller: _password,
                        prefix: Padding(
                          padding: const EdgeInsets.only(left: 12),
                          child: Icon(
                            CupertinoIcons.padlock,
                            color: CupertinoColors.systemGrey,
                            size: 20,
                          ),
                        ),
                        placeholder: "Enter your password",
                        placeholderStyle: TextStyle(
                          color: CupertinoColors.systemGrey.withOpacity(0.5),
                          fontSize: 16,
                        ),
                        obscureText: hidePassword,
                        padding: const EdgeInsets.fromLTRB(12, 4, 12, 12),
                        decoration: BoxDecoration(
                          color: CupertinoColors.white,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        style: TextStyle(
                          color: CupertinoColors.black,
                          fontSize: 16,
                        ),
                        suffix: CupertinoButton(
                          padding: EdgeInsets.zero,
                          child: Container(
                            margin: const EdgeInsets.only(right: 12),
                            child: Icon(
                              hidePassword ? CupertinoIcons.eye : CupertinoIcons.eye_slash,
                              color: CupertinoColors.systemGrey,
                              size: 20,
                            ),
                          ),
                          onPressed: (){
                            setState(() {
                              hidePassword = !hidePassword;
                            });
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                Center(
                  child: Column(
                    children: [
                      Container(
                        width: double.infinity,
                        height: 50,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [
                              CupertinoColors.systemIndigo,
                              Color(0xFF5E5CE6),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: [
                            BoxShadow(
                              color: CupertinoColors.systemIndigo.withOpacity(0.3),
                              blurRadius: 12,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: CupertinoButton(
                          padding: EdgeInsets.zero,
                          child: const Text(
                            'Sign Up',
                            style: TextStyle(
                              color: CupertinoColors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          onPressed: (){
                            box.put("username" , _username.text.trim());
                            box.put("password" , _password.text.trim());
                            print(box.get("username"));
                            print(box.get("password"));
                            Navigator.pushReplacement(context, CupertinoPageRoute(builder: (context)=> HomePage()));
                          },
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return CupertinoTabScaffold(
      tabBar: CupertinoTabBar(
        backgroundColor: CupertinoColors.white,
        activeColor: CupertinoColors.systemIndigo,
        inactiveColor: CupertinoColors.systemGrey,
        border: Border(
          top: BorderSide(
            color: CupertinoColors.systemGrey5.withOpacity(0.5),
            width: 1,
          ),
        ),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.settings),
            label: "Settings",
          ),
        ],
      ),
      tabBuilder: (context, index) {
        if (index == 0) {
          return HomeList();
        } else {
          return Settings();
        }
      },
    );
  }
}

class HomeList extends StatefulWidget {
  const HomeList({super.key});

  @override
  State<HomeList> createState() => _HomeListState();
}

class _HomeListState extends State<HomeList> {
  List<dynamic> todoList = [];
  final box = Hive.box("bsit");
  TextEditingController _task = TextEditingController();

  @override
  void initState() {
    print(box.get("todoList"));
    if (box.get("todoList") == null) {
      setState(() {
        todoList = [];
      });
    } else {
      setState(() {
        todoList = box.get("todoList");
      });
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: const Color(0xFFF2F2F7),
      child: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  CupertinoColors.systemIndigo.withOpacity(0.05),
                  const Color(0xFFF2F2F7),
                ],
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Welcome back,',
                            style: TextStyle(
                              fontSize: 14,
                              color: CupertinoColors.systemGrey,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            box.get("username") ?? 'User',
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w600,
                              color: CupertinoColors.black,
                            ),
                          ),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: CupertinoColors.white,
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: [
                            BoxShadow(
                              color: CupertinoColors.systemIndigo.withOpacity(0.08),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: const Icon(
                          CupertinoIcons.calendar_today,
                          size: 20,
                          color: CupertinoColors.systemIndigo,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: CupertinoColors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: CupertinoColors.systemIndigo.withOpacity(0.1),
                          blurRadius: 15,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildStatItem(
                          'Total',
                          '${todoList.length}',
                          CupertinoIcons.list_bullet,
                          CupertinoColors.systemGrey,
                        ),
                        Container(
                          height: 30,
                          width: 1,
                          color: CupertinoColors.systemGrey5,
                        ),
                        _buildStatItem(
                          'Completed',
                          '${todoList.where((item) => item["isDone"] == true).length}',
                          CupertinoIcons.check_mark_circled,
                          CupertinoColors.systemGreen,
                        ),
                        Container(
                          height: 30,
                          width: 1,
                          color: CupertinoColors.systemGrey5,
                        ),
                        _buildStatItem(
                          'Pending',
                          '${todoList.where((item) => item["isDone"] == false).length}',
                          CupertinoIcons.circle,
                          CupertinoColors.systemOrange,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 4),
                    child: Row(
                      children: [
                        Text(
                          'My Tasks',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: CupertinoColors.black,
                          ),
                        ),
                        Spacer(),
                        Text(
                          'Long press to delete',
                          style: TextStyle(
                            fontSize: 12,
                            color: CupertinoColors.systemGrey,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 180),
            child: (todoList.isEmpty)
                ? Center(
              child: Container(
                padding: const EdgeInsets.all(30),
                margin: const EdgeInsets.symmetric(horizontal: 40),
                decoration: BoxDecoration(
                  color: CupertinoColors.white,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: CupertinoColors.systemIndigo.withOpacity(0.1),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: CupertinoColors.systemIndigo.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        CupertinoIcons.checkmark_alt_circle,
                        size: 50,
                        color: CupertinoColors.systemIndigo,
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'No Errands Today',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                        color: CupertinoColors.black,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Tap + to add your first task',
                      style: TextStyle(
                        fontSize: 15,
                        color: CupertinoColors.systemGrey,
                      ),
                    ),
                  ],
                ),
              ),
            )
                : ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 80),
              itemCount: todoList.length,
              itemBuilder: (context, index) {
                return Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  decoration: BoxDecoration(
                    color: CupertinoColors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: todoList[index]["isDone"]
                          ? CupertinoColors.systemGreen.withOpacity(0.3)
                          : CupertinoColors.systemGrey5,
                      width: 1,
                    ),
                  ),
                  child: GestureDetector(
                    onLongPress: () {
                      showCupertinoDialog(
                        context: context,
                        builder: (context) {
                          return CupertinoAlertDialog(
                            title: Text(
                              'Delete Task',
                              style: const TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            content: Padding(
                              padding: const EdgeInsets.only(top: 12),
                              child: Text(
                                '"${todoList[index]["task"]}"',
                                style: TextStyle(
                                  fontSize: 15,
                                  color: CupertinoColors.systemGrey,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                            actions: [
                              CupertinoButton(
                                padding: EdgeInsets.zero,
                                child: const Text(
                                  'Cancel',
                                  style: TextStyle(
                                    color: CupertinoColors.systemGrey,
                                  ),
                                ),
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                              ),
                              CupertinoButton(
                                padding: EdgeInsets.zero,
                                child: const Text(
                                  'Delete',
                                  style: TextStyle(
                                    color: CupertinoColors.destructiveRed,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                onPressed: () {
                                  setState(() {
                                    todoList.removeAt(index);
                                    box.put("todoList", todoList);
                                  });
                                  Navigator.pop(context);
                                },
                              ),
                            ],
                          );
                        },
                      );
                    },
                    onTap: () {
                      setState(() {
                        todoList[index]["isDone"] = !todoList[index]["isDone"];
                        box.put("todoList", todoList);
                      });
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                      child: Row(
                        children: [
                          Container(
                            width: 24,
                            height: 24,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: todoList[index]["isDone"]
                                  ? CupertinoColors.systemGreen.withOpacity(0.1)
                                  : Colors.transparent,
                            ),
                            child: Icon(
                              todoList[index]["isDone"]
                                  ? CupertinoIcons.check_mark_circled_solid
                                  : CupertinoIcons.circle,
                              size: 22,
                              color: todoList[index]["isDone"]
                                  ? CupertinoColors.systemGreen
                                  : CupertinoColors.systemGrey.withOpacity(0.5),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Text(
                              todoList[index]["task"],
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                decoration: todoList[index]["isDone"]
                                    ? TextDecoration.lineThrough
                                    : TextDecoration.none,
                                decorationColor: CupertinoColors.systemGrey,
                                decorationThickness: 1.5,
                                color: todoList[index]["isDone"]
                                    ? CupertinoColors.systemGrey
                                    : CupertinoColors.black,
                              ),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: CupertinoColors.systemGrey6,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: const Icon(
                              CupertinoIcons.chevron_forward,
                              size: 12,
                              color: CupertinoColors.systemGrey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Positioned(
            right: 20,
            bottom: 30,
            child: Container(
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    CupertinoColors.systemIndigo,
                    Color(0xFF5E5CE6),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: CupertinoColors.systemIndigo.withOpacity(0.3),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: CupertinoButton(
                padding: const EdgeInsets.all(16),
                borderRadius: BorderRadius.circular(16),
                child: const Icon(
                  CupertinoIcons.add,
                  color: CupertinoColors.white,
                  size: 24,
                ),
                onPressed: () {
                  showCupertinoDialog(
                    context: context,
                    builder: (context) {
                      return CupertinoAlertDialog(
                        title: const Text(
                          'Add New Task',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        content: Padding(
                          padding: const EdgeInsets.only(top: 16),
                          child: CupertinoTextField(
                            controller: _task,
                            placeholder: 'Enter task',
                            placeholderStyle: TextStyle(
                              color: CupertinoColors.systemGrey.withOpacity(0.6),
                              fontSize: 15,
                            ),
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: CupertinoColors.systemGrey6,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: CupertinoColors.systemGrey5,
                                width: 1,
                              ),
                            ),
                            autofocus: true,
                          ),
                        ),
                        actions: [
                          CupertinoButton(
                            padding: EdgeInsets.zero,
                            child: const Text(
                              'Cancel',
                              style: TextStyle(
                                color: CupertinoColors.systemGrey,
                              ),
                            ),
                            onPressed: () {
                              _task.clear();
                              Navigator.pop(context);
                            },
                          ),
                          CupertinoButton(
                            padding: EdgeInsets.zero,
                            child: const Text(
                              'Save',
                              style: TextStyle(
                                color: CupertinoColors.systemIndigo,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            onPressed: () {
                              if (_task.text.trim() != "") {
                                setState(() {
                                  todoList.add({
                                    "task": _task.text.trim(),
                                    "isDone": false,
                                  });
                                  box.put("todoList", todoList);
                                });
                                _task.clear();
                              }
                              Navigator.pop(context);
                            },
                          ),
                        ],
                      );
                    },
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String value, IconData icon, Color color) {
    return Column(
      children: [
        Row(
          children: [
            Icon(
              icon,
              size: 14,
              color: color,
            ),
            const SizedBox(width: 4),
            Text(
              value,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: CupertinoColors.black,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: CupertinoColors.systemGrey.withOpacity(0.8),
          ),
        ),
      ],
    );
  }
}

class Settings extends StatefulWidget {
  const Settings({super.key});

  @override
  State<Settings> createState() => _SettingsState();
}

class _SettingsState extends State<Settings> {
  final box = Hive.box("bsit");

  Widget tiles(Color color, String title, dynamic trailing, IconData icon) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      decoration: BoxDecoration(
        color: CupertinoColors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: CupertinoColors.systemGrey5,
          width: 1,
        ),
      ),
      child: CupertinoListTile(
        trailing: trailing,
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: color.withOpacity(0.1),
          ),
          child: Icon(
            icon,
            size: 18,
            color: color,
          ),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: color == CupertinoColors.destructiveRed ? color : CupertinoColors.black,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: const Color(0xFFF2F2F7),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              CupertinoColors.systemIndigo.withOpacity(0.05),
              const Color(0xFFF2F2F7),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Settings',
                          style: TextStyle(
                            fontSize: 14,
                            color: CupertinoColors.systemGrey,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Preferences',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w600,
                            color: CupertinoColors.black,
                          ),
                        ),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: CupertinoColors.white,
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: [
                          BoxShadow(
                            color: CupertinoColors.systemIndigo.withOpacity(0.08),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: const Icon(
                        CupertinoIcons.settings,
                        size: 20,
                        color: CupertinoColors.systemIndigo,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(left: 8, bottom: 8),
                      child: Row(
                        children: [
                          Text(
                            'SECURITY',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: CupertinoColors.systemGrey,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                    tiles(
                      CupertinoColors.systemIndigo,
                      "Biometrics",
                      CupertinoSwitch(
                        value: box.get("Biometrics", defaultValue: false),
                        onChanged: (value) {
                          setState(() {
                            box.put("Biometrics", value);
                            print(value);
                          });
                        },
                        activeColor: CupertinoColors.systemIndigo,
                      ),
                      Icons.fingerprint_rounded,
                    ),
                    const SizedBox(height: 24),
                    const Padding(
                      padding: EdgeInsets.only(left: 8, bottom: 8),
                      child: Row(
                        children: [
                          Text(
                            'ACCOUNT',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: CupertinoColors.systemGrey,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        showCupertinoDialog(
                          context: context,
                          builder: (context) {
                            return CupertinoAlertDialog(
                              title: Text(
                                "Sign Out?",
                                style: const TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              content: Padding(
                                padding: const EdgeInsets.only(top: 8),
                                child: Text(
                                  'Are you sure you want to sign out?',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: CupertinoColors.systemGrey,
                                  ),
                                ),
                              ),
                              actions: [
                                CupertinoButton(
                                  padding: EdgeInsets.zero,
                                  child: const Text(
                                    'Cancel',
                                    style: TextStyle(
                                      color: CupertinoColors.systemGrey,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  onPressed: () {
                                    Navigator.pop(context);
                                  },
                                ),
                                CupertinoButton(
                                  padding: EdgeInsets.zero,
                                  child: const Text(
                                    'Sign Out',
                                    style: TextStyle(
                                      color: CupertinoColors.destructiveRed,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  onPressed: () {
                                    Navigator.pop(context);
                                    Navigator.pushReplacement(
                                      context,
                                      CupertinoPageRoute(builder: (context) => HomePage()),
                                    );
                                  },
                                ),
                              ],
                            );
                          },
                        );
                      },
                      child: tiles(
                        CupertinoColors.destructiveRed,
                        "Sign Out",
                        Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: CupertinoColors.systemGrey6,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(
                            CupertinoIcons.chevron_forward,
                            size: 14,
                            color: CupertinoColors.systemGrey,
                          ),
                        ),
                        Icons.logout_outlined,
                      ),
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