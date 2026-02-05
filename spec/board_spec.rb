require_relative "../lib/board"

RSpec.describe Board do
  let(:board) { Board.new }

  describe "#initialize" do
    it "creates an empty 3x3 board" do
      expect(board.instance_variable_get(:@cells)).to eq([
        [" ", " ", " "],
        [" ", " ", " "],
        [" ", " ", " "]
      ])
    end
  end

  describe "#update_cell" do
    it "places a symbol at the correct position" do
      board.update_cell("A1", "X")
      board.update_cell("B2", "O")
      row_a1, col_a1 = board.convert_position("A1")
      row_b2, col_b2 = board.convert_position("B2")

      expect(board.instance_variable_get(:@cells)[row_a1][col_a1]).to eq("X")
      expect(board.instance_variable_get(:@cells)[row_b2][col_b2]).to eq("O")
    end
  end

  describe "#position_free?" do
    it "returns false if the cell is occupied" do
      board.update_cell("C3", "X")
      expect(board.position_free?("C3")).to eq(false)
      expect(board.position_free?("A1")).to eq(true)
    end
  end

  describe "#victory?" do
    it "detects a horizontal victory" do
      board.update_cell("A1", "X")
      board.update_cell("A2", "X")
      board.update_cell("A3", "X")
      expect(board.victory?("X")).to eq(true)
    end

    it "detects a vertical victory" do
      board.update_cell("A1", "O")
      board.update_cell("B1", "O")
      board.update_cell("C1", "O")
      expect(board.victory?("O")).to eq(true)
    end

    it "detects a diagonal victory" do
      board.update_cell("A1", "X")
      board.update_cell("B2", "X")
      board.update_cell("C3", "X")
      expect(board.victory?("X")).to eq(true)
    end
  end

  describe "#full?" do
    it "returns true when all cells are filled" do
      letters = ["A", "B", "C"]
      numbers = ["1", "2", "3"]
      symbols = ["X", "O"]

      letters.each do |l|
        numbers.each do |n|
          board.update_cell("#{l}#{n}", symbols.sample)
        end
      end

      expect(board.full?).to eq(true)
    end
  end
end
