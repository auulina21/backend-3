# frozen_string_literal: true

class Tamagotchi
  MAX_STAT = 100
  MIN_STAT = 0

  attr_reader :name, :hunger, :energy, :mood, :age

  def initialize(name)
    @name = name.strip.empty? ? 'Ruby' : name.strip
    @hunger = 30
    @energy = 70
    @mood = 70
    @age = 0
    @alive = true
  end

  def alive?
    @alive
  end

  def feed
    return unless alive?

    @hunger = clamp(@hunger - 30)
    @energy = clamp(@energy + 5)
    @mood = clamp(@mood + 5)
    pass_time(hunger: 4, energy: -2, mood: -1)
    "#{@name} ate well."
  end

  def play
    return unless alive?

    if @energy < 15
      @mood = clamp(@mood - 8)
      pass_time(hunger: 6, energy: -3, mood: -2)
      return "#{@name} is too tired to play."
    end

    @mood = clamp(@mood + 25)
    @energy = clamp(@energy - 20)
    @hunger = clamp(@hunger + 10)
    pass_time(hunger: 5, energy: -3, mood: -1)
    "#{@name} had fun."
  end

  def sleep
    return unless alive?

    @energy = clamp(@energy + 35)
    @hunger = clamp(@hunger + 12)
    @mood = clamp(@mood + 4)
    pass_time(hunger: 5, energy: 0, mood: -1)
    "#{@name} slept and restored energy."
  end

  def wait
    return unless alive?

    pass_time(hunger: 10, energy: -8, mood: -6)
    "Time passed."
  end

  def status
    [
      "Name: #{@name}",
      "Age: #{@age}",
      "Hunger: #{@hunger}/100 (0 is full, 100 is starving)",
      "Energy: #{@energy}/100",
      "Mood: #{@mood}/100",
      "State: #{state_label}"
    ].join("\n")
  end

  private

  def pass_time(hunger:, energy:, mood:)
    @age += 1
    @hunger = clamp(@hunger + hunger)
    @energy = clamp(@energy + energy)
    @mood = clamp(@mood + mood)
    check_life
  end

  def check_life
    @alive = false if @hunger >= MAX_STAT || @energy <= MIN_STAT || @mood <= MIN_STAT
  end

  def state_label
    return 'not alive' unless alive?
    return 'hungry' if @hunger >= 75
    return 'tired' if @energy <= 25
    return 'sad' if @mood <= 25

    'happy'
  end

  def clamp(value)
    [[value, MIN_STAT].max, MAX_STAT].min
  end
end

class Game
  def start
    puts '=== Tamagotchi on Ruby ==='
    print 'Name your pet: '
    pet = Tamagotchi.new(gets.to_s)

    puts "\nMeet #{pet.name}!"

    while pet.alive?
      puts "\n#{pet.status}"
      print_menu
      print 'Choose action: '

      result = handle_choice(gets.to_s.strip, pet)
      puts "\n#{result}" if result
    end

    puts "\nGame over. #{pet.name} lived for #{pet.age} turns."
  end

  private

  def print_menu
    puts "\n1. Feed"
    puts '2. Play'
    puts '3. Sleep'
    puts '4. Wait'
    puts '5. Exit'
  end

  def handle_choice(choice, pet)
    case choice
    when '1'
      pet.feed
    when '2'
      pet.play
    when '3'
      pet.sleep
    when '4'
      pet.wait
    when '5'
      puts 'Goodbye!'
      exit
    else
      'Unknown action. Try again.'
    end
  end
end

Game.new.start if $PROGRAM_NAME == __FILE__
