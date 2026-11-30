//
//  CustomRadioButtonView.swift
//  ShareSpace
//
//  Created by Apple on 30/11/26.
//

import SwiftUI

struct CustomRadioButtonView <T: Identifiable & Hashable, Content: View>: View {
    
    let options: [T]
    @Binding var selection: T?
    @ViewBuilder let content: (T) -> Content
    
    
    init(
        _ options: [T],
        selection: Binding<T?>,
        content: @escaping (T) -> Content
    ) {
        self.options = options
        self._selection = selection
        self.content = content
        
    }
    
    var body: some View {
        Group { //The reason we took Group and not Hstack or VStack so that the content wraps itself in the stack being received.
            
            ForEach(options, id: \.self) { option in
                
                Button {
                    selection = option
                } label: {
                    content(option)
                }
                .buttonStyle(.plain)
            }
        }
    }
}
