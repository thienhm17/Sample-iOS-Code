//
//  AsyncImageView.swift
//  Github Explorer
//
//  Created by Thien Huynh on 16/10/25.
//

import SwiftUI

struct AsyncImageView: View {
    let url: String
    @State private var image: UIImage?
    
    var body: some View {
        Group {
            if let uiImage = image {
                Image(uiImage: uiImage)
                    .resizable()
                    .scaledToFill()
            } else {
                Color.gray.opacity(0.3)
            }
        }
        .task {
            await load(for: url)
        }
    }
    
    private func load(for urlString: String) async {
        if let cached = ImageCache.shared.image(forKey: urlString) {
            image = cached
            return
        }
        
        guard let url = URL(string: urlString),
              let (data, _) = try? await URLSession.shared.data(from: url),
              let uiImage = UIImage(data: data)
        else { return }
        ImageCache.shared.insert(uiImage, forKey: urlString)
        image = uiImage
    }
}
