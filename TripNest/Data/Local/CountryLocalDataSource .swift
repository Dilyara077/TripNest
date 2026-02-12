import CoreData

final class CountryLocalDataSource {
    
    private let context = CoreDataStack.shared.context
    
    func saveCountries(_ places: [Place]) {
        
        let fetchRequest: NSFetchRequest<NSFetchRequestResult> = CountryEntity.fetchRequest()
        let deleteRequest = NSBatchDeleteRequest(fetchRequest: fetchRequest)
        
        do {
            try context.execute(deleteRequest)
        } catch {
            print("Delete error:", error)
        }
        
        for place in places {
            let entity = CountryEntity(context: context)
            entity.id = place.id
            entity.name = place.name
            entity.region = place.description
            entity.imageURL = place.imageURL
        }
        
        do {
            try context.save()
        } catch {
            print("Save error:", error)
        }
    }
    
    func fetchCountries() -> [Place] {
        let request: NSFetchRequest<CountryEntity> = CountryEntity.fetchRequest()
        
        guard let result = try? context.fetch(request) else {
            return []
        }
        
        return result.map {
            Place(
                id: $0.id ?? "",
                name: $0.name ?? "",
                description: $0.region,
                imageURL: $0.imageURL,
                gallery: nil,
                rating: nil
            )
        }
    }
}
