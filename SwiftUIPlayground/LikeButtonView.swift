//
//  LikeButtonView.swift
//  SwiftUIPlayground
//
//  Created by Paulina Mellado Mateos on 03/12/26.
//

import SwiftUI

struct LikeButtonView: View {
    
    @Binding var isLiked: Bool
    var body: some View {
        Button {
            isLiked.toggle()
        } label: {
            HStack {
                Image(systemName: isLiked ? "heart.fill" : "heart")
                    .foregroundStyle(isLiked ? .red : .gray)

                Text(isLiked ? "Quitar Like" : "Dar Like")
                    .foregroundStyle(.primary)
            }
        }
    }
}

#Preview("Liked") {
    LikeButtonView(isLiked: .constant(true))
}

#Preview("Not liked") {
    LikeButtonView(isLiked: .constant(false))
}
