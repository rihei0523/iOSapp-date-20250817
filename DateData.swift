import Foundation

extension DateSpot {
    static let sampleSpots = [
        // 渋谷エリア
        DateSpot(name: "渋谷スカイ", type: "展望台", description: "渋谷の街を360度見渡せる屋上展望施設", isIndoor: false, priceRange: "¥2,000", rating: 4.4, openHours: "9:00-23:00", location: "渋谷", address: "東京都渋谷区渋谷2-24-12 渋谷スクランブルスクエア", nearestStation: "渋谷"),
        DateSpot(name: "渋谷センター街", type: "街歩き", description: "若者の街、ファッションやグルメが充実", isIndoor: false, priceRange: "無料", rating: 4.0, openHours: "24時間", location: "渋谷", address: "東京都渋谷区宇田川町", nearestStation: "渋谷"),
        DateSpot(name: "代々木公園", type: "公園", description: "都心のオアシス、四季折々の自然が楽しめる広大な公園", isIndoor: false, priceRange: "無料", rating: 4.2, openHours: "5:00-17:00", location: "渋谷", address: "東京都渋谷区代々木神園町2-1", nearestStation: "渋谷"),
        DateSpot(name: "Shibuya Parco", type: "ショッピング", description: "最新のファッションとポップカルチャーの発信地", isIndoor: true, priceRange: "無料", rating: 4.1, openHours: "10:00-21:00", location: "渋谷", address: "東京都渋谷区宇田川町15-1", nearestStation: "渋谷"),
        DateSpot(name: "渋谷ヒカリエ", type: "複合施設", description: "ショッピング、レストラン、展望台が一体となった複合施設", isIndoor: true, priceRange: "無料", rating: 4.2, openHours: "10:00-21:00", location: "渋谷", address: "東京都渋谷区渋谷2-21-1", nearestStation: "渋谷"),
        
        // 新宿エリア
        DateSpot(name: "新宿御苑", type: "庭園", description: "都心にある美しい庭園、桜の名所としても有名", isIndoor: false, priceRange: "¥500", rating: 4.5, openHours: "9:00-16:30", location: "新宿", address: "東京都新宿区内藤町11", nearestStation: "新宿"),
        DateSpot(name: "東京都庁展望室", type: "展望台", description: "無料で楽しめる東京の絶景スポット", isIndoor: true, priceRange: "無料", rating: 4.1, openHours: "9:30-17:30", location: "新宿", address: "東京都新宿区西新宿2-8-1", nearestStation: "新宿"),
        DateSpot(name: "ルミネtheよしもと", type: "エンターテイメント", description: "お笑いライブが楽しめる劇場", isIndoor: true, priceRange: "¥2,000-4,000", rating: 4.0, openHours: "公演による", location: "新宿", address: "東京都新宿区新宿3-38-2 ルミネ新宿 ルミネ2", nearestStation: "新宿"),
        DateSpot(name: "新宿タカシマヤタイムズスクエア", type: "ショッピング", description: "ファッション、雑貨、レストランが充実の大型商業施設", isIndoor: true, priceRange: "無料", rating: 4.0, openHours: "10:00-20:30", location: "新宿", address: "東京都渋谷区千駄ヶ谷5-24-2", nearestStation: "新宿"),
        DateSpot(name: "歌舞伎町", type: "街歩き", description: "日本最大の歓楽街、夜の雰囲気を楽しめる", isIndoor: false, priceRange: "無料", rating: 3.8, openHours: "24時間", location: "新宿", address: "東京都新宿区歌舞伎町1丁目", nearestStation: "新宿"),
        
        // 原宿・表参道エリア
        DateSpot(name: "竹下通り", type: "街歩き", description: "原宿の象徴的な通り、若者文化の発信地", isIndoor: false, priceRange: "無料", rating: 3.8, openHours: "24時間", location: "原宿", address: "東京都渋谷区神宮前1丁目", nearestStation: "原宿"),
        DateSpot(name: "表参道ヒルズ", type: "ショッピング", description: "おしゃれなブランドが集まる表参道のランドマーク", isIndoor: true, priceRange: "無料", rating: 4.1, openHours: "11:00-21:00", location: "表参道", address: "東京都渋谷区神宮前4-12-10", nearestStation: "表参道"),
        DateSpot(name: "明治神宮", type: "神社", description: "都心の中の静寂な神社、パワースポットとしても人気", isIndoor: false, priceRange: "無料", rating: 4.4, openHours: "5:00-18:00", location: "原宿", address: "東京都渋谷区代々木神園町1-1", nearestStation: "原宿"),
        DateSpot(name: "ラフォーレ原宿", type: "ショッピング", description: "最先端のファッションが集まる原宿のランドマーク", isIndoor: true, priceRange: "無料", rating: 3.9, openHours: "11:00-20:00", location: "原宿", address: "東京都渋谷区神宮前1-11-6", nearestStation: "原宿"),
        DateSpot(name: "東急プラザ表参道原宿", type: "ショッピング", description: "屋上テラスからの景色も楽しめるショッピングモール", isIndoor: true, priceRange: "無料", rating: 4.0, openHours: "11:00-21:00", location: "原宿", address: "東京都渋谷区神宮前4-30-3", nearestStation: "原宿"),
        
        // 銀座エリア
        DateSpot(name: "銀座", type: "街歩き", description: "高級ブランドと老舗が立ち並ぶ大人の街", isIndoor: false, priceRange: "無料", rating: 4.3, openHours: "24時間", location: "銀座", address: "東京都中央区銀座", nearestStation: "銀座"),
        DateSpot(name: "歌舞伎座", type: "劇場", description: "伝統的な歌舞伎を楽しめる格式高い劇場", isIndoor: true, priceRange: "¥4,000-25,000", rating: 4.5, openHours: "公演による", location: "銀座", address: "東京都中央区銀座4-12-15", nearestStation: "銀座"),
        DateSpot(name: "銀座三越", type: "デパート", description: "老舗デパート、高級品からギフトまで充実", isIndoor: true, priceRange: "無料", rating: 4.2, openHours: "10:00-20:00", location: "銀座", address: "東京都中央区銀座4-6-16", nearestStation: "銀座"),
        DateSpot(name: "GINZA SIX", type: "ショッピングモール", description: "銀座最大級の商業施設、アートと文化の発信地", isIndoor: true, priceRange: "無料", rating: 4.3, openHours: "10:30-20:30", location: "銀座", address: "東京都中央区銀座6-10-1", nearestStation: "銀座"),
        DateSpot(name: "浜離宮恩賜庭園", type: "庭園", description: "江戸時代の大名庭園、東京湾を借景にした美しい庭園", isIndoor: false, priceRange: "¥300", rating: 4.2, openHours: "9:00-17:00", location: "汐留", address: "東京都中央区浜離宮庭園1-1", nearestStation: "銀座"),
        
        // 六本木エリア
        DateSpot(name: "六本木ヒルズ展望台", type: "展望台", description: "東京の夜景を一望できる屋上展望台", isIndoor: false, priceRange: "¥1,800", rating: 4.3, openHours: "10:00-23:00", location: "六本木", address: "東京都港区六本木6-10-1", nearestStation: "六本木")
    ]
}

extension Restaurant {
    static let sampleRestaurants = [
        // 渋谷エリア
        Restaurant(name: "一蘭 渋谷店", cuisine: "とんこつラーメン", foodCategory: .ramen, atmosphere: "カジュアル", priceRange: "¥1,000-2,000", rating: 4.0, location: "渋谷", address: "東京都渋谷区宇田川町13-7", nearestStation: "渋谷", distance: "徒歩2分"),
        Restaurant(name: "牛角 渋谷店", cuisine: "焼肉", foodCategory: .yakiniku, atmosphere: "カジュアル", priceRange: "¥2,500-4,000", rating: 3.8, location: "渋谷", address: "東京都渋谷区宇田川町25-4", nearestStation: "渋谷", distance: "徒歩3分"),
        Restaurant(name: "ピッツェリア・ダ・イーヴォ", cuisine: "ピザ", foodCategory: .italian, atmosphere: "カジュアル", priceRange: "¥2,000-4,000", rating: 4.2, location: "渋谷", address: "東京都渋谷区宇田川町31-2", nearestStation: "渋谷", distance: "徒歩7分"),
        Restaurant(name: "プルコギブラザーズ", cuisine: "プルコギ", foodCategory: .korean, atmosphere: "ファミリー", priceRange: "¥2,500-4,000", rating: 3.9, location: "渋谷", address: "東京都渋谷区宇田川町36-6", nearestStation: "渋谷", distance: "徒歩6分"),
        Restaurant(name: "パブロ チーズタルト", cuisine: "チーズタルト", foodCategory: .dessert, atmosphere: "カジュアル", priceRange: "¥800-2,000", rating: 4.0, location: "渋谷", address: "東京都渋谷区宇田川町21-1", nearestStation: "渋谷", distance: "徒歩3分"),
        Restaurant(name: "渋谷 すし三昧", cuisine: "寿司", foodCategory: .sushi, atmosphere: "カジュアル", priceRange: "¥2,000-4,000", rating: 4.1, location: "渋谷", address: "東京都渋谷区道玄坂2-10-12", nearestStation: "渋谷", distance: "徒歩5分"),
        Restaurant(name: "トラットリア ダ・イーノ", cuisine: "イタリアン", foodCategory: .italian, atmosphere: "おしゃれ", priceRange: "¥3,000-5,000", rating: 4.2, location: "渋谷", address: "東京都渋谷区神南1-22-3", nearestStation: "渋谷", distance: "徒歩8分"),
        Restaurant(name: "スターバックス 渋谷ツタヤ店", cuisine: "コーヒー", foodCategory: .cafe, atmosphere: "おしゃれ", priceRange: "¥500-1,500", rating: 4.0, location: "渋谷", address: "東京都渋谷区宇田川町21-6", nearestStation: "渋谷", distance: "徒歩1分"),
        
        // 新宿エリア
        Restaurant(name: "らーめん 山頭火", cuisine: "しおラーメン", foodCategory: .ramen, atmosphere: "カジュアル", priceRange: "¥1,000-1,800", rating: 3.9, location: "新宿", address: "東京都新宿区歌舞伎町1-5-3", nearestStation: "新宿", distance: "徒歩6分"),
        Restaurant(name: "鼎泰豊 新宿店", cuisine: "小籠包・中華", foodCategory: .chinese, atmosphere: "ファミリー", priceRange: "¥2,000-4,000", rating: 4.5, location: "新宿", address: "東京都渋谷区千駄ヶ谷5-24-2", nearestStation: "新宿", distance: "徒歩7分"),
        Restaurant(name: "韓国家庭料理 チャンス", cuisine: "家庭料理", foodCategory: .korean, atmosphere: "カジュアル", priceRange: "¥1,500-3,000", rating: 4.1, location: "新宿", address: "東京都新宿区歌舞伎町2-19-8", nearestStation: "新宿", distance: "徒歩4分"),
        Restaurant(name: "HARBS", cuisine: "ケーキ・スイーツ", foodCategory: .dessert, atmosphere: "おしゃれ", priceRange: "¥1,200-2,500", rating: 4.4, location: "新宿", address: "東京都新宿区新宿3-17-4", nearestStation: "新宿", distance: "徒歩6分"),
        Restaurant(name: "新宿 個室和食 石庭", cuisine: "和食", foodCategory: .japanese, atmosphere: "ロマンチック", priceRange: "¥4,000-8,000", rating: 4.3, location: "新宿", address: "東京都新宿区新宿3-36-6", nearestStation: "新宿", distance: "徒歩5分"),
        Restaurant(name: "ル・ブルギニオン", cuisine: "フレンチ", foodCategory: .french, atmosphere: "高級", priceRange: "¥8,000-15,000", rating: 4.4, location: "新宿", address: "東京都新宿区西新宿1-1-3", nearestStation: "新宿", distance: "徒歩9分"),
        Restaurant(name: "カフェ・ド・クリエ", cuisine: "コーヒー", foodCategory: .cafe, atmosphere: "カジュアル", priceRange: "¥400-1,200", rating: 3.8, location: "新宿", address: "東京都新宿区新宿3-38-1", nearestStation: "新宿", distance: "徒歩2分"),
        Restaurant(name: "和牛焼肉 安田", cuisine: "焼肉", foodCategory: .yakiniku, atmosphere: "高級", priceRange: "¥6,000-12,000", rating: 4.5, location: "新宿", address: "東京都新宿区歌舞伎町1-3-5", nearestStation: "新宿", distance: "徒歩7分"),
        
        // 原宿・表参道エリア
        Restaurant(name: "Bills 表参道", cuisine: "パンケーキ・カフェ", foodCategory: .cafe, atmosphere: "おしゃれ", priceRange: "¥2,000-3,000", rating: 4.2, location: "表参道", address: "東京都渋谷区神宮前4-30-3", nearestStation: "表参道", distance: "徒歩6分"),
        Restaurant(name: "エッグスンシングス", cuisine: "パンケーキ", foodCategory: .cafe, atmosphere: "カジュアル", priceRange: "¥1,500-2,500", rating: 3.9, location: "原宿", address: "東京都渋谷区神宮前4-3-15", nearestStation: "原宿", distance: "徒歩7分"),
        Restaurant(name: "ブルーシールカフェ", cuisine: "アイスクリーム・カフェ", foodCategory: .cafe, atmosphere: "カジュアル", priceRange: "¥1,000-2,000", rating: 4.0, location: "原宿", address: "東京都渋谷区神宮前6-7-1", nearestStation: "原宿", distance: "徒歩4分"),
        Restaurant(name: "パスタ・エ・バスタ", cuisine: "パスタ専門店", foodCategory: .italian, atmosphere: "おしゃれ", priceRange: "¥1,500-3,000", rating: 4.1, location: "表参道", address: "東京都港区南青山5-8-5", nearestStation: "表参道", distance: "徒歩4分"),
        Restaurant(name: "ロンハーマンカフェ", cuisine: "カリフォルニア料理", foodCategory: .cafe, atmosphere: "おしゃれ", priceRange: "¥2,000-3,500", rating: 4.2, location: "表参道", address: "東京都渋谷区神宮前5-4-25", nearestStation: "表参道", distance: "徒歩9分"),
        Restaurant(name: "グラム カフェ&パンケーキ", cuisine: "ふわふわパンケーキ", foodCategory: .dessert, atmosphere: "おしゃれ", priceRange: "¥1,800-2,800", rating: 4.1, location: "表参道", address: "東京都渋谷区神宮前6-8-5", nearestStation: "表参道", distance: "徒歩7分"),
        Restaurant(name: "原宿 竹下通り クレープ店", cuisine: "クレープ", foodCategory: .dessert, atmosphere: "カジュアル", priceRange: "¥500-1,000", rating: 3.7, location: "原宿", address: "東京都渋谷区神宮前1-8-2", nearestStation: "原宿", distance: "徒歩2分"),
        Restaurant(name: "表参道 鮨 久兵衛", cuisine: "寿司", foodCategory: .sushi, atmosphere: "高級", priceRange: "¥10,000-20,000", rating: 4.6, location: "表参道", address: "東京都港区南青山2-2-15", nearestStation: "表参道", distance: "徒歩8分"),
        
        // 銀座エリア
        Restaurant(name: "銀座久兵衛", cuisine: "寿司", foodCategory: .sushi, atmosphere: "高級", priceRange: "¥15,000-30,000", rating: 4.8, location: "銀座", address: "東京都中央区銀座8-7-6", nearestStation: "銀座", distance: "徒歩3分"),
        Restaurant(name: "レストラン・ロオジエ", cuisine: "フランス料理", foodCategory: .french, atmosphere: "高級", priceRange: "¥20,000-35,000", rating: 4.7, location: "銀座", address: "東京都中央区銀座7-5-5", nearestStation: "銀座", distance: "徒歩5分"),
        Restaurant(name: "銀座アスター", cuisine: "中華料理", foodCategory: .chinese, atmosphere: "高級", priceRange: "¥8,000-15,000", rating: 4.4, location: "銀座", address: "東京都中央区銀座6-4-12", nearestStation: "銀座", distance: "徒歩2分"),
        Restaurant(name: "Café de l'Ambre", cuisine: "コーヒー専門店", foodCategory: .cafe, atmosphere: "クラシック", priceRange: "¥800-2,000", rating: 4.5, location: "銀座", address: "東京都中央区銀座8-10-15", nearestStation: "銀座", distance: "徒歩4分"),
        Restaurant(name: "とんき 銀座店", cuisine: "とんかつ", foodCategory: .japanese, atmosphere: "カジュアル", priceRange: "¥2,000-3,000", rating: 4.3, location: "銀座", address: "東京都中央区銀座1-2-3", nearestStation: "銀座", distance: "徒歩6分"),
        Restaurant(name: "銀座 矢場とん", cuisine: "味噌カツ", foodCategory: .japanese, atmosphere: "カジュアル", priceRange: "¥1,500-2,500", rating: 4.1, location: "銀座", address: "東京都中央区銀座3-6-1", nearestStation: "銀座", distance: "徒歩5分"),
        Restaurant(name: "Pierre Hermé Paris 銀座店", cuisine: "マカロン・スイーツ", foodCategory: .dessert, atmosphere: "おしゃれ", priceRange: "¥1,000-3,000", rating: 4.6, location: "銀座", address: "東京都中央区銀座5-4-1", nearestStation: "銀座", distance: "徒歩4分"),
        Restaurant(name: "炭火焼肉 牛角 銀座店", cuisine: "焼肉", foodCategory: .yakiniku, atmosphere: "高級", priceRange: "¥5,000-8,000", rating: 4.2, location: "銀座", address: "東京都中央区銀座2-8-20", nearestStation: "銀座", distance: "徒歩7分"),
        
        // 六本木エリア
        Restaurant(name: "六本木 すきやばし次郎", cuisine: "寿司", foodCategory: .sushi, atmosphere: "高級", priceRange: "¥25,000-40,000", rating: 4.9, location: "六本木", address: "東京都港区六本木4-2-15", nearestStation: "六本木", distance: "徒歩5分")
    ]
}