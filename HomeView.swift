import SwiftUI

struct HomeView: View {
    @StateObject private var viewModel = DatePlanViewModel()
    @StateObject private var weatherService = WeatherService()
    @State private var showingSuggestions = false
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 24) {
                    headerSection
                    weatherSection
                    moodSelectionSection
                    relationshipSection
                    foodCategorySection
                    generateButton
                }
                .padding()
            }
            .navigationTitle("DatePlan")
            .onAppear {
                weatherService.requestLocationAndWeather()
            }
            .onChange(of: weatherService.weatherInfo) { weatherInfo in
                viewModel.weatherInfo = weatherInfo
            }
            .sheet(isPresented: $showingSuggestions) {
                SuggestionView(viewModel: viewModel)
            }
        }
    }
    
    private var headerSection: some View {
        VStack(spacing: 8) {
            Text("今日のデートプランを")
                .font(.title2)
                .fontWeight(.medium)
            
            Text("見つけましょう！")
                .font(.title)
                .fontWeight(.bold)
                .foregroundColor(.pink)
        }
        .padding(.top)
    }
    
    private var weatherSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: "cloud.sun")
                    .foregroundColor(.orange)
                Text("今日の天気")
                    .font(.headline)
                    .fontWeight(.semibold)
                Spacer()
            }
            
            if let weather = weatherService.weatherInfo {
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("\(Int(weather.temperature))°C")
                            .font(.title2)
                            .fontWeight(.bold)
                        Text(weather.condition)
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    
                    Spacer()
                    
                    VStack(alignment: .trailing, spacing: 4) {
                        Text("湿度: \(weather.humidity)%")
                            .font(.caption)
                            .foregroundColor(.secondary)
                        Text(weather.description)
                            .font(.caption)
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.trailing)
                    }
                }
            } else if let error = weatherService.locationError {
                Text(error)
                    .font(.caption)
                    .foregroundColor(.red)
            } else {
                HStack {
                    ProgressView()
                        .scaleEffect(0.8)
                    Text("天気情報を取得中...")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
    
    private var moodSelectionSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Image(systemName: "heart.circle")
                    .foregroundColor(.pink)
                Text("今日の気分")
                    .font(.headline)
                    .fontWeight(.semibold)
                Spacer()
            }
            
            LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 2), spacing: 12) {
                ForEach(MoodType.allCases, id: \.self) { mood in
                    MoodCard(
                        mood: mood,
                        isSelected: viewModel.selectedMood == mood
                    ) {
                        viewModel.selectedMood = mood
                    }
                }
            }
            
            VStack(alignment: .leading, spacing: 8) {
                Text("気分の強さ: \(Int(viewModel.moodIntensity))")
                    .font(.subheadline)
                    .fontWeight(.medium)
                
                Slider(value: $viewModel.moodIntensity, in: 1...5, step: 1)
                    .accentColor(.pink)
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
    
    private var relationshipSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Image(systemName: "person.2.circle")
                    .foregroundColor(.blue)
                Text("関係性")
                    .font(.headline)
                    .fontWeight(.semibold)
                Spacer()
            }
            
            HStack(spacing: 12) {
                ForEach(RelationshipType.allCases, id: \.self) { relationship in
                    RelationshipCard(
                        relationship: relationship,
                        isSelected: viewModel.relationship == relationship
                    ) {
                        viewModel.relationship = relationship
                    }
                }
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
    
    private var foodCategorySection: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Image(systemName: "fork.knife.circle")
                    .foregroundColor(.orange)
                Text("何が食べたい？")
                    .font(.headline)
                    .fontWeight(.semibold)
                Spacer()
            }
            
            LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 3), spacing: 12) {
                ForEach(FoodCategoryType.allCases, id: \.self) { category in
                    FoodCategoryCard(
                        category: category,
                        isSelected: viewModel.selectedFoodCategory == category
                    ) {
                        viewModel.selectedFoodCategory = category
                    }
                }
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
    
    private var generateButton: some View {
        Button(action: {
            viewModel.generateSuggestions()
            showingSuggestions = true
        }) {
            HStack {
                if viewModel.isLoading {
                    ProgressView()
                        .scaleEffect(0.8)
                        .progressViewStyle(CircularProgressViewStyle(tint: .white))
                } else {
                    Image(systemName: "sparkles")
                    Text("デートプランを提案してもらう")
                        .fontWeight(.semibold)
                }
            }
            .frame(maxWidth: .infinity)
            .padding()
            .background(Color.pink)
            .foregroundColor(.white)
            .cornerRadius(12)
        }
        .disabled(viewModel.isLoading)
    }
}

struct MoodCard: View {
    let mood: MoodType
    let isSelected: Bool
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            VStack(spacing: 8) {
                Text(mood.emoji)
                    .font(.title)
                
                Text(mood.rawValue)
                    .font(.caption)
                    .fontWeight(.medium)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 16)
            .background(isSelected ? Color.pink.opacity(0.2) : Color.white)
            .foregroundColor(isSelected ? .pink : .primary)
            .cornerRadius(8)
            .overlay(
                RoundedRectangle(cornerRadius: 8)
                    .stroke(isSelected ? Color.pink : Color.clear, lineWidth: 2)
            )
        }
    }
}

struct RelationshipCard: View {
    let relationship: RelationshipType
    let isSelected: Bool
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            VStack(spacing: 4) {
                Text(relationship.emoji)
                    .font(.title2)
                
                Text(relationship.rawValue)
                    .font(.caption)
                    .fontWeight(.medium)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 12)
            .background(isSelected ? Color.blue.opacity(0.2) : Color.white)
            .foregroundColor(isSelected ? .blue : .primary)
            .cornerRadius(8)
            .overlay(
                RoundedRectangle(cornerRadius: 8)
                    .stroke(isSelected ? Color.blue : Color.clear, lineWidth: 2)
            )
        }
    }
}

struct FoodCategoryCard: View {
    let category: FoodCategoryType
    let isSelected: Bool
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            VStack(spacing: 6) {
                Text(category.emoji)
                    .font(.title3)
                
                Text(category.rawValue)
                    .font(.caption2)
                    .fontWeight(.medium)
                    .multilineTextAlignment(.center)
                    .lineLimit(2)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 12)
            .padding(.horizontal, 8)
            .background(isSelected ? Color.orange.opacity(0.2) : Color.white)
            .foregroundColor(isSelected ? .orange : .primary)
            .cornerRadius(8)
            .overlay(
                RoundedRectangle(cornerRadius: 8)
                    .stroke(isSelected ? Color.orange : Color.clear, lineWidth: 2)
            )
        }
    }
}

#Preview {
    HomeView()
}