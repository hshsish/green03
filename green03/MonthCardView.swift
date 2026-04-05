//
//  File.swift
//  green03
//
//  Created by Karina Kazbekova on 04.04.2026.
//

import SwiftUI

struct MonthCardView: View {
    let monthTitle: String
    let days: [CalendarDay]
    let weekdaySymbols: [String]
    let isCenter: Bool
    
    var body: some View {
        VStack(spacing: 6) {
            Text(monthTitle)
                .font(.custom("FloridaVibes", size: 40, relativeTo: .title))
                .foregroundColor(.appPrimary)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, 8)
                .fixedSize(horizontal: false, vertical: true)
            
            HStack(spacing: 0) {
                ForEach(weekdaySymbols, id: \.self) { wd in
                    Text(wd)
                        .font(.custom("FloridaVibes", size: 24, relativeTo: .title))
                        .foregroundColor(.appPrimary.opacity(0.5))
                        .frame(maxWidth: .infinity)
                }
            }
            .padding(.bottom, 4)
            .padding(.horizontal, 8)
            
            VStack(spacing: 6) {
                ForEach(0..<6, id: \.self) { row in
                    let start = row * 7
                    let end = min(start + 7, days.count)
                    HStack(spacing: 2) {
                        ForEach(days[start..<end], id: \.id) { day in
                            DayCellView(day: day)
                        }
                        if end < start + 7 {
                            ForEach(end..<start + 7, id: \.self) { _ in
                                Color.clear.frame(width: 44, height: 44)
                            }
                        }
                    }
                }
            }
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 16)
        .background {
            RoundedRectangle(cornerRadius: 28, style: .continuous)
                .fill(Color.white.opacity(0.85))
        }
        .drawingGroup(opaque: false)
    }
}

extension MonthCardView: Equatable {
    static func == (lhs: MonthCardView, rhs: MonthCardView) -> Bool {
        lhs.monthTitle == rhs.monthTitle &&
        lhs.days == rhs.days &&
        lhs.isCenter == rhs.isCenter
    }
}
