//
//  RecipeManager.swift
//  Yatika's QuickBite Watch App
//
//  Recipe management for the watchOS app
//

import SwiftUI
import Foundation

// MARK: - Recipe Model Extensions
extension Recipe {
    enum Difficulty: String, CaseIterable, Codable {
        case easy = "Easy"
        case medium = "Medium"
        case hard = "Hard"
    }
    
    enum Category: String, CaseIterable, Codable {
        case breakfast = "Breakfast"
        case lunch = "Lunch"
        case dinner = "Dinner"
        case snack = "Snack"
        case dessert = "Dessert"
    }
    
    // Computed properties for compatibility
    var title: String { name }
    var cookingTime: Int { 
        // Parse cookTime string to integer, default to 10 if parsing fails
        Int(cookTime.components(separatedBy: " ").first ?? "10") ?? 10
    }
    var difficulty: Difficulty { .easy } // Default difficulty
    var category: Category { .breakfast } // Default category
}

// MARK: - Recipe Manager
class RecipeManager: ObservableObject {
    @Published var recipes: [Recipe] = []
    @Published var favoriteRecipes: Set<UUID> = []
    
    init() {
        loadSampleRecipes()
    }
    
    // MARK: - Sample Data
    private func loadSampleRecipes() {
        recipes = [
            Recipe(
                title: "Quick Oatmeal",
                ingredients: ["1 cup oats", "2 cups water", "Pinch of salt", "Honey to taste"],
                instructions: ["Boil water with salt", "Add oats and cook 5 minutes", "Stir in honey"],
                cookingTime: 10,
                difficulty: .easy,
                category: .breakfast
            ),
            Recipe(
                title: "Scrambled Eggs",
                ingredients: ["3 eggs", "2 tbsp milk", "Salt and pepper", "1 tbsp butter"],
                instructions: ["Beat eggs with milk", "Heat butter in pan", "Cook eggs stirring gently"],
                cookingTime: 5,
                difficulty: .easy,
                category: .breakfast
            ),
            Recipe(
                title: "Grilled Cheese",
                ingredients: ["2 bread slices", "2 cheese slices", "Butter"],
                instructions: ["Butter bread", "Add cheese between slices", "Grill until golden"],
                cookingTime: 8,
                difficulty: .easy,
                category: .lunch
            )
        ]
    }
    
    // MARK: - Recipe Management
    func addRecipe(_ recipe: Recipe) {
        recipes.append(recipe)
    }
    
    func removeRecipe(withId id: UUID) {
        recipes.removeAll { $0.id == id }
        favoriteRecipes.remove(id)
    }
    
    func toggleFavorite(for recipeId: UUID) {
        if favoriteRecipes.contains(recipeId) {
            favoriteRecipes.remove(recipeId)
        } else {
            favoriteRecipes.insert(recipeId)
        }
    }
    
    func isFavorite(_ recipeId: UUID) -> Bool {
        favoriteRecipes.contains(recipeId)
    }
    
    // MARK: - Filtering
    func recipes(for category: Recipe.Category) -> [Recipe] {
        recipes.filter { $0.category == category }
    }
    
    func favoriteRecipesList() -> [Recipe] {
        recipes.filter { favoriteRecipes.contains($0.id) }
    }
    
    func quickRecipes() -> [Recipe] {
        recipes.filter { $0.cookingTime <= 15 }
    }
}