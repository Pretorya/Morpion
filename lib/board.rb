class Board
  attr_accessor :cells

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

    row_labels.each_with_index do |label, i| #affiche le plateau de jeu par une boucle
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
    row, col = convert_position(position) #Change le contenu de la cell (" " => symbol)
    @cells[row][col] = symbol
  end

  def position_free?(position)
    row, col = convert_position(position)   #déterminer si il y a un espaace dans la cell
    @cells[row][col] == " "
  end

  def valid_position?(position)
    position.match?(/^[ABC][123]$/)   #détermine avec le regex si la position est comprise dans le spectre ABC 123
  end

  def convert_position(position)
    row = position[0].ord - "A".ord   #Fais en sorte que les cells soit identifiable par le couple de coordonées (A1, C3, ...)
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
    @cells.flatten.none? { |cell| cell == " " } #On regarde si il n'y a plus de " " dans les cells
  end

  def colorize(cell)
    if cell == "X"
      "\e[31m#{cell}\e[0m"   # rouge
    elsif cell == "O"                       #On change la couleur de la cell en fonction du symbol présent dessus grace au code ANSI
      "\e[34m#{cell}\e[0m"   # bleu
    else
      cell
    end
  end
end
