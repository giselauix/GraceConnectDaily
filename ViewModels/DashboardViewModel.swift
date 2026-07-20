import Foundation
import Combine

final class DashboardViewModel: ObservableObject {

    func greeting(for date: Date = Date()) -> String {
        let hour = Calendar.current.component(.hour, from: date)

        switch hour {
        case 5..<12:
            return "Good Morning"
        case 12..<17:
            return "Good Afternoon"
        default:
            return "Good Evening"
        }
    }

    func formattedDate(for date: Date = Date()) -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .full
        return formatter.string(from: date)
    }

    func encouragement(totalPrayers: Int) -> String {
        if totalPrayers == 0 {
            return "Start your prayer journey today."
        } else if totalPrayers < 5 {
            return "Every prayer brings you closer to God."
        } else if totalPrayers < 15 {
            return "Keep growing in faith each day."
        } else {
            return "Your prayer life is becoming a beautiful testimony."
        }
    }
}
