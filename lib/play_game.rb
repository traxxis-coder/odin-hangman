class PlayGame
  def initialize
    @guesses = 0
    @word = PlayGame.pick_word
    p @word
  end

  def self.pick_word
    dic = File.open('./lib/dictionary.txt')
    word = File.readlines(dic).sample.chomp
    until word.length >= 5 && word.length <= 12
      word = File.readlines(dic).sample.chomp
    end
    word
  end
end