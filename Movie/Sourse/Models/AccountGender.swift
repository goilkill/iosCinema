enum AccountGender: Int, CaseIterable {
    case male = 0
    case female = 1

    var title: String {
        switch self {
        case .male:
            return "Мужчина"
        case .female:
            return "Женщина"
        }
    }
}
