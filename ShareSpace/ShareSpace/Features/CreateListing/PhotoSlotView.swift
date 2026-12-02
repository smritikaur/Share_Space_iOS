//
//  PhotoSlotView.swift
//  ShareSpace
//
//  Created by Apple on 02/12/26.
//

import SwiftUI

struct PhotoSlotView: View {
    var body: some View {
        Rectangle()
            .strokeBorder(style: StrokeStyle(lineWidth: 2, dash: [8,2]))
            .foregroundStyle(.blue)
            .frame(maxWidth: .infinity)
            .aspectRatio(1, contentMode: .fit)
    }
}

#Preview {
    PhotoSlotView()
}
