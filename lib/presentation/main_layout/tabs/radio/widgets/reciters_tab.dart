import 'dart:developer';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:just_audio/just_audio.dart';
import 'package:islami/presentation/main_layout/tabs/radio/data/model/reciters_model/reciters_response.dart';
import 'package:islami/presentation/main_layout/tabs/radio/presentation/view_model/reciters_view_model/reciters_view_model.dart';
import 'card_radio.dart';

class RecitersTab extends StatefulWidget {
  const RecitersTab({super.key, this.currentSurah = 1});

  final int currentSurah;

  @override
  State<RecitersTab> createState() => _RecitersTabState();
}

class _RecitersTabState extends State<RecitersTab> {
  late AudioPlayer player;
  int? currentIndex;
  bool isNotMute = true;
  bool hasInternet = true;

  @override
  void initState() {
    super.initState();
    player = AudioPlayer();


    player.playerStateStream.listen((state) {
      if (!mounted) return;
      if (state.processingState == ProcessingState.completed) {
        setState(() {
          currentIndex = null;
        });
      }
    });

    Connectivity().onConnectivityChanged.listen((List<ConnectivityResult> results) {

      bool connected = results.any((r) => r != ConnectivityResult.none);
      setState(() {
        hasInternet = connected;
      });

      if (!hasInternet) {
        player.stop();
        Fluttertoast.showToast(
          msg: "تم إيقاف التشغيل بسبب انقطاع الإنترنت",
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.orange,
        );
      } else {

        if (!mounted) return;
        BlocProvider.of<RecitersCubit>(context).getReciters();
      }
    });


    player.playbackEventStream.listen((event) {}, onError: (Object e, StackTrace st) {
      if (!mounted) return;
      Fluttertoast.showToast(
        msg: "خطأ أثناء التشغيل: $e",
        gravity: ToastGravity.BOTTOM,
        backgroundColor: Colors.red,
      );
    });

    if (mounted) {
      BlocProvider.of<RecitersCubit>(context).getReciters();
    }
  }

  @override
  void dispose() {
    player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<RecitersCubit, RecitersState>(
      listener: (context, state) {
        if (!mounted) return;
        if (state is RecitersFailure) {
          Fluttertoast.showToast(
            msg: state.message,
            toastLength: Toast.LENGTH_SHORT,
            backgroundColor: Colors.red,
            gravity: ToastGravity.BOTTOM,
            fontSize: 20.sp,
          );
        }
      },
      builder: (context, state) {
        List<Reciters> reciters = [];
        if (state is RecitersSuccess) {
          reciters = state.recitersResponse.reciters ?? [];
        }
        if (state is RecitersLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (!hasInternet) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.wifi_off, size: 80, color: Colors.grey),
                SizedBox(height: 16.h),
                Text(
                  "لا يوجد اتصال بالإنترنت",
                  style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 16.h),
                ElevatedButton.icon(
                  onPressed: () async {
                    var result = await Connectivity().checkConnectivity();
                    if (!mounted) return;
                    if (result != ConnectivityResult.none) {
                      setState(() => hasInternet = true);
                      if (!mounted) return;
                      BlocProvider.of<RecitersCubit>(context).getReciters();
                    } else {
                      if (!mounted) return;
                      Fluttertoast.showToast(msg: "مازال لا يوجد إنترنت، حاول لاحقاً");
                    }
                  },
                  icon: const Icon(Icons.refresh),
                  label: const Text("إعادة المحاولة"),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          itemCount: reciters.length,
          itemBuilder: (context, index) => CardRadio(
            name: reciters[index].name ?? 'no name',
            isOff: currentIndex != index,
            isNotSilent: isNotMute,
            play: () async {
              try {
                if (!hasInternet) {
                  if (!mounted) return;
                  Fluttertoast.showToast(msg: "لا يوجد إنترنت");
                  return;
                }

                if (currentIndex != index) {
                  if (!mounted) return;
                  setState(() {
                    currentIndex = index;
                  });

                  final serverUrl = reciters[index].moshaf?.first.server;
                  if (serverUrl != null) {
                    final surahNumber = widget.currentSurah.toString().padLeft(3, '0');
                    await player.setUrl('$serverUrl/$surahNumber.mp3');
                    await player.play();
                  } else {
                    if (!mounted) return;
                    Fluttertoast.showToast(msg: "هذا القارئ لا يحتوي على ملفات صوتية.");
                  }
                } else {
                  await player.pause();
                  if (!mounted) return;
                  setState(() {
                    currentIndex = null;
                  });
                }
              } catch (e) {
                if (!mounted) return;
                Fluttertoast.showToast(msg: "خطأ أثناء التشغيل: $e");
              }
            },
            mute: () async {
              try {
                await player.setVolume(isNotMute ? 0 : 1);
                if (!mounted) return;
                setState(() {
                  isNotMute = !isNotMute;
                });
              } catch (e) {
                if (!mounted) return;
                log(e.toString());
                Fluttertoast.showToast(msg: "Mute error: $e");
              }
            },
          ),
        );
      },
    );
  }
}
