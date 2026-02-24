import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/' : (context) => WelcomeScreen(),
        '/home' : (context) => HomePage(),
        '/book-details' : (context) => DetailScreen(),
        '/payment-screen' : (context) => PaymentScreen(),
      },
    );
  }
}

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController username = TextEditingController();

    return Scaffold(
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 50,),
            Image.asset('assets/BooksStartPageIcon.png',
            height: 300,
            width: 300,),
            SizedBox(height: 20,),
            Text('Welcome to Book Store'),
            SizedBox(height: 20,),
            TextField(
              controller: username,
              textAlign: TextAlign.center,
              decoration: InputDecoration(
                  hintText: 'Enter your name'
              ),
            ),
            SizedBox(height: 20,),
            ElevatedButton(
                onPressed: () {

                  Navigator.pushNamed(context, '/home', arguments: username.text);
                },
                child: Text('Visit'))
          ],
        ),
      ),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  TextEditingController searchController = TextEditingController();
  List<Map<String, String>> books = [
    {'image': 'assets/book1.jpg', 'name': 'Coffeehouse', 'price': '1500'},
    {'image': 'assets/book2.jpg', 'name': 'Taming Jaguar', 'price': '1500'},
    {'image': 'assets/book3.jpg', 'name': 'Jaguar Development with PowerBuilder 7', 'price': '1500'},
  ];

  List<Map<String, String>> filteredBooks = [];

  @override
  void initState() {
    super.initState();
    filteredBooks = books;
  }

  void filterBooks(String search) {
    setState(() {
      filteredBooks = books.where((book) {
        return book['name']!.toLowerCase().contains(search.toLowerCase());
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final String username = ModalRoute.of(context)?.settings.arguments as String? ?? "User";

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
          backgroundColor: Colors.blueGrey,
          title: Column(
            children: [
              Text('Book Store'),
              Align(
                alignment: AlignmentGeometry.topRight,
                child: Text(username),
              )
            ],
          )
      ),
      body: Center(
        child: Column(
            children: [
              Padding(
                  padding: const EdgeInsets.all(10),
                  child: TextField(
                    controller: searchController,
                    decoration: InputDecoration(
                      hintText: 'Search here',
                      prefixIcon: Icon(Icons.search),
                    ),
                    onChanged: filterBooks,
                  ),
              ),
              ListView.builder(
                  shrinkWrap: true,
                  itemCount: filteredBooks.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      leading: Image.asset(filteredBooks[index]['image']!),
                      title: Text('${filteredBooks[index]['name']!}', style: TextStyle(
                        color: Colors.lightBlue,
                        fontWeight: FontWeight.bold
                      ),),
                      subtitle: Text('Price: ₹${filteredBooks[index]['price']!}'),
                      onTap: () {
                        Navigator.pushNamed(context, '/book-details',
                            arguments: {
                              'book' : filteredBooks[index],
                              'username': username
                        });
                      },
                    );
                  }
              ),
            ],
        ),
      ),
    );
  }
}

class DetailScreen extends StatefulWidget {
  const DetailScreen({super.key});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {

  int counter = 0;
  double price = 0.00;

  @override
  Widget build(BuildContext context) {
    final Map<String, dynamic> arguments = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>;
    final String username = arguments['username'];
    final Map<String, String> book = arguments['book'];
    double bookPrice = double.parse(book['price'] ?? '0');

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.blueGrey,
        title: Column(
          children: [
            Text('Book Store'),
            Align(
              alignment: AlignmentGeometry.topRight,
              child: Text(username),
            ),
          ],
        ),
      ),
      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(book['name']!, textAlign: TextAlign.left,),

            SizedBox(height: 20,),
            Image.asset(book['image']!,
              width: 200,
              height: 200,
            ),
            SizedBox(height: 20,),
            Text('M.R.P: ₹${book['price']}'),
            SizedBox(height: 20,),
            Text('Price : ₹${price.toStringAsFixed(2)}'),
            SizedBox(height: 20,),
            Row(
              children: [
                ElevatedButton(onPressed: () {
                  if (counter > 0) {
                    setState(() {
                      counter--;
                      price = counter * bookPrice;
                    });
                  }
                },
                    child: Text('-')),
                ElevatedButton(onPressed: () {
                  Navigator.pushNamed(context, '/payment-screen',
                      arguments: {
                        'price' : price.toString(),
                        'username': username
                      });
                }, child: Text('Buy')),
                ElevatedButton(onPressed: () {
                  setState(() {
                    counter++;
                    price = counter * bookPrice;
                  });
                },
                    child: Text('+')),
              ],
            ),
            SizedBox(height: 30,),
            Text('About this item', style: TextStyle(fontWeight: FontWeight.bold),),
            SizedBox(height: 10,),
            Text('')
          ],
        ),
      ),
    );
  }
}

class PaymentScreen extends StatelessWidget {
  const PaymentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Map<String, dynamic> arguments = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>;
    final String username = arguments['username'];
    final String priceString = arguments['price'];

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.blueGrey,
        title: Column(
          children: [
            Text('Book Store'),
            Align(
              alignment: AlignmentGeometry.topRight,
              child: Text(username),
            ),
          ],
        ),
      ),

      body: Center(
        child: Column(
          children: [
            SizedBox(height: 50,),
            Text('Pay Using UPI ₹${priceString}'),
            SizedBox(height: 30,),
            ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).
                  showSnackBar(SnackBar(
                      content: Text('Thanks for the payment of ₹${priceString},'
                          ' your request has been processed')));
                },
                child: Text('Paytm'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple,
                foregroundColor: Colors.white,
            ),),
            SizedBox(height: 30,),
            ElevatedButton(
              onPressed: () {},
              child: Text('PhonePe'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple,
                foregroundColor: Colors.white,
              ),),
            SizedBox(height: 30,),
            ElevatedButton(
              onPressed: () {},
              child: Text('GooglePay'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple,
                foregroundColor: Colors.white,
              ),),
            SizedBox(height: 60,),
            ElevatedButton(onPressed: () {
              Navigator.push(context,
              MaterialPageRoute(builder: (context) => HomePage()));
            },
              child: Text('Home'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: Colors.black,
            ))
          ],
        ),
      ),
    );
  }
}
