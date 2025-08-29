import 'package:flutter/material.dart';
import 'package:restaurant_app/widgets/custom_app_bar.dart';



class TableReservation extends StatefulWidget {
  const TableReservation({super.key});

  @override
  State<TableReservation> createState() => _TableReservationState();
}

class _TableReservationState extends State<TableReservation> {
  int? selectedTable;
  final Map<int, Map<String, dynamic>> tableDetails = {
    1: {
      'description': 'Window view table for 2 persons',
      'facilities': ['Power outlet', 'Call button']
    },
    2: {
      'description': 'Central table for 4 persons',
      'facilities': ['Wheelchair accessible']
    },
    3: {
      'description': 'Quiet corner table for 2',
      'facilities': ['Reading light']
    },
    4: {
      'description': 'Bar counter seating',
      'facilities': ['USB charging']
    },
    5: {
      'description': 'VIP table with best view',
      'facilities': ['Private waiter', 'Tablet menu', 'Priority service'],
      'special': true
    },
    6: {
      'description': 'Family table for 6 persons',
      'facilities': ['High chairs available']
    },
    7: {
      'description': 'Standard table for 2',
      'facilities': []
    },
    8: {
      'description': 'Outdoor patio table',
      'facilities': ['Sun umbrella', 'Heater']
    },
    9: {
      'description': 'Chef\'s table',
      'facilities': ['Kitchen view', 'Special menu']
    },
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:CustomAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Main room section
            Align(
              child: Container(
                alignment: Alignment.center,
                width: 200,
                decoration: BoxDecoration(color: Colors.red,borderRadius: BorderRadius.circular(8)),
                child: const Text(
                  'Main room',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    
                  ),
                ),
              ),
            ),
            
            const SizedBox(height: 16),
            
            // Table grid
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 1,
              ),
              itemCount: 9,
              itemBuilder: (context, index) {
                final tableNumber = index + 1;
                final isSelected = selectedTable == tableNumber;
                // final isTable5 = tableNumber == 5;
                
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedTable = tableNumber;
                    });
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: isSelected ? Color(0xFFE04324) : 
                             Colors.grey[200],
                      borderRadius: BorderRadius.circular(8),
                      border: isSelected ? Border.all(
                        color: Color(0xFFE04324),
                        width: 2,
                      ) : null,
                    ),
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            '$tableNumber',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color:  Colors.black,
                            ),
                          ),
                          
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
            
            const Divider(height: 40),
            
            // Selected table details
            if (selectedTable != null) ...[
              Text(
                'Table $selectedTable Details',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              
              
              
              
              const SizedBox(height: 12),
              
              // Description
              Text(
                tableDetails[selectedTable]?['description'] ?? 'No description',
                style: const TextStyle(fontSize: 16),
              ),
              
              const SizedBox(height: 16),
              
              // Facilities
              const Text(
                'Facilities:',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              
              if ((tableDetails[selectedTable]?['facilities'] as List?)?.isEmpty ?? true)
                const Text('No special facilities'),
              
              ...((tableDetails[selectedTable]?['facilities'] as List?) ?? []).map(
  (facility) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 4.0),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.only(top: 4.0, right: 8.0),
          child: Icon(Icons.circle, size: 8),
        ),
        Expanded(child: Text(facility.toString())),
      ],
    ),
  ),
),
            
            // General facilities section
            const Text(
              'General Facilities',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildFacilityItem('Snack bar'),
                _buildFacilityItem('Toilet'),
                _buildFacilityItem('Bikes and Car Parking'),
                _buildFacilityItem('24/7 Water facility'),
              ],
            ),
            
            const Divider(height: 40),
            
            // Reserve button
            if (selectedTable != null)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    _showReservationDialog(context, selectedTable!);
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    backgroundColor: Colors.red,
                  ),
                  child: Text(
                    'Reserve Table $selectedTable',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
          ],
          ],
        ),
      ),
    );
  }

  Widget _buildFacilityItem(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 4.0, right: 8.0),
            child: Icon(Icons.circle, size: 8),
          ),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }

  void _showReservationDialog(BuildContext context, int tableNumber) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Reserve Table $tableNumber?'),
        content: Text(
            'Do you want to reserve ${tableDetails[tableNumber]?['description']}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Table $tableNumber reserved successfully!'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            child: const Text('Confirm'),
          ),
        ],
      ),
    );
  }
}