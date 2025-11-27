import 'package:flutter/material.dart';
import 'package:flame/game.dart';
import 'package:ludo_assignment/views/ludo/ludo.dart';
import 'package:provider/provider.dart';
import '../../provider/ludo_provider.dart';
import '../../helper/shared_prefs.dart';

class LudoBoardScreen extends StatefulWidget {
  final String gameRoomId;
  final Map<String, dynamic> opponentData;

  const LudoBoardScreen({
    super.key,
    required this.gameRoomId,
    required this.opponentData,
  });

  @override
  State<LudoBoardScreen> createState() => _LudoBoardScreenState();
}

class _LudoBoardScreenState extends State<LudoBoardScreen> {
  late Ludo ludoGame;

  @override
  void initState() {
    super.initState();
    String myId = SharedPrefs.prefs?.getString(SharedPrefs.userId) ?? "";
    
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<LudoProvider>(context, listen: false).initGame(widget.gameRoomId, myId);
    });

    ludoGame = Ludo(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF1e3c72),
              Color(0xFF2a5298),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Top Section - Opponent Info with Dice
              _buildTopPlayerSection(),
              
              SizedBox(height: 16),
              
              // ONLY Game Board with Orange Border
              Expanded(
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: AspectRatio(
                      aspectRatio: 1,
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: Colors.orange, width: 8),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.3),
                              blurRadius: 20,
                              spreadRadius: 5,
                            ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: GameWidget(game: ludoGame, ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              
              SizedBox(height: 16),
              
              // Bottom Section - My Info with Dice
              _buildBottomPlayerSection(),
              
              // Emoji Bar
              _buildEmojiBar(),
              
              SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopPlayerSection() {
    return Consumer<LudoProvider>(
      builder: (context, provider, _) {
        bool isOpponentTurn = !provider.isMyTurn;
        
        return Container(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Coins & Trophy (Left Side)
              Row(
                children: [
                  Icon(Icons.emoji_events, color: Colors.amber, size: 28),
                  SizedBox(width: 8),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade700,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.monetization_on, color: Colors.amber, size: 18),
                        SizedBox(width: 4),
                        Text('350', style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                ],
              ),
              
              // Opponent Dice (Center)
              _buildDice(provider.diceValue, isOpponentTurn, false),
              
              // Opponent Profile (Right Side)
              Container(
                padding: EdgeInsets.all(3),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isOpponentTurn ? Colors.green : Colors.white54,
                    width: 3,
                  ),
                ),
                child: Column(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        widget.opponentData['image'] ?? 'https://via.placeholder.com/60',
                        width: 60,
                        height: 60,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                          width: 60,
                          height: 60,
                          color: Colors.grey,
                          child: Icon(Icons.person, color: Colors.white, size: 30),
                        ),
                      ),
                    ),
                    SizedBox(height: 4),
                    SizedBox(
                      width: 60,
                      child: Text(
                        widget.opponentData['name'] ?? 'Guest',
                        style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
              ),
              
              // Help Button
              IconButton(
                onPressed: () {},
                icon: Icon(Icons.help_outline, color: Colors.amber, size: 28),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildBottomPlayerSection() {
    return Consumer<LudoProvider>(
      builder: (context, provider, _) {
        bool isMyTurn = provider.isMyTurn;
        
        return Container(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // My Profile (Left Side)
              Container(
                padding: EdgeInsets.all(3),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isMyTurn ? Colors.green : Colors.white54,
                    width: 3,
                  ),
                ),
                child: Column(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Container(
                        width: 60,
                        height: 60,
                        color: Colors.blue,
                        child: Icon(Icons.person, color: Colors.white, size: 30),
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'You',
                      style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
              
              // My Dice (Center)
              _buildDice(provider.diceValue, isMyTurn, true),
              
              // Power Up & Coins (Right Side)
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.6),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.amber.withOpacity(0.3), width: 2),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.lock, color: Colors.amber, size: 18),
                        SizedBox(width: 4),
                        Text(
                          '20 Coins',
                          style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                    SizedBox(height: 4),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.flash_on, color: Colors.yellow, size: 16),
                        SizedBox(width: 4),
                        Text(
                          'Power Up',
                          style: TextStyle(color: Colors.yellow, fontSize: 11, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildDice(int diceValue, bool isActive, bool isMyDice) {
    return GestureDetector(
      onTap: () {
        if (isMyDice && isActive) {
          final provider = Provider.of<LudoProvider>(context, listen: false);
          if (!provider.isDiceRolled) {
            provider.rollDice();
          }
        }
      },
      child: AnimatedContainer(
        duration: Duration(milliseconds: 200),
        width: 65,
        height: 65,
        decoration: BoxDecoration(
          color: isActive ? Colors.white : Colors.grey.shade400,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isActive ? Colors.green : Colors.grey.shade600,
            width: 3,
          ),
          boxShadow: isActive ? [
            BoxShadow(
              color: Colors.green.withOpacity(0.4),
              blurRadius: 12,
              spreadRadius: 2,
            ),
          ] : [],
        ),
        child: Center(
          child: _buildDiceFace(diceValue),
        ),
      ),
    );
  }

  Widget _buildDiceFace(int value) {
    return Container(
      padding: EdgeInsets.all(8),
      child: _getDiceDotsPattern(value),
    );
  }

  Widget _getDiceDotsPattern(int value) {
    final dotColor = Colors.black;
    final dotSize = 8.0;
    
    Widget dot({double? top, double? bottom, double? left, double? right}) {
      return Positioned(
        top: top,
        bottom: bottom,
        left: left,
        right: right,
        child: Container(
          width: dotSize,
          height: dotSize,
          decoration: BoxDecoration(
            color: dotColor,
            shape: BoxShape.circle,
          ),
        ),
      );
    }

    Widget center = dot(top: null, left: null, right: null, bottom: null);
    
    switch (value) {
      case 1:
        return Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: dotSize,
              height: dotSize,
              decoration: BoxDecoration(
                color: dotColor,
                shape: BoxShape.circle,
              ),
            ),
          ],
        );
      case 2:
        return Stack(
          children: [
            dot(top: 2, left: 2),
            dot(bottom: 2, right: 2),
          ],
        );
      case 3:
        return Stack(
          children: [
            dot(top: 2, left: 2),
            Container(
              alignment: Alignment.center,
              child: Container(
                width: dotSize,
                height: dotSize,
                decoration: BoxDecoration(color: dotColor, shape: BoxShape.circle),
              ),
            ),
            dot(bottom: 2, right: 2),
          ],
        );
      case 4:
        return Stack(
          children: [
            dot(top: 2, left: 2),
            dot(top: 2, right: 2),
            dot(bottom: 2, left: 2),
            dot(bottom: 2, right: 2),
          ],
        );
      case 5:
        return Stack(
          children: [
            dot(top: 2, left: 2),
            dot(top: 2, right: 2),
            Container(
              alignment: Alignment.center,
              child: Container(
                width: dotSize,
                height: dotSize,
                decoration: BoxDecoration(color: dotColor, shape: BoxShape.circle),
              ),
            ),
            dot(bottom: 2, left: 2),
            dot(bottom: 2, right: 2),
          ],
        );
      case 6:
        return Stack(
          children: [
            dot(top: 2, left: 2),
            dot(top: 2, right: 2),
            dot(top: null, bottom: null, left: 2, right: null),
            dot(top: null, bottom: null, left: null, right: 2),
            dot(bottom: 2, left: 2),
            dot(bottom: 2, right: 2),
          ],
        );
      default:
        return Container();
    }
  }

  Widget _buildEmojiBar() {
    final emojis = ['😎', '😭', '😊', '😂', '😔', '😍'];
    
    return Container(
      height: 60,
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: emojis.map((emoji) => GestureDetector(
          onTap: () {
            print('Emoji sent: $emoji');
            // Send emoji to Firebase
          },
          child: Container(
            width: 45,
            height: 45,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.15),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(emoji, style: TextStyle(fontSize: 24)),
            ),
          ),
        )).toList(),
      ),
    );
  }
}