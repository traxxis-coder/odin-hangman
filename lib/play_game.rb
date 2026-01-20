class PlayGame
  def initialize
    @guesses = 0
    @word = PlayGame.pick_word
    @word_display = @word.gsub(/[a-z]/, '_')
    puts @word_display
  end

  def self.pick_word
    dic = File.open('./lib/dictionary.txt')
    loop do
      word = File.readlines(dic).sample.chomp
      return word if word.length >= 5 && word.length <= 12  
    end
  end
end