Morpion

A simple command-line Tic-Tac-Toe (Morpion) game implemented in Ruby using object-oriented programming (OOP).

🎯 Project Overview

This project implements a 3x3 Tic-Tac-Toe game where two players can play against each other on the command line.
The game uses classes to structure the code:

Player – represents a player (name, symbol X or O)

Board – represents the game board, manages moves, display, and victory conditions

Game – handles game flow, switching turns, validating moves, and ending the game

The board shows coordinates (A1, B2, C3) for easy input.
Symbols are colored for clarity:

X → red

O → blue

🛠 Features

Command-line interface for two players

Board displayed after each turn with colors for X and O

Input validation (only A1-C3 for empty cells)

Detects horizontal, vertical, and diagonal victories

Detects draw (full board without a winner)

Object-oriented design

📂 Project Structure
Morpion/
├── app.rb          # main program to launch the game
├── lib/
│   ├── player.rb   # Player class
│   ├── board.rb    # Board class
│   └── game.rb     # Game class (main game logic)
└── spec/           # Optional: tests with RSpec

🖥 How to Play

Run the game in your terminal:

ruby app.rb


Enter names for Player 1 (X) and Player 2 (O).

Take turns entering a coordinate (A1, B2, C3) to place your symbol.

The game ends when a player wins or the board is full (draw).

🎨 Example Board
    1   2   3
  -------------
A | X | O |   |
  -------------
B |   | X |   |
  -------------
C | O |   | X |
  -------------


(X in red, O in blue)

📦 Requirements

Ruby 3.x

Terminal that supports ANSI color codes (Linux, macOS, or VS Code terminal)

Optional: RSpec for running tests

🧪 Testing

If using RSpec:

rspec spec/board_spec.rb


Covers:

Board initialization

Placing symbols

Checking victory conditions

Detecting full board

💡 Notes

Designed with OOP principles: classes and instance methods

Easy to extend: add AI, score tracking, or replay functionality