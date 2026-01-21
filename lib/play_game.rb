require_relative 'word'

class PlayGame
  HANGMAN_FIGURES = [
"=======
______
|     
|
|
|
|
|
=======
",
"=======
______
|     |
|
|
|
|
|
=======
",
"=======
______
|     |
|     0
|
|
|
|
=======
",
"=======
______
|     |
|     0
|     |
|
|
|
=======
",
"=======
______
|     |
|     0
|    /|
|
|
|
=======
",
"=======
______
|     |
|     0
|    /|\\
|
|
|
=======
",
"=======
______
|     |
|     0
|    /|\\
|    /
|
|
=======
",
"=======
______
|     |
|     0
|    /|\\
|    / \\
|
|
=======
"
  ]
  def initialize
    @mistakes = 0
    @word = PlayGame.pick_word
    @guesses = []
    play_game
  end

  def self.pick_word
    dic = File.open('./lib/dictionary.txt')
    loop do
      word = File.readlines(dic).sample.strip
      return Word.new(word) if word.length >= 5 && word.length <= 12  
    end
  end

  def play_game
    loop do
      puts @word
      puts "Letters you have tried: #{@guesses.to_s.gsub(/\[|\]|\"/, '')}"
      guess = make_a_guess
      if guess == @word.target || @word.target == @word.display.join('')
        @word.display = @word.target.split('')
        puts @word
        puts 'You won! Congratulations!'
        break
      elsif @mistakes == 7
        puts "You ran out of guesses. You lose. The target word was '#{@word.target}'."
        break
      end
    end
  end

  def make_a_guess
    puts 'Guess a letter or try to guess the entire word'
    guess = gets.chomp.downcase
    if guess.length == 1
      if @guesses.include?(guess)
        puts "You've tried '#{guess}' already."
      else
        if @word.target.include?(guess)
          @word.modify_display(guess)
        else
          @mistakes += 1
          @guesses << guess
          puts "Sorry, '#{guess}' is not in the word."
          puts HANGMAN_FIGURES[@mistakes]
        end
      end
    elsif guess != @word.target
      @mistakes += 1
      puts "Sorry '#{guess}' is not the word we're looking for."
      puts HANGMAN_FIGURES[@mistakes]
    end
    guess
  end
end