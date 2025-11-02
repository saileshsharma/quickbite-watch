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
                name: "Quick Oatmeal",
                description: "A healthy and quick breakfast option",
                prepTime: "2 min",
                cookTime: "10 min",
                servings: 2,
                ingredients: [
                    Ingredient(item: "Oats", amount: "1 cup", calories: 150),
                    Ingredient(item: "Water", amount: "2 cups", calories: 0),
                    Ingredient(item: "Salt", amount: "Pinch", calories: 0),
                    Ingredient(item: "Honey", amount: "To taste", calories: 64)
                ],
                instructions: ["Boil water with salt", "Add oats and cook 5 minutes", "Stir in honey"],
                healthInfo: HealthInfo(benefits: ["High fiber", "Heart healthy"], drawbacks: []),
                cuisineInfo: nil
            ),
            Recipe(
                name: "Scrambled Eggs",
                description: "Classic breakfast eggs",
                prepTime: "2 min",
                cookTime: "5 min",
                servings: 1,
                ingredients: [
                    Ingredient(item: "Eggs", amount: "3 large", calories: 210),
                    Ingredient(item: "Milk", amount: "2 tbsp", calories: 10),
                    Ingredient(item: "Butter", amount: "1 tbsp", calories: 100)
                ],
                instructions: ["Beat eggs with milk", "Heat butter in pan", "Cook eggs stirring gently"],
                healthInfo: HealthInfo(benefits: ["High protein"], drawbacks: ["High cholesterol"]),
                cuisineInfo: nil
            ),
            Recipe(
                name: "Grilled Cheese",
                description: "Classic comfort food sandwich",
                prepTime: "3 min",
                cookTime: "8 min",
                servings: 1,
                ingredients: [
                    Ingredient(item: "Bread", amount: "2 slices", calories: 160),
                    Ingredient(item: "Cheese", amount: "2 slices", calories: 200),
                    Ingredient(item: "Butter", amount: "1 tbsp", calories: 100)
                ],
                instructions: ["Butter bread", "Add cheese between slices", "Grill until golden"],
                healthInfo: nil,
                cuisineInfo: nil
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