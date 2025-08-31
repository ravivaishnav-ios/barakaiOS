import Foundation

protocol APIServiceProtocol {
    func fetchDashboard(completion: @escaping (Result<DashboardResponse, Error>) -> Void)
}

final class APIService: APIServiceProtocol {
    func fetchDashboard(completion: @escaping (Result<DashboardResponse, Error>) -> Void) {
        guard let url = URL(string: "https://dummyjson.com/c/60b7-70a6-4ee3-bae8") else {
            completion(.failure(NSError(domain: "Invalid URL", code: -1)))
            return
        }
        
        URLSession.shared.dataTask(with: url) { data, _, error in
            if let error = error {
                completion(.failure(error))
                return
            }
            guard let data else {
                completion(.failure(NSError(domain: "No data", code: -1)))
                return
            }
            do {
                let decoded = try JSONDecoder().decode(DashboardResponse.self, from: data)
                completion(.success(decoded))
            } catch {
                completion(.failure(error))
            }
        }.resume()
    }
}

