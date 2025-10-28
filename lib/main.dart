import 'package:flutter/material.dart';

void main() {
  runApp(const MovieBookingApp());
}

class MovieBookingApp extends StatelessWidget {
  const MovieBookingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Movie Booking App',
      theme: ThemeData(primarySwatch: Colors.red),
      initialRoute: '/',
      routes: {
        '/': (_) => const SplashScreen(),
        '/login': (_) => LoginScreen(),
        '/home': (_) => HomeScreen(),
        '/movie_detail': (_) => MovieDetailScreen(),
        '/showtimes': (_) => ShowtimesScreen(),
        '/seat_selection': (_) => SeatSelectionScreen(),
        '/payment': (_) => PaymentScreen(),
        '/confirmation': (_) => BookingConfirmationScreen(),
        '/tickets': (_) => TicketsScreen(),
        '/profile': (_) => ProfileScreen(),
        '/edit_profile': (_) => EditProfileScreen(),
      },
    );
  }
}

// --- 1. Splash Screen ---
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});
  @override
  Widget build(BuildContext context) {
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pushReplacementNamed(context, '/login');
    });

    return const Scaffold(
      body: Center(
        child: Text(
          'Movie Booking App',
          style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

// --- 2. Login Screen ---
class LoginScreen extends StatelessWidget {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  void _login(BuildContext context) {
    Navigator.pushReplacementNamed(context, '/home');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: emailController,
              decoration: const InputDecoration(labelText: 'Email'),
            ),
            TextField(
              controller: passwordController,
              decoration: const InputDecoration(labelText: 'Password'),
              obscureText: true,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => _login(context),
              child: const Text('Login'),
            ),
            TextButton(
              onPressed: () => Navigator.pushNamed(context, '/home'),
              child: const Text('Skip Login'),
            ),
          ],
        ),
      ),
    );
  }
}

// --- 3. Home Screen ---
class HomeScreen extends StatelessWidget {
  final List<Movie> movies = [
    Movie(
      id: 1,
      title: 'Avengers: Endgame',
      description:
          'Earth’s mightiest heroes must come together once more to undo Thanos’ destruction.',
      posterUrl:
          'https://upload.wikimedia.org/wikipedia/en/0/0d/Avengers_Endgame_poster.jpg',
    ),
    Movie(
      id: 2,
      title: 'Interstellar',
      description:
          'A team of explorers travels through a wormhole in space to ensure humanity’s survival.',
      posterUrl:
          'https://upload.wikimedia.org/wikipedia/en/b/bc/Interstellar_film_poster.jpg',
    ),
    Movie(
      id: 3,
      title: 'Joker',
      description:
          'A mentally troubled comedian embarks on a downward spiral into madness.',
      posterUrl:
          'https://upload.wikimedia.org/wikipedia/en/e/e1/Joker_%282019_film%29_poster.jpg',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Now Showing'),
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () => Navigator.pushNamed(context, '/profile'),
          ),
          IconButton(
            icon: const Icon(Icons.movie),
            onPressed: () => Navigator.pushNamed(context, '/tickets'),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: movies.length,
        itemBuilder: (_, i) {
          final movie = movies[i];
          return ListTile(
            leading: Image.network(
              movie.posterUrl,
              width: 50,
              fit: BoxFit.cover,
            ),
            title: Text(movie.title),
            subtitle: Text(movie.description),
            trailing: const Icon(Icons.arrow_forward),
            onTap: () =>
                Navigator.pushNamed(context, '/movie_detail', arguments: movie),
          );
        },
      ),
    );
  }
}

// --- Movie Model ---
class Movie {
  final int id;
  final String title;
  final String description;
  final String posterUrl;
  Movie({
    required this.id,
    required this.title,
    required this.description,
    required this.posterUrl,
  });
}

// --- 4. Movie Detail Screen ---
class MovieDetailScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final Movie movie = ModalRoute.of(context)!.settings.arguments as Movie;

    return Scaffold(
      appBar: AppBar(title: Text(movie.title)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(
                movie.posterUrl,
                height: 300,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              movie.title,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(movie.description, style: const TextStyle(fontSize: 16)),
            const Spacer(),
            Center(
              child: ElevatedButton(
                onPressed: () => Navigator.pushNamed(
                  context,
                  '/showtimes',
                  arguments: movie,
                ),
                child: const Text('View Showtimes'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// --- 5. Showtimes ---
class ShowtimesScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final Movie movie = ModalRoute.of(context)!.settings.arguments as Movie;
    final showtimes = ['10:00 AM', '1:00 PM', '4:00 PM', '7:00 PM', '10:00 PM'];

    return Scaffold(
      appBar: AppBar(title: Text('Showtimes - ${movie.title}')),
      body: ListView.builder(
        itemCount: showtimes.length,
        itemBuilder: (_, i) {
          final time = showtimes[i];
          return ListTile(
            title: Text(time),
            trailing: const Icon(Icons.arrow_forward),
            onTap: () => Navigator.pushNamed(
              context,
              '/seat_selection',
              arguments: {'movie': movie, 'time': time},
            ),
          );
        },
      ),
    );
  }
}

// --- 6. Seat Selection ---
class SeatSelectionScreen extends StatefulWidget {
  @override
  _SeatSelectionScreenState createState() => _SeatSelectionScreenState();
}

class _SeatSelectionScreenState extends State<SeatSelectionScreen> {
  static const rows = 5;
  static const cols = 8;
  Set<String> selectedSeats = {};
  Set<String> bookedSeats = {'1_3', '2_4', '3_5'};

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as Map;
    final Movie movie = args['movie'];
    final String time = args['time'];

    return Scaffold(
      appBar: AppBar(title: Text('Select Seats - ${movie.title}')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text('Showtime: $time', style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 16),
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: cols,
                  childAspectRatio: 1.2,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                ),
                itemCount: rows * cols,
                itemBuilder: (_, index) {
                  final row = index ~/ cols + 1;
                  final col = index % cols + 1;
                  final seatId = '${row}_$col';
                  final isBooked = bookedSeats.contains(seatId);
                  final isSelected = selectedSeats.contains(seatId);

                  return GestureDetector(
                    onTap: isBooked
                        ? null
                        : () {
                            setState(() {
                              isSelected
                                  ? selectedSeats.remove(seatId)
                                  : selectedSeats.add(seatId);
                            });
                          },
                    child: Container(
                      decoration: BoxDecoration(
                        color: isBooked
                            ? Colors.grey
                            : isSelected
                            ? Colors.green
                            : Colors.white,
                        border: Border.all(color: Colors.black),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Center(child: Text('R$row-C$col')),
                    ),
                  );
                },
              ),
            ),
            ElevatedButton(
              onPressed: selectedSeats.isEmpty
                  ? null
                  : () {
                      Navigator.pushNamed(
                        context,
                        '/payment',
                        arguments: {
                          'movie': movie,
                          'time': time,
                          'seats': selectedSeats.toList(),
                        },
                      );
                    },
              child: Text('Proceed to Payment (${selectedSeats.length} seats)'),
            ),
          ],
        ),
      ),
    );
  }
}

// --- 7. Payment ---
class PaymentScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as Map;
    final Movie movie = args['movie'];
    final String time = args['time'];
    final List<String> seats = args['seats'];

    return Scaffold(
      appBar: AppBar(title: const Text('Payment')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Movie: ${movie.title}', style: const TextStyle(fontSize: 18)),
            Text('Showtime: $time'),
            Text('Seats: ${seats.join(', ')}'),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  '/confirmation',
                  (route) => false,
                  arguments: {'movie': movie, 'time': time, 'seats': seats},
                );
              },
              child: Text('Pay \$${seats.length * 10}'),
            ),
          ],
        ),
      ),
    );
  }
}
// --- 8. Booking Confirmation ---
class BookingConfirmationScreen extends StatelessWidget {
  const BookingConfirmationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as Map;
    final Movie movie = args['movie'];
    final String time = args['time'];
    final List<String> seats = args['seats'];

    return Scaffold(
      appBar: AppBar(title: const Text('Booking Confirmation')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Icon(Icons.check_circle, color: Colors.green, size: 100),
            const SizedBox(height: 16),
            const Text(
              'Booking Confirmed!',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Text('Movie: ${movie.title}'),
            Text('Showtime: $time'),
            Text('Seats: ${seats.join(', ')}'),
            const Spacer(),
            ElevatedButton(
              onPressed: () => Navigator.pushNamedAndRemoveUntil(
                context,
                '/tickets',
                (route) => false,
              ),
              child: const Text('View Tickets'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => Navigator.pushNamedAndRemoveUntil(
                context,
                '/home',
                (route) => false,
              ),
              child: const Text('Back to Home'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
              ),
              onPressed: () {
                // ✅ Go back to login page and clear all previous routes
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  '/login',
                  (route) => false,
                );
              },
              child: const Text(
                'Logout & Back to Login',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
// --- 9. Tickets ---
class TicketsScreen extends StatelessWidget {
  final List<Map<String, dynamic>> tickets = [
    {
      'movie': 'Avengers: Endgame',
      'time': '7:00 PM',
      'seats': ['R1-C1', 'R1-C2'],
      'bookingId': 'ABC123',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Tickets')),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: tickets.length,
              itemBuilder: (_, i) {
                final ticket = tickets[i];
                return Card(
                  margin: const EdgeInsets.all(8),
                  child: ListTile(
                    title: Text(ticket['movie']),
                    subtitle: Text(
                      'Showtime: ${ticket['time']}\nSeats: ${ticket['seats'].join(', ')}',
                    ),
                    trailing: Text(ticket['bookingId']),
                  ),
                );
              },
            ),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pushNamedAndRemoveUntil(
              context,
              '/home',
              (route) => false,
            ),
            child: const Text('Back to Home'),
          ),
        ],
      ),
    );
  }
}

// --- 10. Profile Screen ---
class ProfileScreen extends StatefulWidget {
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String userName = 'John Doe';
  String userEmail = 'johndoe@email.com';
  String membership = 'Gold Member';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        actions: [
          IconButton(
            icon: const Icon(Icons.home),
            tooltip: 'Back to Home',
            onPressed: () {
              Navigator.pushNamedAndRemoveUntil(
                context,
                '/home',
                (route) => false,
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 20),
            const CircleAvatar(
              radius: 60,
              backgroundImage: NetworkImage(
                'https://cdn-icons-png.flaticon.com/512/3135/3135715.png',
              ),
            ),
            const SizedBox(height: 20),
            Text(
              userName,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(userEmail),
            const SizedBox(height: 8),
            Chip(
              label: Text(
                membership,
                style: const TextStyle(color: Colors.white),
              ),
              backgroundColor: Colors.red,
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              icon: const Icon(Icons.edit),
              label: const Text('Edit Profile'),
              onPressed: () async {
                final updated = await Navigator.pushNamed(
                  context,
                  '/edit_profile',
                  arguments: {
                    'name': userName,
                    'email': userEmail,
                    'membership': membership,
                  },
                );
                if (updated != null && updated is Map) {
                  setState(() {
                    userName = updated['name'];
                    userEmail = updated['email'];
                    membership = updated['membership'];
                  });
                }
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              icon: const Icon(Icons.home),
              label: const Text('Back to Home'),
              onPressed: () {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  '/home',
                  (route) => false,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
// --- 11. Edit Profile Screen ---
class EditProfileScreen extends StatefulWidget {
  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController nameController;
  late TextEditingController emailController;
  String selectedMembership = 'Gold Member';
  final memberships = ['Silver Member', 'Gold Member', 'Platinum Member'];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args = ModalRoute.of(context)!.settings.arguments as Map;
    nameController = TextEditingController(text: args['name']);
    emailController = TextEditingController(text: args['email']);
    selectedMembership = args['membership'];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Profile'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context); // Go back without saving
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: nameController,
                decoration: const InputDecoration(labelText: 'Full Name'),
                validator: (v) =>
                    v == null || v.isEmpty ? 'Enter your name' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: emailController,
                decoration: const InputDecoration(labelText: 'Email'),
                validator: (v) => v == null || !v.contains('@')
                    ? 'Enter a valid email'
                    : null,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: selectedMembership,
                decoration: const InputDecoration(labelText: 'Membership Level'),
                items: memberships
                    .map((m) => DropdownMenuItem(value: m, child: Text(m)))
                    .toList(),
                onChanged: (v) {
                  setState(() {
                    selectedMembership = v!;
                  });
                },
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    Navigator.pop(context, {
                      'name': nameController.text,
                      'email': emailController.text,
                      'membership': selectedMembership,
                    });
                  }
                },
                child: const Text('Save Changes'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
