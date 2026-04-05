//
//  DayCellView.swift
//  green03
//
//  Created by Karina Kazbekova on 05.04.2026.
//

import SwiftUI

struct DayCellView: View {
    let day: CalendarDay
    
    var body: some View {
        let dayNumber = Calendar.current.component(.day, from: day.date)
        
        ZStack {
            Image(systemName: "heart.fill")
                .foregroundColor(backgroundColor)
                .font(.system(size: 32, weight: .bold))
                .frame(width: 44, height: 44)
                .scaleEffect(day.isToday ? 1.1 : 1.0)
                .shadow(
                    color: day.isToday ? .appPrimary.opacity(0.4) : .clear,
                    radius: day.isToday ? 8 : 0,
                    y: 2
                )
            
            Text("\(dayNumber)")
                .font(.system(size: 15, weight: .medium))
                .foregroundColor(textColor)
        }
    }
    
    private var backgroundColor: Color {
        if day.isToday { return .appPrimary }
        if day.isInCurrentMonth { return .appAccent.opacity(0.35) }
        return .appPrimary.opacity(0.1)
    }
    
    private var textColor: Color {
        if day.isToday { return .white }
        if day.isInCurrentMonth { return .appPrimary }
        return .appPrimary.opacity(0.35)
    }
}

extension DayCellView: Equatable {
    static func == (lhs: DayCellView, rhs: DayCellView) -> Bool {
        lhs.day.date == rhs.day.date &&
        lhs.day.isInCurrentMonth == rhs.day.isInCurrentMonth &&
        lhs.day.isToday == rhs.day.isToday
    }
}
