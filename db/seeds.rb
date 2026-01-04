# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

# Clear existing data
Word.destroy_all
Part.destroy_all
Category.destroy_all

# Create Colors Category
colors = Category.create!(
  name: "Colors",
  description: "Learn colors in Spanish"
)

# Colors - Part 1 (Easy)
colors_part1 = colors.parts.create!(name: "Basic Colors", difficulty: 1)
colors_part1.words.create!([
  { english: "Red", spanish: "Rojo" },
  { english: "Blue", spanish: "Azul" },
  { english: "Yellow", spanish: "Amarillo" },
  { english: "Green", spanish: "Verde" },
  { english: "Black", spanish: "Negro" }
])

# Colors - Part 2 (Medium)
colors_part2 = colors.parts.create!(name: "More Colors", difficulty: 2)
colors_part2.words.create!([
  { english: "Orange", spanish: "Naranja" },
  { english: "Purple", spanish: "Morado" },
  { english: "Pink", spanish: "Rosa" },
  { english: "Brown", spanish: "Marrón" },
  { english: "Gray", spanish: "Gris" }
])

# Colors - Part 3 (Hard)
colors_part3 = colors.parts.create!(name: "Advanced Colors", difficulty: 3)
colors_part3.words.create!([
  { english: "Turquoise", spanish: "Turquesa" },
  { english: "Burgundy", spanish: "Burdeos" },
  { english: "Beige", spanish: "Beige" },
  { english: "Silver", spanish: "Plateado" },
  { english: "Gold", spanish: "Dorado" }
])

# Create Numbers Category
numbers = Category.create!(
  name: "Numbers",
  description: "Learn numbers in Spanish"
)

# Numbers - Part 1 (Easy)
numbers_part1 = numbers.parts.create!(name: "Numbers 1-10", difficulty: 1)
numbers_part1.words.create!([
  { english: "One", spanish: "Uno" },
  { english: "Two", spanish: "Dos" },
  { english: "Three", spanish: "Tres" },
  { english: "Four", spanish: "Cuatro" },
  { english: "Five", spanish: "Cinco" }
])

# Numbers - Part 2 (Medium)
numbers_part2 = numbers.parts.create!(name: "Numbers 11-20", difficulty: 2)
numbers_part2.words.create!([
  { english: "Eleven", spanish: "Once" },
  { english: "Twelve", spanish: "Doce" },
  { english: "Thirteen", spanish: "Trece" },
  { english: "Fourteen", spanish: "Catorce" },
  { english: "Fifteen", spanish: "Quince" }
])

# Numbers - Part 3 (Hard)
numbers_part3 = numbers.parts.create!(name: "Large Numbers", difficulty: 3)
numbers_part3.words.create!([
  { english: "Twenty", spanish: "Veinte" },
  { english: "Fifty", spanish: "Cincuenta" },
  { english: "One Hundred", spanish: "Cien" },
  { english: "Five Hundred", spanish: "Quinientos" },
  { english: "One Thousand", spanish: "Mil" }
])

# Create Animals Category
animals = Category.create!(
  name: "Animals",
  description: "Learn animal names in Spanish"
)

# Animals - Part 1 (Easy)
animals_part1 = animals.parts.create!(name: "Common Animals", difficulty: 1)
animals_part1.words.create!([
  { english: "Dog", spanish: "Perro" },
  { english: "Cat", spanish: "Gato" },
  { english: "Bird", spanish: "Pájaro" },
  { english: "Fish", spanish: "Pez" },
  { english: "Horse", spanish: "Caballo" }
])

# Animals - Part 2 (Medium)
animals_part2 = animals.parts.create!(name: "Farm Animals", difficulty: 2)
animals_part2.words.create!([
  { english: "Cow", spanish: "Vaca" },
  { english: "Pig", spanish: "Cerdo" },
  { english: "Chicken", spanish: "Pollo" },
  { english: "Sheep", spanish: "Oveja" },
  { english: "Goat", spanish: "Cabra" }
])

# Animals - Part 3 (Hard)
animals_part3 = animals.parts.create!(name: "Wild Animals", difficulty: 3)
animals_part3.words.create!([
  { english: "Lion", spanish: "León" },
  { english: "Tiger", spanish: "Tigre" },
  { english: "Elephant", spanish: "Elefante" },
  { english: "Giraffe", spanish: "Jirafa" },
  { english: "Monkey", spanish: "Mono" }
])

puts "Seed data created successfully!"
puts "Categories: #{Category.count}"
puts "Parts: #{Part.count}"
puts "Words: #{Word.count}"
