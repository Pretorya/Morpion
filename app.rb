require_relative "lib/player"
require_relative "lib/board"
require_relative "lib/game"

loop do
  game = Game.new
  game.play

  puts "Play again? (y/n)"
  answer = gets.chomp

  break if answer != "y"
end
