import Foundation
import CoreLocation

enum MoodType: String, CaseIterable {
    case active = "アクティブ"
    case relax = "リラックス"
    case romantic = "ロマンチック"
    case adventure = "冒険的"
    case casual = "カジュアル"
    
    var emoji: String {
        switch self {
        case .active: return "⚡️"
        case .relax: return "😌"
        case .romantic: return "💕"
        case .adventure: return "🏔"
        case .casual: return "😊"
        }
    }
}

enum RelationshipType: String, CaseIterable {
    case firstDate = "初デート"
    case dating = "交際中"
    case married = "夫婦"
    
    var emoji: String {
        switch self {
        case .firstDate: return "🌟"
        case .dating: return "💑"
        case .married: return "👫"
        }
    }
}

enum FoodCategoryType: String, CaseIterable {
    case japanese = "和食"
    case italian = "イタリアン"
    case chinese = "中華"
    case korean = "韓国料理"
    case french = "フレンチ"
    case ramen = "ラーメン"
    case sushi = "寿司"
    case yakiniku = "焼肉"
    case cafe = "カフェ"
    case dessert = "デザート"
    case any = "何でも"
    
    var emoji: String {
        switch self {
        case .japanese: return "🍱"
        case .italian: return "🍝"
        case .chinese: return "🥟"
        case .korean: return "🌶️"
        case .french: return "🥖"
        case .ramen: return "🍜"
        case .sushi: return "🍣"
        case .yakiniku: return "🥩"
        case .cafe: return "☕️"
        case .dessert: return "🍰"
        case .any: return "🍽️"
        }
    }
}

struct WeatherInfo: Equatable {
    let temperature: Double
    let condition: String
    let description: String
    let isRainy: Bool
    let humidity: Int
}

struct DateSpot {
    let id = UUID()
    let name: String
    let type: String
    let description: String
    let isIndoor: Bool
    let priceRange: String
    let rating: Double
    let openHours: String
    let location: String
    let address: String
    let nearestStation: String
}

struct Restaurant {
    let id = UUID()
    let name: String
    let cuisine: String
    let foodCategory: FoodCategoryType
    let atmosphere: String
    let priceRange: String
    let rating: Double
    let location: String
    let address: String
    let nearestStation: String
    let distance: String?
}

class DatePlanViewModel: ObservableObject {
    @Published var selectedMood: MoodType = .casual
    @Published var moodIntensity: Double = 3.0
    @Published var relationship: RelationshipType = .dating
    @Published var selectedFoodCategory: FoodCategoryType = .any
    @Published var weatherInfo: WeatherInfo?
    @Published var suggestedSpots: [DateSpot] = []
    @Published var suggestedRestaurants: [Restaurant] = []
    @Published var nearbyRestaurants: [Restaurant] = []
    @Published var isLoading = false
    
    func generateSuggestions() {
        isLoading = true
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            self.suggestedSpots = self.filterSpotsByMoodAndWeather()
            self.suggestedRestaurants = self.filterRestaurantsByMood()
            self.isLoading = false
        }
    }
    
    private func filterSpotsByMoodAndWeather() -> [DateSpot] {
        var filteredSpots = DateSpot.sampleSpots
        
        if let weather = weatherInfo, weather.isRainy {
            filteredSpots = filteredSpots.filter { $0.isIndoor }
        }
        
        switch selectedMood {
        case .active:
            filteredSpots = filteredSpots.filter { 
                $0.type == "公園" || $0.type == "観光地" || $0.type == "テーマパーク" || $0.type == "水族館"
            }
        case .relax:
            filteredSpots = filteredSpots.filter { 
                $0.type == "美術館" || $0.type == "公園" || $0.type == "庭園" || $0.type == "書店・カフェ"
            }
        case .romantic:
            filteredSpots = filteredSpots.filter { 
                $0.type == "観光地" || $0.type == "展望台" || $0.type == "デジタルアート" || $0.type == "庭園"
            }
        case .adventure:
            filteredSpots = filteredSpots.filter { 
                $0.type == "テーマパーク" || $0.type == "展望台" || $0.type == "アトラクション"
            }
        case .casual:
            break
        }
        
        return Array(filteredSpots.shuffled().prefix(5))
    }
    
    private func filterRestaurantsByMood() -> [Restaurant] {
        var filteredRestaurants = Restaurant.sampleRestaurants
        
        // 食べ物カテゴリーでフィルタリング
        if selectedFoodCategory != .any {
            filteredRestaurants = filteredRestaurants.filter { 
                $0.foodCategory == selectedFoodCategory 
            }
        }
        
        // 気分でさらにフィルタリング
        switch selectedMood {
        case .romantic:
            filteredRestaurants = filteredRestaurants.filter { 
                $0.atmosphere.contains("ロマンチック") || $0.atmosphere.contains("おしゃれ") || $0.atmosphere.contains("高級")
            }
        case .casual:
            filteredRestaurants = filteredRestaurants.filter { 
                $0.atmosphere.contains("カジュアル") || $0.atmosphere.contains("ファミリー")
            }
        case .relax:
            filteredRestaurants = filteredRestaurants.filter { 
                $0.atmosphere.contains("おしゃれ") || $0.atmosphere.contains("カフェ")
            }
        default:
            break
        }
        
        return Array(filteredRestaurants.shuffled().prefix(5))
    }
    
    func getNearbyRestaurants(for spot: DateSpot) -> [Restaurant] {
        // 選択されたスポットと同じ最寄駅のレストランを取得
        var nearbyRestaurants = Restaurant.sampleRestaurants.filter { restaurant in
            restaurant.nearestStation == spot.nearestStation
        }
        
        // 食べ物カテゴリーでフィルタリング
        if selectedFoodCategory != .any {
            nearbyRestaurants = nearbyRestaurants.filter { 
                $0.foodCategory == selectedFoodCategory 
            }
        }
        
        // 足りない場合は近隣駅のレストランも追加
        if nearbyRestaurants.count < 3 {
            let additionalRestaurants = Restaurant.sampleRestaurants.filter { restaurant in
                restaurant.nearestStation != spot.nearestStation && 
                (selectedFoodCategory == .any || restaurant.foodCategory == selectedFoodCategory)
            }.shuffled()
            
            nearbyRestaurants.append(contentsOf: additionalRestaurants.prefix(3 - nearbyRestaurants.count))
        }
        
        return Array(nearbyRestaurants.prefix(3))
    }
}