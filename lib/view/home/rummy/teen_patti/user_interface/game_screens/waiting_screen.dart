import 'package:provider/provider.dart';
import '../../../../../../material_imports.dart';
import '../../view_model/service/room_timer_service.dart';

class WaitingScreenActivity extends StatelessWidget {
  final int playersJoined;
  const WaitingScreenActivity({super.key, required this.playersJoined});

  @override
  Widget build(BuildContext context) {
    return Consumer<RoomTimerProvider>(
        builder: (context, timerCon,_) {
          return Scaffold(
            backgroundColor: Colors.black,
            body: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(height: Sizes.screenHeight*0.05,),
                const CText("Waiting for other players to join the game"),
                ContBox(
                  height: Sizes.screenHeight*0.4,
                  width: Sizes.screenWidth,
                  color: Colors.black,
                  child: Image.asset('assets/teen_patti/waiting.gif'),
                ),
                ContBox(
                  padding:EdgeInsets.symmetric(horizontal: width*0.02) ,
                  height: 50,
                  color: Colors.black,
                  child: Row(
                    children: [
                      CText('Time left: ${timerCon.timeLeft}'),
                      Sizes.spaceW10,
                      Expanded(
                        child: LinearProgressIndicator(
                          value: timerCon.progress,
                          backgroundColor: Colors.grey[800],
                          color: Colors.blue,
                          borderRadius: BorderRadius.circular(5),
                          minHeight: 10,
                        ),
                      ),
                      Sizes.spaceW10,
                      CText('Players joined: $playersJoined'),
                    ],
                  ),
                ),
                SizedBox(height: Sizes.screenHeight*0.05,)
              ],
            ),

          );
        }
    );
  }
}