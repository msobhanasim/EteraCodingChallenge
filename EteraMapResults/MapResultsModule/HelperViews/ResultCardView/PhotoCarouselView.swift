//
//  PhotoCarouselView.swift
//  EteraMapResults
//
//  Created by Sobhan on 15/12/2025.
//

import SwiftUI

struct PhotoCarouselView: View {
    let urls: [URL]
    
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 10) {
                ForEach(urls, id: \.self) { url in
                    AsyncImage(url: url) { phase in
                        switch phase {
                            case .empty:
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(Color.white.opacity(0.08))
                                
                            case .success(let image):
                                image
                                    .resizable()
                                    .scaledToFill()
                                
                            case .failure:
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(Color.white.opacity(0.08))
                                
                            @unknown default:
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(Color.white.opacity(0.08))
                        }
                    }
                    .frame(width: 170, height: 110)
                    .clipped()
                    .clipShape(
                        RoundedRectangle(
                            cornerRadius: 10,
                            style: .continuous
                        )
                    )
                }
            }
            .padding(.horizontal, 14)
        }
    }
}


#Preview {
    PhotoCarouselView(urls: [
        URL(string: "https://picsum.photos/500/350?random=1")!,
        URL(string: "https://picsum.photos/500/350?random=2")!,
        URL(string: "https://picsum.photos/500/350?random=3")!
    ])
}
