require_relative 'word'
require_relative 'saveable'
require_relative 'serializable'

class PlayGame
  include Saveable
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
  def initialize(mistakes = 0, guesses = [], word = PlayGame.pick_word)
    @mistakes = mistakes
    @word = word
    @guesses = guesses
    @save = false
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
      break if game_over?

      puts @word
      puts "Letters you have tried already: #{@guesses.to_s.gsub(/\[|\]|"/, '')}"
      parse_input(input)
    end
  end

  def input
    puts 'Guess a letter, try to guess the entire word, or type "save" or "load".'
    gets.chomp.downcase
  end

  def parse_input(string)
    case string
    when 'load'
      load_game
    when 'save'
      save_game
      @save = true
    else
      eval_guess(string)
    end
  end

  def eval_guess(guess)
    if guess.length == 1
      if @guesses.include?(guess)
        puts "You've tried #{guess} already."
      elsif @word.target.include?(guess)
        @word.modify_display(guess)
        @guesses << guess
      else
        @mistakes += 1
        @guesses << guess
        puts "Sorry, #{guess} is not in the word.\n\n#{HANGMAN_FIGURES[@mistakes]}"
      end
    elsif guess == @word.target
      @word.display = @word.target.split('')
    end
  end

  def game_over?
    if @word.display.join('') == @word.target
      puts "Target word is #{@word}.\nYou won! Congratulations!"
      return true
    elsif @mistakes >= 7
      puts "You ran out of guesses. You lose. The target word was '#{@word.target}'."
      return true
    else
      false
    end
    return unless @save == true

    puts 'Game saved successfully.'
    true
  end

  # def play_game
  #   loop do
  #     puts @word
  #     puts "Letters you have tried: #{@guesses.to_s.gsub(/\[|\]|"/, '')}"
  #     guess = make_a_guess
  #     if guess == @word.target || @word.target == @word.display.join('')
  #       @word.display = @word.target.split('')
  #       puts @word
  #       puts 'You won! Congratulations!'
  #       break
  #     elsif @mistakes == 7
  #       puts "You ran out of guesses. You lose. The target word was '#{@word.target}'."
  #       break
  #     end
  #   end
  # end

  # def make_a_guess
  #   puts 'Guess a letter or try to guess the entire word'
  #   guess = gets.chomp.downcase
  #   if guess.length == 1
  #     if @guesses.include?(guess)
  #       puts "You've tried '#{guess}' already."
  #     elsif @word.target.include?(guess)
  #       @word.modify_display(guess)
  #       @guesses << guess
  #     else
  #       @mistakes += 1
  #       @guesses << guess
  #       puts "Sorry, '#{guess}' is not in the word."
  #       puts HANGMAN_FIGURES[@mistakes]
  #     end
  #   elsif guess != @word.target
  #     @mistakes += 1
  #     puts "Sorry '#{guess}' is not the word we're looking for."
  #     puts HANGMAN_FIGURES[@mistakes]
  #   end
  #   guess
  # end
end
