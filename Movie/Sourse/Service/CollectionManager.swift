import Foundation


class CollectionManager {
    static let shared = CollectionManager()
    
    private let  collectionsKey = "userCollection"
    private(set) var collections: [MovieCollection] = []
    
    private init() {
        loadCollections()
    }
    
    private func loadCollections() {
        if let saveData = UserDefaults.standard.data(forKey: collectionsKey) {
            if let dec = try? JSONDecoder().decode([MovieCollection].self, from: saveData) {
                collections = dec
            }
            else {
                createBaseCollection()
            }
        }
        else {
            createBaseCollection()
        }
    }
    
    private func createBaseCollection() {
        collections = [
            MovieCollection(
                id: "favorites",
                name: "Избранное",
                iconName: "heart"
            )
        ]
        saveCollection()
    }
    
    private func saveCollection() {
        if let encode = try? JSONEncoder().encode(collections) {
            UserDefaults.standard.set(encode, forKey: collectionsKey)
        }
    }
    
    func addCollection(name: String, iconName: String) {
        let newCollection = MovieCollection(
            id: UUID().uuidString,
            name: name,
            iconName: iconName
        )
        collections.append(newCollection)
        saveCollection()
    }
    
    func deleteCollection(id: String) {
        guard id != "favorites" else {
            return
        }
        collections.removeAll { $0.id == id }
        saveCollection()
    }
    
    func editCollection(id: String, newName: String, newIcon:String) {
        if let index = collections.firstIndex(where: { $0.id == id }) {
            collections[index].name = newName
            collections[index].iconName = newIcon
            saveCollection()
        }
        
    }
}

