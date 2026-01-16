//
//  RepoOwnerView.swift
//  Github Explorer
//
//  Created by Thien Huynh on 12/10/25.
//

import SwiftUI

struct RepoOwnerView: View {
    
    let name: String
    let avatarUrl: String
    
    var body: some View {
        HStack(spacing: 12) {
            AsyncImageView(url: avatarUrl)
                .frame(width: 40, height: 40)
                .clipShape(Circle())
            Text(name)
                .font(.subheadline)
                .fontWeight(.medium)
                .foregroundStyle(.secondary)
            Spacer()
        }
    }
}

#Preview {
    RepoOwnerView(
        name: "thienhm",
        avatarUrl: "https://avatars.githubusercontent.com/u/26707058?v=4"
    )
}
