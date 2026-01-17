import 'package:flutter/material.dart';
import 'package:http/http.dart' as http; // Library to make HTTP requests
import 'dart:convert'; // Library to decode JSON

// Step 1: Create a StatefulWidget to handle dynamic API data
class ApiDemoScreen extends StatefulWidget {
  const ApiDemoScreen({super.key});

  @override
  State<ApiDemoScreen> createState() => _ApiDemoScreenState();
}

class _ApiDemoScreenState extends State<ApiDemoScreen> {
  // Step 2: Variable to store the API data (tip)
  String tip = 'Loading...'; // Initial text shown before fetching data

  @override
  void initState() {
    super.initState();
    // Step 3: Fetch data from API when screen is first created
    fetchTip();
  }

  // Step 4: Function to fetch API data
  Future<void> fetchTip() async {
    try {
      // Make GET request to a simple public API that returns a list of quotes
      final response = await http.get(
        Uri.parse('https://type.fit/api/quotes'), // free API with quotes
      );

      // Step 5: Check if request was successful
      if (response.statusCode == 200) {
        // Decode JSON response into a List
        final List data = json.decode(response.body);

        // Step 6: Pick a random quote
        data.shuffle(); // shuffle the list
        final quote = data[0]; // take the first item after shuffle

        // Step 7: Update the state with the fetched tip
        setState(() {
          tip = quote['text'] ?? 'No tip available'; // use 'text' key
        });
      } else {
        // If server returns error, show message
        setState(() {
          tip = 'Failed to fetch tip';
        });
      }
    } catch (e) {
      // Handle network or decoding errors
      setState(() {
        tip = 'Error: $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Step 8: AppBar with title
      appBar: AppBar(title: const Text('Learning Tip'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Step 9: Display the API data in a styled container
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.indigo[50], // light background color
                borderRadius: BorderRadius.circular(12), // rounded corners
              ),
              child: Text(
                tip, // Show the tip fetched from API
                style: const TextStyle(
                  fontSize: 16,
                  height: 1.5, // line spacing for readability
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Step 10: Button to fetch a new tip from API
            ElevatedButton.icon(
              onPressed: fetchTip, // call fetchTip function when pressed
              icon: const Icon(Icons.refresh),
              label: const Text('Get New Tip'),
            ),
          ],
        ),
      ),
    );
  }
}
