import SwiftUI

enum GiftTheme {
    static let gold = Color(red: 1.00, green: 0.70, blue: 0.00)
    static let orange = Color(red: 1.00, green: 0.43, blue: 0.00)
    static let text = Color.white

    static var background: LinearGradient {
        LinearGradient(
            stops: [
                .init(color: Color(red: 0.22, green: 0.20, blue: 0.12), location: 0),
                .init(color: Color(red: 0.12, green: 0.12, blue: 0.065), location: 0.56),
                .init(color: Color(red: 0.035, green: 0.04, blue: 0.022), location: 1)
            ],
            startPoint: .top,
            endPoint: .bottom
        )
    }
}
