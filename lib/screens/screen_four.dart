import 'dart:async'; // Added for Timer

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ScreenFour extends StatefulWidget {
  const ScreenFour({super.key});

  @override
  State<ScreenFour> createState() => _ScreenFourState();
}

class _ScreenFourState extends State<ScreenFour> {
  late Timer _timer;
  DateTime _currentTime = DateTime.now();
  
  // Lista de países con sus zonas horarias
  final List<Map<String, dynamic>> _countries = [
    {'name': 'España', 'timezone': 'Europe/Madrid', 'flag': '🇪🇸'},
    {'name': 'México', 'timezone': 'America/Mexico_City', 'flag': '🇲🇽'},
    {'name': 'Argentina', 'timezone': 'America/Argentina/Buenos_Aires', 'flag': '🇦🇷'},
    {'name': 'Colombia', 'timezone': 'America/Bogota', 'flag': '🇨🇴'},
    {'name': 'Chile', 'timezone': 'America/Santiago', 'flag': '🇨🇱'},
    {'name': 'Perú', 'timezone': 'America/Lima', 'flag': '🇵🇪'},
    {'name': 'Venezuela', 'timezone': 'America/Caracas', 'flag': '🇻🇪'},
    {'name': 'Ecuador', 'timezone': 'America/Guayaquil', 'flag': '🇪🇨'},
    {'name': 'Bolivia', 'timezone': 'America/La_Paz', 'flag': '🇧🇴'},
    {'name': 'Uruguay', 'timezone': 'America/Montevideo', 'flag': '🇺🇾'},
    {'name': 'Paraguay', 'timezone': 'America/Asuncion', 'flag': '🇵🇾'},
    {'name': 'Brasil', 'timezone': 'America/Sao_Paulo', 'flag': '🇧🇷'},
    {'name': 'Estados Unidos (Nueva York)', 'timezone': 'America/New_York', 'flag': '🇺🇸'},
    {'name': 'Estados Unidos (Los Ángeles)', 'timezone': 'America/Los_Angeles', 'flag': '🇺🇸'},
    {'name': 'Canadá (Toronto)', 'timezone': 'America/Toronto', 'flag': '🇨🇦'},
    {'name': 'Reino Unido', 'timezone': 'Europe/London', 'flag': '🇬🇧'},
    {'name': 'Francia', 'timezone': 'Europe/Paris', 'flag': '🇫🇷'},
    {'name': 'Alemania', 'timezone': 'Europe/Berlin', 'flag': '🇩🇪'},
    {'name': 'Italia', 'timezone': 'Europe/Rome', 'flag': '🇮🇹'},
    {'name': 'Japón', 'timezone': 'Asia/Tokyo', 'flag': '🇯🇵'},
    {'name': 'China', 'timezone': 'Asia/Shanghai', 'flag': '🇨🇳'},
    {'name': 'Australia (Sídney)', 'timezone': 'Australia/Sydney', 'flag': '🇦🇺'},
    {'name': 'India', 'timezone': 'Asia/Kolkata', 'flag': '🇮🇳'},
    {'name': 'Rusia (Moscú)', 'timezone': 'Europe/Moscow', 'flag': '🇷🇺'},
    {'name': 'Sudáfrica', 'timezone': 'Africa/Johannesburg', 'flag': '🇿🇦'},
    {'name': 'Egipto', 'timezone': 'Africa/Cairo', 'flag': '🇪🇬'},
    {'name': 'Arabia Saudita', 'timezone': 'Asia/Riyadh', 'flag': '🇸🇦'},
    {'name': 'Corea del Sur', 'timezone': 'Asia/Seoul', 'flag': '🇰🇷'},
    {'name': 'Singapur', 'timezone': 'Asia/Singapore', 'flag': '🇸🇬'},
    {'name': 'Tailandia', 'timezone': 'Asia/Bangkok', 'flag': '🇹🇭'},
    {'name': 'Vietnam', 'timezone': 'Asia/Ho_Chi_Minh', 'flag': '🇻🇳'},
    {'name': 'Filipinas', 'timezone': 'Asia/Manila', 'flag': '🇵🇭'},
    {'name': 'Malasia', 'timezone': 'Asia/Kuala_Lumpur', 'flag': '🇲🇾'},
    {'name': 'Indonesia (Jakarta)', 'timezone': 'Asia/Jakarta', 'flag': '🇮🇩'},
    {'name': 'Nueva Zelanda', 'timezone': 'Pacific/Auckland', 'flag': '🇳🇿'},
    {'name': 'Hawaii', 'timezone': 'Pacific/Honolulu', 'flag': '🇺🇸'},
    {'name': 'Alaska', 'timezone': 'America/Anchorage', 'flag': '🇺🇸'},
  ];

  // Países seleccionados por defecto
  List<String> _selectedCountries = [
    'Europe/Madrid',
    'America/Mexico_City',
    'America/New_York',
    'Asia/Tokyo',
  ];

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _currentTime = DateTime.now();
      });
    });
  }

  String _getTimeForTimezone(String timezone) {
    try {
      final now = DateTime.now().toUtc();
      final tz = DateTime.now().timeZoneName;
      
      Map<String, int> timezoneOffsets = {
        'Europe/Madrid': 1,
        'America/Mexico_City': -6,
        'America/Argentina/Buenos_Aires': -3,
        'America/Bogota': -5,
        'America/Santiago': -3,
        'America/Lima': -5,
        'America/Caracas': -4,
        'America/Guayaquil': -5,
        'America/La_Paz': -4,
        'America/Montevideo': -3,
        'America/Asuncion': -3,
        'America/Sao_Paulo': -3,
        'America/New_York': -5,
        'America/Los_Angeles': -8,
        'America/Toronto': -5,
        'Europe/London': 0,
        'Europe/Paris': 1,
        'Europe/Berlin': 1,
        'Europe/Rome': 1,
        'Asia/Tokyo': 9,
        'Asia/Shanghai': 8,
        'Australia/Sydney': 10,
        'Asia/Kolkata': 5,
        'Europe/Moscow': 3,
        'Africa/Johannesburg': 2,
        'Africa/Cairo': 2,
        'Asia/Riyadh': 3,
        'Asia/Seoul': 9,
        'Asia/Singapore': 8,
        'Asia/Bangkok': 7,
        'Asia/Ho_Chi_Minh': 7,
        'Asia/Manila': 8,
        'Asia/Kuala_Lumpur': 8,
        'Asia/Jakarta': 7,
        'Pacific/Auckland': 12,
        'Pacific/Honolulu': -10,
        'America/Anchorage': -9,
      };
      
      final offset = timezoneOffsets[timezone] ?? 0;
      final localTime = now.add(Duration(hours: offset));
      
      return DateFormat('HH:mm:ss').format(localTime);
    } catch (e) {
      return '--:--:--';
    }
  }

  String _getDateForTimezone(String timezone) {
    try {
      final now = DateTime.now().toUtc();
      
      Map<String, int> timezoneOffsets = {
        'Europe/Madrid': 1,
        'America/Mexico_City': -6,
        'America/Argentina/Buenos_Aires': -3,
        'America/Bogota': -5,
        'America/Santiago': -3,
        'America/Lima': -5,
        'America/Caracas': -4,
        'America/Guayaquil': -5,
        'America/La_Paz': -4,
        'America/Montevideo': -3,
        'America/Asuncion': -3,
        'America/Sao_Paulo': -3,
        'America/New_York': -5,
        'America/Los_Angeles': -8,
        'America/Toronto': -5,
        'Europe/London': 0,
        'Europe/Paris': 1,
        'Europe/Berlin': 1,
        'Europe/Rome': 1,
        'Asia/Tokyo': 9,
        'Asia/Shanghai': 8,
        'Australia/Sydney': 10,
        'Asia/Kolkata': 5,
        'Europe/Moscow': 3,
        'Africa/Johannesburg': 2,
        'Africa/Cairo': 2,
        'Asia/Riyadh': 3,
        'Asia/Seoul': 9,
        'Asia/Singapore': 8,
        'Asia/Bangkok': 7,
        'Asia/Ho_Chi_Minh': 7,
        'Asia/Manila': 8,
        'Asia/Kuala_Lumpur': 8,
        'Asia/Jakarta': 7,
        'Pacific/Auckland': 12,
        'Pacific/Honolulu': -10,
        'America/Anchorage': -9,
      };
      
      final offset = timezoneOffsets[timezone] ?? 0;
      final localTime = now.add(Duration(hours: offset));
      
      return DateFormat('dd/MM/yyyy').format(localTime);
    } catch (e) {
      return '--/--/----';
    }
  }

  void _toggleCountry(String timezone) {
    setState(() {
      if (_selectedCountries.contains(timezone)) {
        _selectedCountries.remove(timezone);
      } else {
        _selectedCountries.add(timezone);
      }
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('🌍 Reloj Mundial'),
        backgroundColor: Colors.blue[600],
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 10),
            child: ElevatedButton.icon(
              onPressed: () => _showCountrySelector(),
              icon: const Icon(Icons.add_location, color: Colors.white),
              label: const Text('Elegir Países', style: TextStyle(color: Colors.white)),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue[800],
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
          ),
        ],
      ),
      extendBodyBehindAppBar: true,
      body: Container(
        color: Colors.grey[100],
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 80),
              
              // Título principal
              const Text(
                '🌍 Reloj Mundial',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              
              const SizedBox(height: 10),
              
              // Hora local
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.blue[50],
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: Colors.blue[200]!),
                ),
                child: Text(
                  '🕐 Hora Local: ${DateFormat('HH:mm:ss').format(_currentTime)}',
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.black87,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              
              const SizedBox(height: 40),
              
              // Lista de países seleccionados
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: _selectedCountries.length,
                  itemBuilder: (context, index) {
                    final timezone = _selectedCountries[index];
                    final country = _countries.firstWhere(
                      (c) => c['timezone'] == timezone,
                      orElse: () => {'name': 'Desconocido', 'flag': '🏳️'},
                    );
                    
                    return _buildCountryCard(country, timezone);
                  },
                ),
              ),
              
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCountryCard(Map<String, dynamic> country, String timezone) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: Colors.grey[300]!,
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 5,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            // Bandera
            Text(
              country['flag'],
              style: const TextStyle(fontSize: 40),
            ),
            
            const SizedBox(width: 20),
            
            // Información del país
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                                     Text(
                     country['name'],
                     style: const TextStyle(
                       fontSize: 18,
                       fontWeight: FontWeight.bold,
                       color: Colors.black87,
                     ),
                   ),
                   const SizedBox(height: 5),
                   Text(
                     _getDateForTimezone(timezone),
                     style: const TextStyle(
                       fontSize: 14,
                       color: Color.fromARGB(255, 255, 137, 137),
                     ),
                   ),
                ],
              ),
            ),
            
            // Hora
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                                 Text(
                   _getTimeForTimezone(timezone),
                   style: const TextStyle(
                     fontSize: 24,
                     fontWeight: FontWeight.bold,
                     color: Colors.black87,
                     fontFamily: 'monospace',
                   ),
                 ),
                 const SizedBox(height: 5),
                 Container(
                   padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                   decoration: BoxDecoration(
                     color: Colors.blue.shade100,
                     borderRadius: BorderRadius.circular(10),
                   ),
                   child: Text(
                     timezone.split('/').last.replaceAll('_', ' '),
                     style: const TextStyle(
                       fontSize: 12,
                       color: Colors.blue,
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

  void _showCountrySelector() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => StatefulBuilder(
        builder: (context, setModalState) => Container(
          height: MediaQuery.of(context).size.height * 0.7,
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Column(
            children: [
              Container(
                margin: const EdgeInsets.only(top: 10),
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Seleccionar Países',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: ListView.builder(
                  itemCount: _countries.length,
                  itemBuilder: (context, index) {
                    final country = _countries[index];
                    final isSelected = _selectedCountries.contains(country['timezone']);
                    
                    return ListTile(
                      leading: Text(
                        country['flag'],
                        style: const TextStyle(fontSize: 24),
                      ),
                      title: Text(country['name']),
                      subtitle: Text(country['timezone']),
                      trailing: Checkbox(
                        value: isSelected,
                        onChanged: (value) {
                          setState(() {
                            _toggleCountry(country['timezone']);
                          });
                          setModalState(() {});
                        },
                      ),
                      onTap: () {
                        setState(() {
                          _toggleCountry(country['timezone']);
                        });
                        setModalState(() {});
                      },
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(20),
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    'Cerrar',
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


