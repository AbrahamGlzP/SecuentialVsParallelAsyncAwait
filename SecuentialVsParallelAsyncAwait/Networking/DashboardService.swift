//
//  DashboardService.swift
//  SecuentialVsParallelAsyncAwait
//
//  Created by Abraham Gonzalez Puga on 26/02/26.
//

struct DashboardData {
    let user: String
    let posts: [String]
    let notifications: Int
    let weather: String
}

class DashboardService {
    
    func fetchUser() async throws -> String {
        try await Task.sleep(for: .seconds(1))
        return "Abraham Gonzalez"
    }
    
    func fetchPosts() async throws -> [String] {
        try await Task.sleep(for: .seconds(2))
        return ["Post 1", "Post 2", "Post 3"]
    }
    
    func fetchNotificationsCount() async throws -> Int {
        try await Task.sleep(for: .seconds(1))
        return 5
    }
    
    func fetchWeather() async throws -> String {
        try await Task.sleep(for: .seconds(1.5))
        return "☀️ 24°C"
    }
    
    // MARK: Secuential Mode - its the addition of all the load times (waits for the request to finish in order to start the next one)
    func loadSequetially() async throws -> DashboardData {
        let user = try await fetchUser()
        let posts = try await fetchPosts()
        let notifications = try await fetchNotificationsCount()
        let weather = try await fetchWeather()
        
        return DashboardData(
            user: user,
            posts: posts,
            notifications: notifications,
            weather: weather
        )
    }
    
    // MARK: Parallel - Every request is being made in parallel its going to take
    func loadParallelly() async throws -> DashboardData {
        async let user = fetchUser()
        async let posts = fetchPosts()
        async let notifications = fetchNotificationsCount()
        async let weather = fetchWeather()
        
        return try await DashboardData(
            user: user,
            posts: posts,
            notifications: notifications,
            weather: weather
        )
    }
}
