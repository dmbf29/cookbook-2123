class Recipe
  attr_reader :name, :description
  def initialize(name, description)
    @name = name
    @description = description
  end
end


# attr_reader :name
# recipe.name
#
# attr_writer :name
# recipe.name = 'new name'
