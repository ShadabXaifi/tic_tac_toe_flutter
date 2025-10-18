import 'package:flutter/foundation.dart';

class GameProvider extends ChangeNotifier{
  List<String> _board = List.filled(9, '');
  String _currentPlayer = 'X';
  bool _gameOver = false;
  List<int> _winningIndices = [];

  List<String> get board => _board;
  String get currentPlayer => _currentPlayer;
  bool get gameOver => _gameOver;
  List<int> get winningIndices => _winningIndices;

  void makeMove(int index){
    if( _board[index] == ''  &&  !_gameOver){
      _board[index] = currentPlayer;

      _checkWinner();

      if(!_gameOver){
        _currentPlayer =  _currentPlayer == 'X' ? 'O' : 'X';
      }
      notifyListeners();

    }
  }

  void resetGame() {
    _board = List.filled(9, '');
    _currentPlayer = 'X';
    _gameOver = false;
    _winningIndices = [];
    notifyListeners();
  }

  void _checkWinner() {

    List<List<int>>  winPatterns = [
      [0,1,2],[3,4,5],[6,7,8],[0,3,6],[1,4,7],[2,5,8],[0,4,8],[2,4,6]
    ];

    for(var pattern in winPatterns){
      String a = _board[pattern[0]];
      String b = _board[pattern[1]];
      String c = _board[pattern[2]];

      if(a != '' && a == b && b == c){
        _gameOver = true;
        _winningIndices = pattern;
        return;
      }

      if(!_board.contains('')){
        _gameOver = true;
      }
    }
  }
}