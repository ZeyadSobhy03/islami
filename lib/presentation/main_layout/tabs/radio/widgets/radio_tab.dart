
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:just_audio/just_audio.dart';
import 'package:islami/presentation/main_layout/tabs/radio/presentation/view_model/radio_view_model/radio_view_model.dart';
import 'package:islami/presentation/main_layout/tabs/radio/widgets/card_radio.dart';
import '../data/model/radio_model/radio_response.dart';

class RadioTabBar extends StatefulWidget {
  const RadioTabBar({super.key});

  @override
  State<RadioTabBar> createState() => _RadioTabBarState();
}

class _RadioTabBarState extends State<RadioTabBar> {
  late AudioPlayer player;
  int? selectedIndex;
  bool isNotMute = true;
  bool hasInternet = true;
  List<Radios> radios = [];

  @override
  void initState() {
    super.initState();
    player = AudioPlayer();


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
        BlocProvider.of<RadioCubit>(context).getRadio();
      }
    });



    player.playbackEventStream.listen((event) {},
        onError: (Object e, StackTrace st) {
          Fluttertoast.showToast(
            msg: "فشل التشغيل: $e",
            gravity: ToastGravity.BOTTOM,
            backgroundColor: Colors.red,
          );
        });


    BlocProvider.of<RadioCubit>(context).getRadio();
  }

  @override
  void dispose() {
    player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<RadioCubit, RadioState>(
      listener: (context, state) {
        if (state is RadioFailure) {
          Fluttertoast.showToast(
            msg: state.message,
            fontSize: 20.sp,
            gravity: ToastGravity.BOTTOM,
            backgroundColor: Colors.red,
            toastLength: Toast.LENGTH_SHORT,
          );
        } else if (state is RadioSuccess) {
          radios = state.radioResponse.radios ?? [];
        }
      },
      builder: (context, state) {
        if (!hasInternet) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.wifi_off, size: 80, color: Colors.grey),
                SizedBox(height: 16.h),
                Text(
                  " تأكد من اتصالك بالإنترنت",
                  style: TextStyle(
                      fontSize: 18.sp, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          );
        }

        if (state is RadioLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (radios.isEmpty) {
          return const SizedBox.shrink();
        }

        return ListView.builder(
          itemCount: radios.length,
          itemBuilder: (context, index) => CardRadio(
            name: radios[index].name ?? 'no name',
            isOff: selectedIndex != index,
            isNotSilent: isNotMute,
            play: () async {
              try {
                if (!hasInternet) {
                  Fluttertoast.showToast(
                      msg: "    لا يوجد اتصال بالإنترنت",);
                  return;
                }

                if (selectedIndex != index) {
                  setState(() => selectedIndex = index);
                  await player.setUrl(radios[index].url ?? '');
                  await player.play();
                } else {
                  await player.pause();
                  setState(() => selectedIndex = null);
                }
              } catch (e) {
                Fluttertoast.showToast(msg: "Error: $e");
              }
            },
            mute: () async {
              try {
                await player.setVolume(isNotMute ? 0 : 1);
                setState(() => isNotMute = !isNotMute);
              } catch (e) {
                Fluttertoast.showToast(msg: "Mute error: $e");
              }
            },
          ),
        );
      },
    );
  }
}
