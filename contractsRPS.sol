// SPDX-License-Identifier: MIT
if (player1 == address(0)) {
player1 = msg.sender;
betAmount = msg.value;
} else {
require(msg.value == betAmount, "Bet must match");
player2 = msg.sender;
}



function playMove(Move _move) external {
require(msg.sender == player1 || msg.sender == player2, "Not a player");
require(_move != Move.None, "Invalid move");
moves[msg.sender] = _move;


if (moves[player1] != Move.None && moves[player2] != Move.None) {
_resolveGame();
}
}


function _resolveGame() internal {
Move m1 = moves[player1];
Move m2 = moves[player2];


address winner;


if (m1 == m2) {
payable(player1).transfer(betAmount);
payable(player2).transfer(betAmount);
} else if (
(m1 == Move.Rock && m2 == Move.Scissors) ||
(m1 == Move.Paper && m2 == Move.Rock) ||
(m1 == Move.Scissors && m2 == Move.Paper)
) {
winner = player1;
} else {
winner = player2;
}


if (winner != address(0)) {
payable(winner).transfer(address(this).balance);
}


_resetGame();
}


function _resetGame() internal {
delete moves[player1];
delete moves[player2];
player1 = address(0);
player2 = address(0);
betAmount = 0;
}
