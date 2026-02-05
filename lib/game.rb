class Game
  def initialize
    @board = Board.new
    create_players
  end

  def create_players
    puts "Joueur 1 (X):"
    name1 = gets.chomp
    @player1 = Player.new(name1, "X")

    puts "Joueur 2 (O):"
    name2 = gets.chomp
    @player2 = Player.new(name2, "O")

    @current_player = @player1
  end

  def play
    until game_over?
      @board.display
      player_turn
      switch_player
    end

    @board.display
    end_game_message
  end

  def player_turn
    puts "#{@current_player.name} (#{@current_player.symbol}), choisir des coordonées (A1, B2, C3):"
    position = gets.chomp.upcase

    while !valid_move?(position)
      puts "NOPE, Essayes encore ! (A1, B2, C3):"
      position = gets.chomp.upcase
    end

    @board.update_cell(position, @current_player.symbol)
  end

  def valid_move?(position)
    @board.valid_position?(position) && @board.position_free?(position)
  end

  def switch_player
    @current_player = (@current_player == @player1) ? @player2 : @player1
  end

  def game_over?
    @board.victory?(@current_player.symbol) || @board.full?
  end

  def end_game_message
    if @board.victory?(@current_player.symbol)
      puts "#{@current_player.name} gagne !!!!"
    else
      puts "Egalité"
    end
  end
end
