# only puts / gets.chomp
class View
  def display_list(recipes) # an array of instances
    if recipes.any?
      recipes.each_with_index do |recipe, index|
        puts "#{index + 1}.) #{recipe.name} - #{recipe.description}"
      end
    else
      puts "No recipes yet."
    end
  end

  def ask_for_name
    puts "What's the name of the recipe?"
    gets.chomp
  end

  def ask_for_description
    puts "What's the description of the recipe?"
    gets.chomp
  end

  def ask_for_index
    puts "Which number?"
    gets.chomp.to_i - 1
  end

end
