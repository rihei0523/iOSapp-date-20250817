import SwiftUI

struct SuggestionView: View {
    @ObservedObject var viewModel: DatePlanViewModel
    @Environment(\.presentationMode) var presentationMode
    @State private var selectedTab = 0
    @State private var selectedSpot: DateSpot?
    @State private var showingSpotDetail = false
    
    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                headerSection
                
                Picker("", selection: $selectedTab) {
                    Text("スポット").tag(0)
                    Text("レストラン").tag(1)
                }
                .pickerStyle(SegmentedPickerStyle())
                .padding()
                
                TabView(selection: $selectedTab) {
                    spotsTab.tag(0)
                    restaurantsTab.tag(1)
                }
                .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
            }
            .navigationBarTitleDisplayMode(.inline)
            .navigationBarItems(
                leading: Button("閉じる") {
                    presentationMode.wrappedValue.dismiss()
                }
            )
            .sheet(isPresented: $showingSpotDetail) {
                if let spot = selectedSpot {
                    SpotDetailView(spot: spot, viewModel: viewModel)
                }
            }
        }
        .onAppear {
            if viewModel.suggestedSpots.isEmpty {
                viewModel.generateSuggestions()
            }
        }
    }
    
    private var headerSection: some View {
        VStack(spacing: 8) {
            Text("おすすめデートプラン")
                .font(.title2)
                .fontWeight(.bold)
            
            VStack(spacing: 4) {
                HStack {
                    Text("\(viewModel.selectedMood.emoji) \(viewModel.selectedMood.rawValue)")
                    Text("•")
                    Text("\(viewModel.relationship.emoji) \(viewModel.relationship.rawValue)")
                }
                .font(.subheadline)
                .foregroundColor(.secondary)
                
                HStack {
                    Text("\(viewModel.selectedFoodCategory.emoji) \(viewModel.selectedFoodCategory.rawValue)")
                        .font(.caption)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 2)
                        .background(Color.orange.opacity(0.2))
                        .foregroundColor(.orange)
                        .cornerRadius(4)
                }
            }
        }
        .padding()
        .background(Color(.systemGray6))
    }
    
    private var spotsTab: some View {
        ScrollView {
            LazyVStack(spacing: 16) {
                if viewModel.isLoading {
                    loadingView
                } else {
                    ForEach(viewModel.suggestedSpots, id: \.id) { spot in
                        SpotCard(spot: spot) {
                            selectedSpot = spot
                            showingSpotDetail = true
                        }
                    }
                }
            }
            .padding()
        }
    }
    
    private var restaurantsTab: some View {
        ScrollView {
            LazyVStack(spacing: 16) {
                if viewModel.isLoading {
                    loadingView
                } else {
                    ForEach(viewModel.suggestedRestaurants, id: \.id) { restaurant in
                        RestaurantCard(restaurant: restaurant)
                    }
                }
            }
            .padding()
        }
    }
    
    private var loadingView: some View {
        VStack(spacing: 16) {
            ProgressView()
                .scaleEffect(1.2)
            
            Text("あなたにぴったりの\nデートプランを提案中...")
                .font(.subheadline)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding(.top, 100)
    }
}

struct SpotCard: View {
    let spot: DateSpot
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(spot.name)
                        .font(.headline)
                        .fontWeight(.semibold)
                    
                    Text(spot.type)
                        .font(.caption)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 2)
                        .background(Color.blue.opacity(0.2))
                        .foregroundColor(.blue)
                        .cornerRadius(4)
                }
                
                Spacer()
                
                VStack(alignment: .trailing, spacing: 4) {
                    HStack(spacing: 2) {
                        Image(systemName: "star.fill")
                            .foregroundColor(.yellow)
                            .font(.caption)
                        Text(String(format: "%.1f", spot.rating))
                            .font(.caption)
                            .fontWeight(.medium)
                    }
                    
                    Text(spot.isIndoor ? "屋内" : "屋外")
                        .font(.caption2)
                        .foregroundColor(.secondary)
                }
            }
            
            Text(spot.description)
                .font(.subheadline)
                .foregroundColor(.secondary)
                .lineLimit(3)
            
            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Label(spot.location, systemImage: "location")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    
                    Spacer()
                    
                    Text(spot.priceRange)
                        .font(.caption)
                        .fontWeight(.medium)
                        .foregroundColor(.green)
                }
                
                HStack {
                    Image(systemName: "mappin.circle")
                        .foregroundColor(.red)
                        .font(.caption2)
                    Text(spot.address)
                        .font(.caption2)
                        .foregroundColor(.secondary)
                        .lineLimit(1)
                    Spacer()
                }
            }
            
            HStack {
                Label(spot.openHours, systemImage: "clock")
                    .font(.caption)
                    .foregroundColor(.secondary)
                
                Spacer()
                
                Text("タップして詳細を見る")
                    .font(.caption)
                    .foregroundColor(.blue)
            }
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.1), radius: 2, x: 0, y: 1)
        }
        .buttonStyle(PlainButtonStyle())
    }
}

struct RestaurantCard: View {
    let restaurant: Restaurant
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(restaurant.name)
                        .font(.headline)
                        .fontWeight(.semibold)
                    
                    Text(restaurant.cuisine)
                        .font(.caption)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 2)
                        .background(Color.orange.opacity(0.2))
                        .foregroundColor(.orange)
                        .cornerRadius(4)
                }
                
                Spacer()
                
                VStack(alignment: .trailing, spacing: 4) {
                    HStack(spacing: 2) {
                        Image(systemName: "star.fill")
                            .foregroundColor(.yellow)
                            .font(.caption)
                        Text(String(format: "%.1f", restaurant.rating))
                            .font(.caption)
                            .fontWeight(.medium)
                    }
                    
                    Text(restaurant.atmosphere)
                        .font(.caption2)
                        .foregroundColor(.secondary)
                }
            }
            
            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Label(restaurant.location, systemImage: "location")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    
                    if let distance = restaurant.distance {
                        Text("• \(distance)")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    
                    Spacer()
                    
                    Text(restaurant.priceRange)
                        .font(.caption)
                        .fontWeight(.medium)
                        .foregroundColor(.green)
                }
                
                HStack {
                    Image(systemName: "mappin.circle")
                        .foregroundColor(.red)
                        .font(.caption2)
                    Text(restaurant.address)
                        .font(.caption2)
                        .foregroundColor(.secondary)
                        .lineLimit(1)
                    Spacer()
                }
            }
            
            HStack {
                Spacer()
                
                Button("予約サイトへ") {
                    
                }
                .font(.caption)
                .foregroundColor(.blue)
            }
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.1), radius: 2, x: 0, y: 1)
    }
}

#Preview {
    SuggestionView(viewModel: DatePlanViewModel())
}