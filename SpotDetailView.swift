import SwiftUI

struct SpotDetailView: View {
    let spot: DateSpot
    @ObservedObject var viewModel: DatePlanViewModel
    @Environment(\.presentationMode) var presentationMode
    @State private var nearbyRestaurants: [Restaurant] = []
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    spotInfoSection
                    nearbyRestaurantsSection
                }
                .padding()
            }
            .navigationTitle(spot.name)
            .navigationBarTitleDisplayMode(.large)
            .navigationBarItems(
                trailing: Button("閉じる") {
                    presentationMode.wrappedValue.dismiss()
                }
            )
        }
        .onAppear {
            nearbyRestaurants = viewModel.getNearbyRestaurants(for: spot)
        }
    }
    
    private var spotInfoSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            // スポット基本情報
            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    Text(spot.type)
                        .font(.caption)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 4)
                        .background(Color.blue.opacity(0.2))
                        .foregroundColor(.blue)
                        .cornerRadius(8)
                    
                    Spacer()
                    
                    HStack(spacing: 4) {
                        Image(systemName: "star.fill")
                            .foregroundColor(.yellow)
                            .font(.caption)
                        Text(String(format: "%.1f", spot.rating))
                            .font(.subheadline)
                            .fontWeight(.medium)
                    }
                }
                
                Text(spot.description)
                    .font(.body)
                    .foregroundColor(.secondary)
                    .lineSpacing(4)
            }
            .padding()
            .background(Color(.systemGray6))
            .cornerRadius(12)
            
            // 詳細情報
            VStack(spacing: 12) {
                InfoRow(
                    icon: "location",
                    title: "エリア",
                    value: spot.location,
                    color: .red
                )
                
                InfoRow(
                    icon: "mappin.and.ellipse",
                    title: "住所",
                    value: spot.address,
                    color: .red
                )
                
                InfoRow(
                    icon: "clock",
                    title: "営業時間",
                    value: spot.openHours,
                    color: .green
                )
                
                InfoRow(
                    icon: "yensign.circle",
                    title: "料金",
                    value: spot.priceRange,
                    color: .orange
                )
                
                InfoRow(
                    icon: spot.isIndoor ? "house" : "sun.max",
                    title: "タイプ",
                    value: spot.isIndoor ? "屋内" : "屋外",
                    color: spot.isIndoor ? .blue : .yellow
                )
            }
            .padding()
            .background(Color(.systemGray6))
            .cornerRadius(12)
        }
    }
    
    private var nearbyRestaurantsSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Image(systemName: "fork.knife")
                    .foregroundColor(.orange)
                Text("近くの飲食店")
                    .font(.headline)
                    .fontWeight(.semibold)
                Spacer()
            }
            
            if nearbyRestaurants.isEmpty {
                VStack(spacing: 8) {
                    Image(systemName: "magnifyingglass")
                        .font(.title2)
                        .foregroundColor(.secondary)
                    Text("選択した食べ物カテゴリーに\n該当するレストランが\n見つかりませんでした")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 40)
            } else {
                LazyVStack(spacing: 12) {
                    ForEach(nearbyRestaurants, id: \.id) { restaurant in
                        NearbyRestaurantCard(restaurant: restaurant)
                    }
                }
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}

struct InfoRow: View {
    let icon: String
    let title: String
    let value: String
    let color: Color
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .foregroundColor(color)
                .frame(width: 20)
            
            Text(title)
                .font(.subheadline)
                .fontWeight(.medium)
                .frame(width: 60, alignment: .leading)
            
            Text(value)
                .font(.subheadline)
                .foregroundColor(.secondary)
            
            Spacer()
        }
    }
}

struct NearbyRestaurantCard: View {
    let restaurant: Restaurant
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(restaurant.name)
                        .font(.subheadline)
                        .fontWeight(.semibold)
                    
                    HStack(spacing: 8) {
                        Text(restaurant.foodCategory.emoji)
                            .font(.caption)
                        
                        Text(restaurant.cuisine)
                            .font(.caption)
                            .padding(.horizontal, 6)
                            .padding(.vertical, 2)
                            .background(Color.orange.opacity(0.2))
                            .foregroundColor(.orange)
                            .cornerRadius(4)
                    }
                }
                
                Spacer()
                
                VStack(alignment: .trailing, spacing: 4) {
                    HStack(spacing: 2) {
                        Image(systemName: "star.fill")
                            .foregroundColor(.yellow)
                            .font(.caption2)
                        Text(String(format: "%.1f", restaurant.rating))
                            .font(.caption)
                            .fontWeight(.medium)
                    }
                    
                    if let distance = restaurant.distance {
                        Text(distance)
                            .font(.caption2)
                            .foregroundColor(.secondary)
                    }
                }
            }
            
            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text(restaurant.atmosphere)
                        .font(.caption2)
                        .foregroundColor(.secondary)
                    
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
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(8)
        .shadow(color: Color.black.opacity(0.05), radius: 1, x: 0, y: 1)
    }
}

#Preview {
    SpotDetailView(
        spot: DateSpot.sampleSpots[0],
        viewModel: DatePlanViewModel()
    )
}
