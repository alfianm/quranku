import 'dart:math' show pi;
import 'package:flutter/material.dart';
import 'package:flutter_qiblah/flutter_qiblah.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_fonts/google_fonts.dart';

const _teal = Color(0xFF144B50);
const _bg = Color(0xFFF5F5F8);
const _dark = Color(0xFF1E293B);
const _muted = Color(0xFF94A3B8);
const _gold = Color(0xFFD3A052);
const _border = Color(0xFFDDE3EA);

class QiblaScreen extends StatefulWidget {
  const QiblaScreen({super.key});

  @override
  State<QiblaScreen> createState() => _QiblaScreenState();
}

class _QiblaScreenState extends State<QiblaScreen> {
  final _deviceSupport = FlutterQiblah.androidDeviceSensorSupport();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      appBar: AppBar(
        backgroundColor: _bg,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: _dark, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text('Arah Qiblat', style: GoogleFonts.plusJakartaSans(fontSize: 20, fontWeight: FontWeight.w800, color: _dark)),
      ),
      body: FutureBuilder(
        future: _deviceSupport,
        builder: (_, AsyncSnapshot<bool?> snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator(color: _teal));
          }
          if (snapshot.hasError) {
            return _buildError('Terjadi kesalahan: ${snapshot.error}');
          }
          if (snapshot.data == true) {
            return const QiblaCompass();
          } else {
            return _buildError('Perangkat Anda tidak memiliki sensor kompas atau Anda menjalankannya di Web/Desktop.');
          }
        },
      ),
    );
  }

  Widget _buildError(String message) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 80, height: 80,
              decoration: BoxDecoration(color: Colors.red.withValues(alpha: 0.1), shape: BoxShape.circle),
              child: const Icon(Icons.explore_off_rounded, size: 40, color: Colors.red),
            ),
            const SizedBox(height: 24),
            Text('Kompas Tidak Tersedia', style: GoogleFonts.plusJakartaSans(fontSize: 20, fontWeight: FontWeight.w800, color: _dark)),
            const SizedBox(height: 12),
            Text(message, textAlign: TextAlign.center, style: GoogleFonts.plusJakartaSans(fontSize: 14, color: _muted, height: 1.5)),
          ],
        ),
      ),
    );
  }
}

class QiblaCompass extends StatefulWidget {
  const QiblaCompass({super.key});

  @override
  State<QiblaCompass> createState() => _QiblaCompassState();
}

class _QiblaCompassState extends State<QiblaCompass> {
  final _locationStreamController = Stream<LocationStatus>.multi((controller) {
    FlutterQiblah.checkLocationStatus().then((status) {
      if (!controller.isClosed) controller.add(status);
      FlutterQiblah.requestPermissions().then((_) {
        FlutterQiblah.checkLocationStatus().then((status2) {
          if (!controller.isClosed) controller.add(status2);
        });
      });
    });
  });

  @override
  void dispose() {
    FlutterQiblah().dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: _locationStreamController,
      builder: (_, AsyncSnapshot<LocationStatus> snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator(color: _teal));
        }
        
        if (snapshot.data!.enabled == true && snapshot.data!.status == LocationPermission.denied) {
          return Center(
            child: Text(
              'Izin lokasi ditolak. Qiblat membutuhkan lokasi untuk akurasi.',
              textAlign: TextAlign.center,
              style: GoogleFonts.plusJakartaSans(color: _muted),
            ),
          );
        }

        return StreamBuilder(
          stream: FlutterQiblah.qiblahStream,
          builder: (_, AsyncSnapshot<QiblahDirection> qiblahSnapshot) {
            if (qiblahSnapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator(color: _teal));
            }

            final qiblahDirection = qiblahSnapshot.data!;
            // Calculate rotation for compass background and the needle
            final compassAngle = -1 * (qiblahDirection.direction * (pi / 180));
            
            // Wait, usually the needle points to qiblah, so it should be rotated by qiblahAngle + compassAngle?
            // Wait, qiblahDirection.qiblah is the absolute angle of qibla from north.
            // But we want the needle to point to qibla, so we just rotate the needle by -direction + qiblah offset?
            // Actually, `qiblahDirection.qiblah` returned by the plugin is already the angle from north to qibla.
            // If we rotate the compass background by `-direction`, north is up.
            // If we rotate the needle by `(qiblah - direction)`, it points to Qibla relative to screen top.

            final needleRotation = (qiblahDirection.qiblah - qiblahDirection.direction) * (pi / 180);

            // Is it pointing towards qibla? (Allowing a 5-degree margin of error)
            final isPointingQibla = (qiblahDirection.qiblah - qiblahDirection.direction).abs() < 5 || 
                                    (qiblahDirection.qiblah - qiblahDirection.direction).abs() > 355;

            return Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      isPointingQibla ? 'Anda menghadap Kiblat!' : 'Putar perangkat Anda',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: isPointingQibla ? _teal : _dark,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${qiblahDirection.qiblah.toInt()}° dari Utara',
                      style: GoogleFonts.plusJakartaSans(fontSize: 14, fontWeight: FontWeight.w600, color: _muted),
                    ),
                    const SizedBox(height: 64),
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        // Compass Background
                        Transform.rotate(
                          angle: compassAngle,
                          child: Container(
                            width: 300,
                            height: 300,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white,
                              boxShadow: [
                                BoxShadow(color: _teal.withValues(alpha: 0.1), blurRadius: 40, offset: const Offset(0, 10)),
                              ],
                              border: Border.all(color: _border, width: 2),
                            ),
                            child: Stack(
                              children: [
                                _buildDirectionLabel('U', Alignment.topCenter),
                                _buildDirectionLabel('S', Alignment.bottomCenter),
                                _buildDirectionLabel('T', Alignment.centerRight),
                                _buildDirectionLabel('B', Alignment.centerLeft),
                              ],
                            ),
                          ),
                        ),
                        
                        // Qibla Needle
                        AnimatedRotation(
                          turns: needleRotation / (2 * pi),
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeOut,
                          child: SizedBox(
                            width: 250,
                            height: 250,
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                // Center dot
                                Container(width: 24, height: 24, decoration: const BoxDecoration(color: _teal, shape: BoxShape.circle)),
                                Container(width: 12, height: 12, decoration: const BoxDecoration(color: _gold, shape: BoxShape.circle)),
                                // Needle
                                Positioned(
                                  top: 10,
                                  child: Image.asset('assets/images/kaaba.png', width: 60, height: 60,
                                    errorBuilder: (_, __, ___) => const Icon(Icons.explore, size: 60, color: _teal),
                                  ),
                                ),
                                Positioned(
                                  top: 60,
                                  child: Container(
                                    width: 4, height: 65,
                                    decoration: BoxDecoration(
                                      color: _teal,
                                      borderRadius: BorderRadius.circular(2),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 64),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      decoration: BoxDecoration(color: isPointingQibla ? _teal.withValues(alpha: 0.1) : Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: isPointingQibla ? _teal.withValues(alpha: 0.3) : _border)),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(isPointingQibla ? Icons.check_circle_rounded : Icons.info_outline_rounded, color: isPointingQibla ? _teal : _muted, size: 20),
                          const SizedBox(width: 12),
                          Text('Jauhkan dari benda magnetik', style: GoogleFonts.plusJakartaSans(fontSize: 13, fontWeight: FontWeight.w600, color: isPointingQibla ? _teal : _muted)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildDirectionLabel(String label, Alignment alignment) {
    return Align(
      alignment: alignment,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Text(
          label,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 20,
            fontWeight: FontWeight.w800,
            color: label == 'U' ? Colors.red : _muted,
          ),
        ),
      ),
    );
  }
}
