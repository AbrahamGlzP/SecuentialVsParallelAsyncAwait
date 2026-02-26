//
//  AsyncLetView.swift
//  SecuentialVsParallelAsyncAwait
//
//  Created by Abraham Gonzalez Puga on 26/02/26.
//

import SwiftUI

struct AsyncLetView: View {
    
    @State private var viewModel = AsyncLetViewModel()
    
    var body: some View {
        NavigationView {
            VStack(spacing: 16) {
                if viewModel.isLoading {
                    ProgressView()
                    Text("Loading...")
                        .foregroundStyle(.secondary)
                } else if viewModel.elapsedTime > 0 {
                    VStack(spacing: 4 ) {
                        Text(String(format: "%.1fs", viewModel.elapsedTime))
                            .font(.system(size: 48, weight: .bold, design: .monospaced))
                            .foregroundStyle(viewModel.elapsedTime < 3 ? .green : .red)
                        Text(viewModel.mode == .sequential ? "Sequential" : "Parallel")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }
                
                // Buttons
                HStack(spacing: 12) {
                    Button("Load in sequence") {
                        Task { await viewModel.loadSequentially() }
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.red)
                    .disabled(viewModel.isLoading)
                    
                    Button("Load in parallel") {
                        Task { await viewModel.laodParallelly() }
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.green)
                    .disabled(viewModel.isLoading)
                }
                
                // Dashboard data
                if let data = viewModel.dashboard {
                    GroupBox("Dashboard") {
                        VStack(alignment: .leading, spacing: 8) {
                            Label(data.user, systemImage: "person.fill")
                            Label(data.weather, systemImage: "cloud.sun.fill")
                            Label("\(data.notifications) notificaciones", systemImage: "bell.fill")
                            Label("\(data.posts.count)", systemImage: "doc.fill")
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(4)
                    }
                    .padding(.horizontal)
                }
                
                // Events log
                GroupBox("Events log") {
                    ScrollView {
                        LazyVStack(alignment: .leading, spacing: 6) {
                            ForEach(viewModel.log, id: \.self) { entry in
                                Text(entry)
                                    .font(.system(.caption, design: .monospaced))
                            }
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(4)
                    }
                    .frame(maxHeight: 150)
                }
                .padding(.horizontal)
                
                Spacer()
            }
            .padding(.top)
            .navigationTitle("Sequential/Parallel Data Loading")
        }
    }
}
