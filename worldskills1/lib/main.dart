import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(backgroundColor: Colors.white, body: Intro()),
      routes: {
        "/login": (context) => LogIn(),
        // "/intropage": (context) => Intro(),
        "/homepage": (context) => HomePage(),
      },
    ),
  );
}

class Intro extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        alignment: Alignment.center,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            images(),
            Text("Тіркелу", style: TextStyle(fontSize: 24)),
            SizedBox(height: 50),
            Container(
              width: 330,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: const Color.fromARGB(255, 166, 166, 166),
                    spreadRadius: 1,
                    blurRadius: 3,
                  ),
                ],
              ),
              child: TextField(
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.symmetric(horizontal: 30),
                  hintText: "Аты-жөні",
                  hintStyle: TextStyle(color: Colors.grey),
                  border: InputBorder.none,
                ),
              ),
            ),
            SizedBox(height: 25),
            Container(
              width: 330,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: const Color.fromARGB(255, 166, 166, 166),
                    spreadRadius: 1,
                    blurRadius: 3,
                  ),
                ],
              ),
              child: TextField(
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.symmetric(horizontal: 30),
                  hintText: "Телефон немесе E-mail",
                  hintStyle: TextStyle(color: Colors.grey),
                  border: InputBorder.none,
                ),
              ),
            ),
            SizedBox(height: 25),
            Container(
              width: 330,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: const Color.fromARGB(255, 166, 166, 166),
                    spreadRadius: 1,
                    blurRadius: 3,
                  ),
                ],
              ),
              child: TextField(
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.symmetric(horizontal: 30),
                  hintText: "Password",
                  hintStyle: TextStyle(color: Colors.grey),
                  border: InputBorder.none,
                ),
              ),
            ),
            SizedBox(height: 50),
            RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: "Менің аккаунтым бар.",
                    style: TextStyle(fontSize: 20, color: Colors.black),
                  ),
                  TextSpan(
                    text: "Кіру",
                    style: TextStyle(
                      fontSize: 20,
                      color: Color.fromARGB(255, 23, 97, 225),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 25),
            Container(
              width: 180,
              height: 45,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, "/login");
                },
                child: Text(
                  "Тіркелу",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 23, 97, 225),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class LogIn extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: Colors.white, body: Code());
  }
}

class Code extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        alignment: Alignment.center,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            image(),
            SizedBox(height: 70),
            Text(
              "Хабарламада келген кодты енгізіңіз",
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.w500),
            ),
            SizedBox(height: 17),
            SizedBox(
              width: 330,
              child: TextField(
                decoration: InputDecoration(
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Colors.grey, width: 2),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Colors.grey, width: 2),
                  ),
                  contentPadding: EdgeInsets.symmetric(horizontal: 30),
                  hintText: "Код",
                  counterText: "2:00",
                  helperText: "Маған код келмеді",
                  counterStyle: TextStyle(
                    fontSize: 15,
                    color: Color.fromARGB(255, 23, 97, 225),
                  ),
                  helperStyle: TextStyle(
                    color: Color.fromARGB(255, 23, 97, 225),
                    fontSize: 15,
                  ),
                  hintStyle: TextStyle(color: Colors.grey),
                  border: InputBorder.none,
                ),
              ),
            ),
            SizedBox(height: 60),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Container(
                  width: 180,
                  height: 45,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Text(
                      "Отмена",
                      style: TextStyle(
                        color: Color.fromARGB(255, 23, 97, 225),
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      side: BorderSide(
                        color: Color.fromARGB(255, 23, 97, 225),
                        width: 2,
                      ),
                    ),
                  ),
                ),
                Container(
                  width: 180,
                  height: 45,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pushNamed(context, "/homepage");
                    },
                    child: Text(
                      "Растау",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 23, 97, 225),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CircleAvatar(
                      radius: 25,
                      backgroundImage: AssetImage("images/image.png"),
                    ),
                    Row(
                      children: [
                        Icon(Icons.notifications_none, size: 33),
                        SizedBox(width: 12),
                        Icon(Icons.tune, size: 33),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 30),
                TextField(
                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 30,
                      vertical: 15,
                    ),
                    hintText: "Іздеу",
                    hintStyle: TextStyle(color: Colors.grey, fontSize: 20),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide(color: Colors.grey, width: 2),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide(color: Colors.grey, width: 2),
                    ),
                    suffixIcon: Padding(
                      padding: EdgeInsets.only(right: 25),
                      child: Icon(Icons.search, size: 35),
                    ),
                  ),
                ),
                SizedBox(height: 30),
                ProductCard(),
                SizedBox(height: 10),
                ProductCard(),
                SizedBox(height: 10),
                ProductCard(),
                SizedBox(height: 10),
                ProductCard(),
                SizedBox(height: 10),
                ProductCard(),
                SizedBox(height: 10),
                ProductCard(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => ToyDetailPage()),
        );
      },
      child: Container(
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(15),
            bottomRight: Radius.circular(15),
          ),
          border: Border.all(
            color: const Color.fromARGB(255, 230, 230, 230),
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade300,
              blurRadius: 5,
              spreadRadius: 2,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 130,
              height: 130,
              child: Image.asset("images/toys.png", fit: BoxFit.cover),
            ),
            SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Ойыншықтың аты",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  SizedBox(height: 4),
                  Text("#001", style: TextStyle(fontSize: 18)),
                  SizedBox(height: 4),
                  Text(
                    "₸ 2560",
                    style: TextStyle(
                      color: Color.fromARGB(255, 23, 97, 225),
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "356 сатылды",
                    style: TextStyle(
                      color: const Color.fromARGB(255, 72, 72, 72),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              margin: EdgeInsets.only(top: 50),
              child: CircleAvatar(
                backgroundColor: Color.fromARGB(255, 23, 97, 225),
                radius: 25,
                child: Icon(Icons.add, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ToyDetailPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          "Ойыншықтың аты",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
        ),
        backgroundColor: Color.fromARGB(255, 23, 97, 225),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 20),
            child: IconButton(
              icon: Icon(Icons.shopping_cart, color: Colors.white, size: 30),
              onPressed: () {
                print("Cart icon clicked!");
              },
            ),
          ),
        ],
        leading: IconButton(
          icon: Icon(Icons.chevron_left, color: Colors.white, size: 40),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 300,
                    height: 300,
                    child: Image.asset("images/toys.png", fit: BoxFit.cover),
                  ),
                  SizedBox(width: 30),
                  Icon(
                    Icons.chevron_right,
                    color: Color.fromARGB(255, 23, 97, 225),
                    size: 40,
                  ),
                ],
              ),
              Text(
                "Ойыншықтың аты",
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),
              Text(
                "#001",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Text(
                "₸ 2560",
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 23, 97, 225),
                ),
              ),
              Text(
                "356 сатылды",
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: const Color.fromARGB(255, 72, 72, 72),
                ),
              ),
              SizedBox(height: 15),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color.fromARGB(255, 23, 97, 225),
                ),
                child: Text(
                  "Себетке қосу",
                  style: TextStyle(color: Colors.white, fontSize: 17),
                ),
              ),
              SizedBox(height: 15),
              Text(
                "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam.",
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class images extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    AssetImage assetName = AssetImage("images/logo.png");
    Image image = Image(image: assetName);
    return Container(child: image, width: 300, height: 160);
  }
}

class image extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    AssetImage assetName = AssetImage("images/logo.png");
    Image image = Image(image: assetName);
    return Container(child: image, width: 200, height: 160);
  }
}
