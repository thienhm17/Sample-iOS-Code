//
//  RepositoryStatsView.swift
//  Github Explorer
//
//  Created by Thien Huynh on 14/10/25.
//

import SwiftUI

struct RepositoryStatsView: View {
    let lastUpdate: String
    let stats: (stars: Int, watching: Int, forks: Int)
    
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack() {
                Text("Last update: \(lastUpdate)")
                    .font(.subheadline)
                    .foregroundStyle(.primary)
                
            }
            StatsItem(iconName: "star", value: stats.stars, label: "stars")
            StatsItem(iconName: "eye", value: stats.watching, label: "watching")
            StatsItem(iconName: "tuningfork", value: stats.forks, label: "forks")
        }
    }
}

struct StatsItem: View {
    let iconName: String
    let value: Int
    let label: String
    
    var body: some View {
        HStack(alignment: .center, spacing: 10) {
            Image(systemName: iconName)
                .frame(width: 20)
                .font(.body)
                .foregroundStyle(.primary)
                .scaledToFit()
            Text("\(value)")
                .font(.subheadline)
                .foregroundStyle(.primary)
            Text(label)
                .font(.subheadline)
                .foregroundStyle(.primary)
        }
    }
}

#Preview {
    RepositoryStatsView(
        lastUpdate: "2 years ago",
        stats: (1000, 1000, 100)
    )
}
