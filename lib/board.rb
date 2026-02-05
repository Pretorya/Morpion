class Board
  def initialize
    @cells = [
      [" ", " ", " "],
      [" ", " ", " "],
      [" ", " ", " "]
    ]
  end

  def display
    puts ""
    puts "    1   2   3"
    puts "  -------------"

    row_labels = ["A", "B", "C"]

    row_labels.each_with_index do |label, i|
      print "#{label} |"
      @cells[i].each do |cell|
        print " #{colorize(cell)} |"
      end
      puts ""
      puts "  -------------"
    end

    puts ""
  end

  def update_cell(position, symbol)
    row, col = convert_position(position)
    @cells[row][col] = symbol
  end

  def position_free?(position)
    row, col = convert_position(position)
    @cells[row][col] == " "
  end

  def valid_position?(position)
    position.match?(/^[ABC][123]$/)
  end

  def convert_position(position)
    row = position[0].ord - "A".ord
    col = position[1].to_i - 1
    [row, col]
  end

  def victory?(symbol)
    # lignes
    @cells.any? { |row| row.all? { |cell| cell == symbol } } ||

    # colonnes
    (0..2).any? do |i|
      @cells[0][i] == symbol && @cells[1][i] == symbol && @cells[2][i] == symbol
    end ||

    # diagonales
    (@cells[0][0] == symbol && @cells[1][1] == symbol && @cells[2][2] == symbol) ||
    (@cells[0][2] == symbol && @cells[1][1] == symbol && @cells[2][0] == symbol)
  end


  def full?
    @cells.flatten.none? { |cell| cell == " " }
  end

  def colorize(cell)
    if cell == "X"
      "\e[31m#{cell}\e[0m"   # rouge
    elsif cell == "O"
      "\e[34m#{cell}\e[0m"   # bleu
    else
      cell
    end
  end
end
