//
//  ViewStyles.swift
//  PhotoAcademy
//  ViewModifier(define style) and (extend it to be used some where else)
//
//  Created by ynroot on 17/04/2026.
//

import SwiftUI

// MARK: - Category Card Style
struct CategoryCardStyle: ViewModifier {
    func body(content: Content) -> some View {
        content
            .frame(maxWidth: .infinity)
            .frame(height: 160)
            .background(Color(.secondarySystemBackground))
            .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
            .contentShape(Rectangle())
            .frame(maxWidth: .infinity, alignment: .center)
    }
}

extension View {
    func categoryCardStyle() -> some View {
        self.modifier(CategoryCardStyle())
    }
}

