import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tic_tac_toe/game_provider.dart';

class GameScreen extends StatelessWidget{
  const GameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<GameProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tic Tac Toe"),
        centerTitle: true,
      ),
      body: Padding(padding: EdgeInsets.all(16.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          Text(
            "Current Player: ${provider.currentPlayer}",
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          _buildGrid(context, provider),
          const SizedBox(height: 20),

          if (provider.gameOver)
            Text(
              provider.winningIndices.isNotEmpty
                  ? "🎉 Player ${provider.currentPlayer} Wins!"
                  : "It's a Draw!",
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () => provider.resetGame(),
            child: const Text("Restart"),
          ),
        ],
      ),),
    );
  }

  Widget _buildGrid(BuildContext context, GameProvider provider) {
    return GridView.builder(
      shrinkWrap: true,
      itemCount: 9,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, crossAxisSpacing: 8, mainAxisSpacing: 8),
        itemBuilder: (context, index) {
          bool isWinningCell = provider.winningIndices.contains(index);
          return GestureDetector(
            onTap: () => provider.makeMove(index),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 400),
              curve: Curves.easeInOut,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: isWinningCell
                    ? Colors.greenAccent // 👈 winner cells green
                    : Colors.blue.shade100,
              ),
              child: Center(
                child: AnimatedScale(
                  scale: provider.board[index] == '' ? 0 : 1,
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeOutBack,
                  child: Text(
                    provider.board[index],
                    style: TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                      color: provider.board[index] == 'X'
                          ? Colors.red
                          : Colors.black, // X red, O black
                    ),
                  ),
                ),
              ),
            ),
          );
        },
    );
  }
}