import SwiftUI

struct GiftOffer: Identifiable, Equatable {
    
    let id = UUID()
    
    let brand: String
    let percent: String
    let line1: String
    let line2: String
    
    let colors: [Color]
    let accentSymbol: String
}


// MARK: - Sample Offers

extension GiftOffer {
    
    static let samples: [GiftOffer] = [
        
        // MARK: Shopping
        
        .init(
            brand: "AMAZON",
            percent: "50%",
            line1: "cashback",
            line2: "up to ₹1000",
            colors: .amazonGradient,
            accentSymbol: "shippingbox.fill"
        ),
        
        .init(
            brand: "FLIPKART",
            percent: "40%",
            line1: "cashback",
            line2: "up to ₹800",
            colors: .flipkartGradient,
            accentSymbol: "bag.fill"
        ),
        
        
        // MARK: Fashion
        
        .init(
            brand: "MYNTRA",
            percent: "45%",
            line1: "cashback",
            line2: "up to ₹1000",
            colors: .myntraGradient,
            accentSymbol: "tshirt.fill"
        ),
        
        .init(
            brand: "AJIO",
            percent: "40%",
            line1: "cashback",
            line2: "up to ₹750",
            colors: .ajioGradient,
            accentSymbol: "hanger"
        ),
        
        
        // MARK: Beauty
        
        .init(
            brand: "NYKAA",
            percent: "35%",
            line1: "cashback",
            line2: "up to ₹700",
            colors: .nykaaGradient,
            accentSymbol: "sparkles"
        ),
        
        
        // MARK: Food
        
        .init(
            brand: "SWIGGY",
            percent: "50%",
            line1: "cashback",
            line2: "up to ₹500",
            colors: .swiggyGradient,
            accentSymbol: "takeoutbag.and.cup.and.straw.fill"
        ),
        
        .init(
            brand: "ZOMATO",
            percent: "50%",
            line1: "cashback",
            line2: "up to ₹500",
            colors: .zomatoGradient,
            accentSymbol: "fork.knife"
        ),
        
        .init(
            brand: "KFC",
            percent: "40%",
            line1: "cashback",
            line2: "up to ₹500",
            colors: .kfcGradient,
            accentSymbol: "takeoutbag.and.cup.and.straw.fill"
        ),
        
        .init(
            brand: "McDONALD'S",
            percent: "40%",
            line1: "cashback",
            line2: "up to ₹500",
            colors: .mcdonaldsGradient,
            accentSymbol: "fork.knife"
        ),
        
        
        // MARK: Travel
        
        .init(
            brand: "MAKEMYTRIP",
            percent: "30%",
            line1: "cashback",
            line2: "up to ₹1500",
            colors: .makeMyTripGradient,
            accentSymbol: "airplane"
        ),
        
        .init(
            brand: "GOIBIBO",
            percent: "30%",
            line1: "cashback",
            line2: "up to ₹1200",
            colors: .goibiboGradient,
            accentSymbol: "airplane.departure"
        ),
        
        .init(
            brand: "REDBUS",
            percent: "25%",
            line1: "cashback",
            line2: "up to ₹500",
            colors: .redBusGradient,
            accentSymbol: "bus.fill"
        ),
        
        .init(
            brand: "UBER",
            percent: "30%",
            line1: "cashback",
            line2: "up to ₹500",
            colors: .uberGradient,
            accentSymbol: "car.fill"
        ),
        
        
        // MARK: Grocery
        
        .init(
            brand: "BLINKIT",
            percent: "35%",
            line1: "cashback",
            line2: "up to ₹500",
            colors: .blinkitGradient,
            accentSymbol: "cart.fill"
        ),
        
        .init(
            brand: "ZEPTO",
            percent: "35%",
            line1: "cashback",
            line2: "up to ₹500",
            colors: .zeptoGradient,
            accentSymbol: "bolt.fill"
        )
    ]
}


// MARK: - Brand UI Properties

extension GiftOffer {
    
    /// Automatically changes foreground content for brighter cards.
    var contentColor: Color {
        switch brand.uppercased() {
            
        case "BLINKIT":
            return Color.black.opacity(0.82)
            
        default:
            return .white
        }
    }
}


// MARK: - Brand Gradients

extension Array where Element == Color {
    
    static let amazonGradient: [Color] = [
        Color(hex: "#FF9900"),
        Color(hex: "#C96A00")
    ]
    
    static let flipkartGradient: [Color] = [
        Color(hex: "#2874F0"),
        Color(hex: "#174EA6")
    ]
    
    static let myntraGradient: [Color] = [
        Color(hex: "#FF3F6C"),
        Color(hex: "#FF905A")
    ]
    
    static let ajioGradient: [Color] = [
        Color(hex: "#2C4152"),
        Color(hex: "#16232D")
    ]
    
    static let nykaaGradient: [Color] = [
        Color(hex: "#FC2779"),
        Color(hex: "#B91458")
    ]
    
    static let swiggyGradient: [Color] = [
        Color(hex: "#FC8019"),
        Color(hex: "#D95A00")
    ]
    
    static let zomatoGradient: [Color] = [
        Color(hex: "#E23744"),
        Color(hex: "#9E1721")
    ]
    
    static let kfcGradient: [Color] = [
        Color(hex: "#E4002B"),
        Color(hex: "#8E001B")
    ]
    
    static let mcdonaldsGradient: [Color] = [
        Color(hex: "#DA291C"),
        Color(hex: "#9E1710")
    ]
    
    static let makeMyTripGradient: [Color] = [
        Color(hex: "#E12D2D"),
        Color(hex: "#1687D9")
    ]
    
    static let goibiboGradient: [Color] = [
        Color(hex: "#F16622"),
        Color(hex: "#1B75BB")
    ]
    
    static let redBusGradient: [Color] = [
        Color(hex: "#D84E55"),
        Color(hex: "#9F2930")
    ]
    
    static let uberGradient: [Color] = [
        Color(hex: "#111111"),
        Color(hex: "#454545")
    ]
    
    static let blinkitGradient: [Color] = [
        Color(hex: "#F8CB46"),
        Color(hex: "#E5A900")
    ]
    
    static let zeptoGradient: [Color] = [
        Color(hex: "#5B2D8B"),
        Color(hex: "#A84AC4")
    ]
}


// MARK: - HEX Color Support

extension Color {
    
    init(hex: String) {
        let hex = hex
            .trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        
        let red: UInt64
        let green: UInt64
        let blue: UInt64
        let alpha: UInt64
        
        switch hex.count {
            
        case 3:
            (red, green, blue, alpha) = (
                (int >> 8) * 17,
                (int >> 4 & 0xF) * 17,
                (int & 0xF) * 17,
                255
            )
            
        case 6:
            (red, green, blue, alpha) = (
                int >> 16,
                int >> 8 & 0xFF,
                int & 0xFF,
                255
            )
            
        case 8:
            (red, green, blue, alpha) = (
                int >> 24,
                int >> 16 & 0xFF,
                int >> 8 & 0xFF,
                int & 0xFF
            )
            
        default:
            (red, green, blue, alpha) = (0, 0, 0, 255)
        }
        
        self.init(
            .sRGB,
            red: Double(red) / 255,
            green: Double(green) / 255,
            blue: Double(blue) / 255,
            opacity: Double(alpha) / 255
        )
    }
}
