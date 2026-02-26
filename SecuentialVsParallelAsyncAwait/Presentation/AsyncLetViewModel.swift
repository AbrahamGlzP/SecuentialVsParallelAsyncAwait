//
//  AsyncLetViewModel.swift
//  SecuentialVsParallelAsyncAwait
//
//  Created by Abraham Gonzalez Puga on 26/02/26.
//


import SwiftUI

@Observable
@MainActor
class AsyncLetViewModel {
    var dashboard: DashboardData?
    var isLoading: Bool = false
    var elapsedTime: Double = .zero
    var log: [String] = []
    var mode: LoadMode = .none
    
    enum LoadMode {
        case sequential
        case parallel
        case none
    }
    
    private let dashboardService: DashboardService = DashboardService()
    
    func loadSequentially() async {
        await load(mode: .sequential) {
            try await self.dashboardService.loadSequetially()
        }
    }
    
    func laodParallelly() async {
        await load(mode: .parallel) {
            try await self.dashboardService.loadParallelly()
        }
    }
    
    func load(mode: LoadMode, fetch: () async throws -> DashboardData ) async {
        isLoading = true
        dashboard = nil
        log = []
        self.mode = mode
        
        let label = mode == .sequential ? "Sequentially" : "Parallely"
        log.insert("🚀 Initiating load \(label)", at: .zero)
        
        let start = Date()
        
        do {
            dashboard = try await fetch()
            elapsedTime = Date().timeIntervalSince(start)
            log.insert("✅ Completed in \(String(format: "%.1f", elapsedTime))", at: .zero)
            
            let modeLOG = mode == .sequential ? 
            "⏱️ Sequential: sum all the load times (~5.5s)" :
            "⚡️ Parallel: Only the slowest one (~2s)"
            log.insert(modeLOG, at: .zero)
        } catch {
            log.insert("❌ Error: \(error.localizedDescription)", at: .zero)
        }
        
        isLoading = false
    }
}
