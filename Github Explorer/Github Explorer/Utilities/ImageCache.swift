//
//  ImageCache.swift
//  Github Explorer
//
//  Created by Thien Huynh on 16/10/25.
//

import UIKit

final class ImageCache {
    static let shared = ImageCache()
    private init() {}
    
    private let cache = NSCache<NSString, UIImage>()
    
    func image(forKey key: String) -> UIImage? {
        cache.object(forKey:  key as NSString)
    }
    
    func insert(_ image: UIImage, forKey key: String) {
        cache.setObject(image, forKey: key as NSString)
    }
}
