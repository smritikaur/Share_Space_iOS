//
//  PhotoSlotView.swift
//  ShareSpace
//
//  Created by Apple on 02/12/26.
//

import SwiftUI

struct PhotoSlotView: View {
    var image: UIImage?
    var body: some View {
        Rectangle()
            .fill(.clear)
            .frame(maxWidth: .infinity)
            .aspectRatio(1, contentMode: .fit)
            .overlay {
                if let image { //optional unwrap
                    Image(uiImage: image)
                        .resizable()
                        .scaledToFill()
                } else {
                    Image(systemName: "plus")
                }
            }
            .clipped()
        /// .overlay written at bottom so that border comes on top of the image added in the box.
            .overlay{
                Rectangle()
                    .strokeBorder(style: StrokeStyle(lineWidth: 2, dash: [8,2]))
                    .foregroundStyle(.blue)
            }
    }
}

#Preview {
    PhotoSlotView(image: nil)
}
