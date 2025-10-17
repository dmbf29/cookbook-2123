require_relative 'view'

class Controller
  def initialize(cookbook)
    @cookbook = cookbook
    @view = View.new
  end

  def list
    # get all of the recipes from the cookbook
    recipes = @cookbook.all
    # give those recipes to the view to display
    @view.display_list(recipes)
  end

  def add
    # tell the view to ask for the name
    name = @view.ask_for_name
    # tell the view to ask for the description
    description = @view.ask_for_description
    # create a new instance of a recipe
    recipe = Recipe.new(name, description)
    # give the instance to the cookbook
    @cookbook.create(recipe)
  end

  def remove
    # get all of the recipes from the cookbook
    recipes = @cookbook.all
    # give those recipes to the view to display
    @view.display_list(recipes)
    # get the number (aka index) from the user
    index = @view.ask_for_index
    # tell the cookbook to remove with the index
    @cookbook.destroy(index)
  end
end
