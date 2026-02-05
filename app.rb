require_relative "lib/player"
require_relative "lib/board"
require_relative "lib/game"

loop do
  game = Game.new
  game.play

  ask "Play again? (y/n)"
  answer = gets.chomp

  break if answer != "y"
end
