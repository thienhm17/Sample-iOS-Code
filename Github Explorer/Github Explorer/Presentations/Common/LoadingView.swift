//
//  LoadingView.swift
//  Github Explorer
//
//  Created by Thien Huynh on 16/10/25.
//

import SwiftUI

struct LoadingView: View {
    var body: some View {
        ProgressView()
            .progressViewStyle(
                CircularProgressViewStyle(tint: .white)
            )
            .scaleEffect(1.5)
            .padding(16)
            .background(
                RoundedRectangle(
                    cornerRadius: 12,
                    style: .continuous
                )
                .fill(.black.opacity(0.5))
            )
    }
}
