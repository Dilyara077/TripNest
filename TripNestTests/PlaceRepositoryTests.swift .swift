import XCTest
@testable import TripNest

final class PlaceRepositoryTests: XCTestCase {
    
    var repository: PlaceRepository!
    
    override func setUp() {
        super.setUp()
        repository = PlaceRepository(apiClient: MockAPIClient())
    }
    
    override func tearDown() {
        repository = nil
        super.tearDown()
    }
    
    // MARK: - Pagination Tests
    
    func testFetchFirstPageReturnsCorrectCount() async throws {
        let result = try await repository.fetchPlaces(limit: 20, offset: 0)
        XCTAssertEqual(result.count, 20)
    }
    
    func testFetchSecondPageReturnsDifferentData() async throws {
        let first = try await repository.fetchPlaces(limit: 20, offset: 0)
        let second = try await repository.fetchPlaces(limit: 20, offset: 20)
        XCTAssertNotEqual(first.first?.id, second.first?.id)
    }
    
    func testOffsetBeyondRangeReturnsEmptyArray() async throws {
        let result = try await repository.fetchPlaces(limit: 20, offset: 1000)
        XCTAssertTrue(result.isEmpty)
    }
    
    // MARK: - Search Tests
    
    func testSearchReturnsCorrectCountry() async throws {
        let result = try await repository.searchPlaces(query: "Country 1")
        XCTAssertTrue(result.contains { $0.name == "Country 1" })
    }
    
    func testSearchIsCaseInsensitive() async throws {
        let result = try await repository.searchPlaces(query: "country 1")
        XCTAssertTrue(result.contains { $0.name == "Country 1" })
    }
    
    func testEmptySearchReturnsAll() async throws {
        let result = try await repository.searchPlaces(query: "")
        XCTAssertFalse(result.isEmpty)
    }
    
    func testLimitRespected() async throws {
        let result = try await repository.fetchPlaces(limit: 5, offset: 0)
        XCTAssertEqual(result.count, 5)
    }
    
    func testSearchNotFoundReturnsEmpty() async throws {
        let result = try await repository.searchPlaces(query: "zzzz_not_existing_country")
        XCTAssertTrue(result.isEmpty)
    }
    
    func testOffsetNearEndDoesNotCrash() async throws {
        let result = try await repository.fetchPlaces(limit: 50, offset: 10000)
        XCTAssertTrue(result.isEmpty)
    }
    
    func testSearchWithSpecialCharactersReturnsEmpty() async throws {
        let result = try await repository.searchPlaces(query: "@@@###$$$")
        XCTAssertTrue(result.isEmpty)
    }





    final class MockAPIClient: APIClient {
        
        override func fetchCountries() async throws -> [Place] {
            return (1...100).map {
                Place(
                    id: "\($0)",
                    name: "Country \($0)",
                    description: "Region",
                    imageURL: nil,
                    gallery: nil,
                    rating: nil
                )
            }
        }
    }
}
